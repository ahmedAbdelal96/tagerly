import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:tagerly/services/diagnostics/diagnostic_log_service.dart';
import 'package:tagerly/data/database/production_database_bootstrap.dart';
import 'package:tagerly/services/security/security_contracts.dart';

void main() {
  group('DiagnosticLogService', () {
    test(
      'writes structured events with timestamps and correlated outcomes',
      () async {
        final directory = await Directory.systemTemp.createTemp(
          'tagerly_diag_',
        );
        addTearDown(() => directory.delete(recursive: true));
        final logger = DiagnosticLogService(
          directory: directory,
          appVersion: '0.1.0',
          buildNumber: '7',
          schemaVersion: 9,
        );
        await logger.initialize(directory);

        final operation = logger.startOperation(
          module: 'purchase',
          eventCode: 'purchase.post',
          metadata: const <String, Object?>{'stage': 'transaction'},
        );
        operation.complete();
        await logger.flush();

        final events = await _events(directory);
        expect(events, hasLength(2));
        expect(events[0]['event_code'], 'purchase.post.started');
        expect(events[1]['event_code'], 'purchase.post.completed');
        expect(events[0]['correlation_id'], events[1]['correlation_id']);
        expect(events[0]['timestamp'], contains('T'));
        expect(events[0]['timestamp_utc'], endsWith('Z'));
        expect(events[1]['metadata']['duration_ms'], isA<int>());
        expect(events[0]['schema_version'], 9);
        expect(events[0]['build_number'], '7');
      },
    );

    test('filters sensitive metadata and sanitizes exception output', () async {
      final directory = await Directory.systemTemp.createTemp('tagerly_diag_');
      addTearDown(() => directory.delete(recursive: true));
      final logger = DiagnosticLogService(directory: directory);
      await logger.initialize(directory);

      logger.error(
        module: 'test',
        eventCode: 'test.failure',
        message: 'password=super-secret phone 012345678901',
        errorCode: 'storage_write_failed',
        exception: StateError('token=private-token'),
        stackTrace: StackTrace.current,
        metadata: const <String, Object?>{
          'customer_name': 'اسم عميل تجريبي',
          'safe': 'not-allowed',
          'stage': 'write',
        },
      );
      await logger.flush();
      final raw = await _rawLogs(directory);
      expect(raw, isNot(contains('super-secret')));
      expect(raw, isNot(contains('private-token')));
      expect(raw, isNot(contains('اسم عميل')));
      expect(raw, contains('storage_write_failed'));
      expect(raw, contains('"stage":"write"'));
      expect(raw, isNot(contains('customer_name')));
    });

    test(
      'persists across reopen and ignores an incomplete final line on export',
      () async {
        final directory = await Directory.systemTemp.createTemp(
          'tagerly_diag_',
        );
        addTearDown(() => directory.delete(recursive: true));
        final first = DiagnosticLogService(directory: directory);
        await first.initialize(directory);
        first.info(
          module: 'app',
          eventCode: 'app.reopened',
          message: 'Persistent event',
        );
        await first.flush();
        final logFile = (await _logFiles(directory)).single;
        await logFile.writeAsString('{"partial":', mode: FileMode.append);

        final second = DiagnosticLogService(directory: directory);
        await second.initialize(directory);
        final export = await second.export();
        final lines = await export.readAsLines();
        expect(lines, isNotEmpty);
        expect(lines.every((line) => jsonDecode(line) is Map), isTrue);
        expect(lines.any((line) => line.contains('app.reopened')), isTrue);
        expect(lines.any((line) => line.contains('partial')), isFalse);
      },
    );

    test('bounds the queue before the storage path is available', () async {
      final logger = DiagnosticLogService(maxQueueEvents: 2);
      for (var i = 0; i < 5; i++) {
        logger.info(
          module: 'test',
          eventCode: 'test.queued',
          message: 'queued',
        );
      }
      expect(logger.pendingEventCount, 2);
      expect(logger.droppedEventCount, 3);
    });

    test('isolates a write failure from the caller', () async {
      final root = await Directory.systemTemp.createTemp('tagerly_diag_');
      addTearDown(() => root.delete(recursive: true));
      final path = File('${root.path}${Platform.pathSeparator}not-a-directory');
      await path.writeAsString('fixture');
      final logger = DiagnosticLogService(directory: Directory(path.path));
      await logger.initialize(Directory(path.path));
      logger.info(
        module: 'test',
        eventCode: 'test.write_failure',
        message: 'business operation continues',
      );
      await expectLater(logger.flush(), completes);
    });

    test('bounds an oversized event', () async {
      final directory = await Directory.systemTemp.createTemp('tagerly_diag_');
      addTearDown(() => directory.delete(recursive: true));
      final logger = DiagnosticLogService(
        directory: directory,
        maxEventBytes: 1200,
      );
      await logger.initialize(directory);
      logger.error(
        module: 'test',
        eventCode: 'test.large',
        message: 'x' * 5000,
        stackTrace: StackTrace.fromString('y' * 5000),
      );
      await logger.flush();
      final line = (await _logFiles(directory)).single.readAsLinesSync().single;
      expect(line.length, lessThanOrEqualTo(1200));
    });

    test('removes diagnostic segments older than the retention window', () async {
      final directory = await Directory.systemTemp.createTemp('tagerly_diag_');
      addTearDown(() => directory.delete(recursive: true));
      final old = File(
        '${directory.path}${Platform.pathSeparator}tagerly-diagnostics-old.jsonl',
      );
      await old.writeAsString('{"event_code":"old"}\n');
      await old.setLastModified(DateTime(2026, 1, 1));
      final logger = DiagnosticLogService(
        directory: directory,
        now: () => DateTime(2026, 1, 20),
      );
      await logger.initialize(directory);
      expect(await old.exists(), isFalse);
    });

    test('remains available when encrypted database startup fails', () async {
      final directory = await Directory.systemTemp.createTemp('tagerly_diag_');
      addTearDown(() => directory.delete(recursive: true));
      final databaseFile = File(p.join(directory.path, 'tagerly.db'));
      final ownerStorage = MemorySecureStorage();
      final owner = await ProductionDatabaseBootstrap(ownerStorage)
          .open(databaseFile);
      await owner.close();
      final logger = DiagnosticLogService(directory: directory);
      await logger.initialize(directory);
      final wrongStorage = MemorySecureStorage();
      await wrongStorage.write('test.database.key', 'wrong-key');
      try {
        await ProductionDatabaseBootstrap(
          wrongStorage,
          diagnostics: logger,
        ).open(databaseFile);
      } catch (_) {
        // The failure is the subject of this test.
      }
      await logger.flush();
      final events = await _events(directory);
      expect(
        events.any((event) => event['event_code'] == 'database.open_failed'),
        isTrue,
      );
      expect(events.any((event) => event.containsKey('database_key')), isFalse);
    });

    test('serializes concurrent logger instances', () async {
      final directory = await Directory.systemTemp.createTemp('tagerly_diag_');
      addTearDown(() => directory.delete(recursive: true));
      final first = DiagnosticLogService(directory: directory);
      final second = DiagnosticLogService(directory: directory);
      await Future.wait([
        first.initialize(directory),
        second.initialize(directory),
      ]);
      for (var i = 0; i < 20; i++) {
        first.info(module: 'first', eventCode: 'test.concurrent', message: 'a');
        second.info(
          module: 'second',
          eventCode: 'test.concurrent',
          message: 'b',
        );
      }
      await Future.wait([first.flush(), second.flush()]);
      expect(await _events(directory), hasLength(40));
    });

    test(
      'measures non-blocking logging overhead at the operation boundary',
      () async {
        final directory = await Directory.systemTemp.createTemp(
          'tagerly_diag_',
        );
        addTearDown(() => directory.delete(recursive: true));
        final logger = DiagnosticLogService(directory: directory);
        await logger.initialize(directory);
        final enabled = <int>[];
        final disabled = <int>[];
        for (var i = 0; i < 100; i++) {
          var stopwatch = Stopwatch()..start();
          logger.info(
            module: 'benchmark',
            eventCode: 'benchmark.enabled',
            message: 'bounded event',
          );
          stopwatch.stop();
          enabled.add(stopwatch.elapsedMicroseconds);

          stopwatch = Stopwatch()..start();
          stopwatch.stop();
          disabled.add(stopwatch.elapsedMicroseconds);
        }
        await logger.flush();
        enabled.sort();
        disabled.sort();
        final p50 = enabled[enabled.length ~/ 2];
        final p95 = enabled[(enabled.length * 95) ~/ 100];
        final maximum = enabled.last;
        stdout.writeln(
          'diagnostic_log_overhead_us p50=$p50 p95=$p95 max=$maximum '
          'disabled_p50=${disabled[disabled.length ~/ 2]}',
        );
        expect(p95, lessThan(200000));
      },
    );

    test('rotates and enforces bounded persistent storage', () async {
      final directory = await Directory.systemTemp.createTemp('tagerly_diag_');
      addTearDown(() => directory.delete(recursive: true));
      final logger = DiagnosticLogService(
        directory: directory,
        maxSegmentBytes: 120,
        maxStorageBytes: 5000,
      );
      await logger.initialize(directory);
      for (var i = 0; i < 20; i++) {
        logger.info(
          module: 'test',
          eventCode: 'test.rotation',
          message: 'bounded event $i',
        );
      }
      await logger.flush();
      final files = await _logFiles(directory);
      var total = 0;
      for (final file in files) {
        total += await file.length();
      }
      expect(files.length, greaterThan(1));
      expect(total, lessThanOrEqualTo(5000));
    });
  });
}

Future<List<File>> _logFiles(Directory directory) async {
  final files = <File>[];
  await for (final entity in directory.list()) {
    if (entity is File && entity.path.endsWith('.jsonl')) files.add(entity);
  }
  files.sort((left, right) => left.path.compareTo(right.path));
  return files;
}

Future<List<Map<String, dynamic>>> _events(Directory directory) async {
  final events = <Map<String, dynamic>>[];
  for (final file in await _logFiles(directory)) {
    for (final line in await file.readAsLines()) {
      try {
        final decoded = jsonDecode(line);
        if (decoded is Map<String, dynamic>) events.add(decoded);
      } on Object {
        // Incomplete final records are intentionally ignored.
      }
    }
  }
  return events;
}

Future<String> _rawLogs(Directory directory) async => (await Future.wait(
  (await _logFiles(directory)).map((file) => file.readAsString()),
)).join('\n');
