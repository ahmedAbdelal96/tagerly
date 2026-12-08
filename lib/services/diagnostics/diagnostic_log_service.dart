import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import '../../core/errors/app_error.dart';

/// Severity used by the local diagnostic event stream.
enum DiagnosticSeverity { debug, info, warning, error, fatal }

extension on DiagnosticSeverity {
  String get wireName => name.toUpperCase();

  int get priority => switch (this) {
    DiagnosticSeverity.debug => 0,
    DiagnosticSeverity.info => 1,
    DiagnosticSeverity.warning => 2,
    DiagnosticSeverity.error => 3,
    DiagnosticSeverity.fatal => 4,
  };
}

/// One local, structured, privacy-filtered diagnostic stream.
///
/// The service is deliberately independent of Drift and activation. It can be
/// created before the database exists, buffers a bounded number of events, and
/// treats every storage failure as a dropped diagnostic rather than a product
/// failure. Persistent writes are JSON Lines and are protected by an OS file
/// lock so independent isolates/processes do not append concurrently.
final class DiagnosticLogService {
  DiagnosticLogService({
    this.directory,
    String? appVersion,
    String? buildNumber,
    this.schemaVersion,
    DateTime Function()? now,
    Random? random,
    this.maxQueueEvents = 128,
    this.maxEventBytes = 8192,
    this.maxSegmentBytes = 512 * 1024,
    this.maxStorageBytes = 10 * 1024 * 1024,
    this.retention = const Duration(days: 14),
    this.debugEnabled = false,
  }) : _appVersion =
           appVersion ??
           const String.fromEnvironment(
             'FLUTTER_BUILD_NAME',
             defaultValue: 'unknown',
           ),
       _buildNumber =
           buildNumber ??
           const String.fromEnvironment(
             'FLUTTER_BUILD_NUMBER',
             defaultValue: 'unknown',
           ),
       _now = now ?? DateTime.now,
       _random = random ?? Random.secure(),
       _sessionId = _newId(random ?? Random.secure());

  static const _filePrefix = 'tagerly-diagnostics-';
  static const _fileSuffix = '.jsonl';
  static const _exportPrefix = 'tagerly_diagnostics_';
  static const _exportSuffix = '.log';
  static const _maxStackCharacters = 6000;
  static const _maxMessageCharacters = 800;
  static const _maxMetadataItems = 24;

  static const _safeMetadataKeys = <String>{
    'stage',
    'result',
    'outcome',
    'failure_code',
    'error_code',
    'schema_version',
    'target_schema_version',
    'duration_ms',
    'attempt',
    'retry',
    'count',
    'kind',
    'source',
    'reason',
    'component',
    'operation',
    'is_encrypted',
    'journal_mode',
    'foreign_keys',
    'cipher',
    'file_size_bytes',
    'latency_warning',
    'schedule',
    'recovery',
    'storage_limit_bytes',
    'queue_dropped',
    'export_format',
  };

  Directory? directory;
  final String _appVersion;
  final String _buildNumber;
  final int? schemaVersion;
  final DateTime Function() _now;
  final Random _random;
  final String _sessionId;
  final int maxQueueEvents;
  final int maxEventBytes;
  final int maxSegmentBytes;
  final int maxStorageBytes;
  final Duration retention;
  final bool debugEnabled;
  final List<_QueuedEvent> _queue = <_QueuedEvent>[];
  final Map<String, DateTime> _recentExceptionKeys = <String, DateTime>{};
  Future<void>? _draining;
  bool _disposed = false;
  int _droppedEvents = 0;

  String get sessionId => _sessionId;
  int get pendingEventCount => _queue.length;
  int get droppedEventCount => _droppedEvents;

  /// Connects a path-provider directory without requiring it during startup.
  Future<void> initialize(Directory directory) async {
    if (_disposed) return;
    this.directory = directory;
    try {
      await directory.create(recursive: true);
      await _enforceRetention();
      _scheduleDrain();
    } on Object {
      // Diagnostics must never make startup fail.
    }
  }

  void debug({
    required String module,
    required String eventCode,
    required String message,
    String? correlationId,
    Map<String, Object?> metadata = const {},
  }) {
    if (!debugEnabled) return;
    _enqueue(
      _event(
        severity: DiagnosticSeverity.debug,
        module: module,
        eventCode: eventCode,
        message: message,
        correlationId: correlationId,
        metadata: metadata,
      ),
    );
  }

  void info({
    required String module,
    required String eventCode,
    required String message,
    String? correlationId,
    Map<String, Object?> metadata = const {},
  }) => _enqueue(
    _event(
      severity: DiagnosticSeverity.info,
      module: module,
      eventCode: eventCode,
      message: message,
      correlationId: correlationId,
      metadata: metadata,
    ),
  );

  void warning({
    required String module,
    required String eventCode,
    required String message,
    String? correlationId,
    String? errorCode,
    Map<String, Object?> metadata = const {},
  }) => _enqueue(
    _event(
      severity: DiagnosticSeverity.warning,
      module: module,
      eventCode: eventCode,
      message: message,
      correlationId: correlationId,
      errorCode: errorCode,
      metadata: metadata,
    ),
  );

  void error({
    required String module,
    required String eventCode,
    required String message,
    String? correlationId,
    String? errorCode,
    Object? exception,
    StackTrace? stackTrace,
    Map<String, Object?> metadata = const {},
  }) => _enqueue(
    _event(
      severity: DiagnosticSeverity.error,
      module: module,
      eventCode: eventCode,
      message: message,
      correlationId: correlationId,
      errorCode: errorCode,
      exception: exception,
      stackTrace: stackTrace,
      metadata: metadata,
    ),
  );

  void fatal({
    required String module,
    required String eventCode,
    required String message,
    String? correlationId,
    String? errorCode,
    Object? exception,
    StackTrace? stackTrace,
    Map<String, Object?> metadata = const {},
  }) => _enqueue(
    _event(
      severity: DiagnosticSeverity.fatal,
      module: module,
      eventCode: eventCode,
      message: message,
      correlationId: correlationId,
      errorCode: errorCode,
      exception: exception,
      stackTrace: stackTrace,
      metadata: metadata,
    ),
  );

  /// Records an exception once within a short window to avoid Flutter/Dart
  /// handler duplication while preserving the original error behavior.
  void recordException({
    required String module,
    required String eventCode,
    required Object error,
    required StackTrace stackTrace,
    String? correlationId,
    String? errorCode,
    DiagnosticSeverity severity = DiagnosticSeverity.error,
  }) {
    final fingerprint = _sanitizeText(
      '${error.runtimeType}|$error|$stackTrace',
      limit: 500,
    );
    final previous = _recentExceptionKeys[fingerprint];
    final now = _now();
    if (previous != null &&
        now.difference(previous) < const Duration(seconds: 2)) {
      return;
    }
    _recentExceptionKeys[fingerprint] = now;
    if (_recentExceptionKeys.length > 64) {
      _recentExceptionKeys.remove(_recentExceptionKeys.keys.first);
    }
    final event = _event(
      severity: severity,
      module: module,
      eventCode: eventCode,
      message: 'Unexpected ${error.runtimeType}',
      correlationId: correlationId,
      errorCode: errorCode,
      exception: error,
      stackTrace: stackTrace,
    );
    _enqueue(event);
  }

  Future<T> runOperation<T>({
    required String module,
    required String eventCode,
    required Future<T> Function() action,
    Map<String, Object?> metadata = const {},
  }) async {
    final operation = startOperation(
      module: module,
      eventCode: eventCode,
      metadata: metadata,
    );
    try {
      final result = await action();
      operation.complete();
      return result;
    } on AppFailure catch (error, stackTrace) {
      operation.reject(error.code, stackTrace: stackTrace);
      rethrow;
    } on Object catch (error, stackTrace) {
      operation.fail(error, stackTrace);
      rethrow;
    }
  }

  DiagnosticOperation startOperation({
    required String module,
    required String eventCode,
    Map<String, Object?> metadata = const {},
  }) {
    final correlationId = _newId(_random);
    info(
      module: module,
      eventCode: '$eventCode.started',
      message: 'Operation started',
      correlationId: correlationId,
      metadata: metadata,
    );
    return DiagnosticOperation._(
      logger: this,
      module: module,
      eventCode: eventCode,
      correlationId: correlationId,
      stopwatch: Stopwatch()..start(),
      metadata: metadata,
    );
  }

  /// Flushes queued events without propagating filesystem failures.
  Future<void> flush() async {
    _scheduleDrain();
    while (_draining != null) {
      try {
        await _draining;
      } on Object {
        // _drain already isolates failures; this is a final safety boundary.
      }
      if (_queue.isNotEmpty) _scheduleDrain();
    }
  }

  /// Produces one bounded, JSONL export containing only complete valid lines.
  Future<File> export() async {
    await flush();
    final directory = this.directory;
    if (_disposed || directory == null) {
      throw const DiagnosticExportException('diagnostics_unavailable');
    }
    final exportDirectory = Directory(
      '${directory.path}${Platform.pathSeparator}exports',
    );
    await exportDirectory.create(recursive: true);
    final timestamp = _fileTimestamp(_now());
    final output = File(
      '${exportDirectory.path}${Platform.pathSeparator}$_exportPrefix$timestamp$_exportSuffix',
    );
    final sink = output.openWrite();
    try {
      final header = _event(
        severity: DiagnosticSeverity.info,
        module: 'diagnostics',
        eventCode: 'diagnostics.export.created',
        message: 'Sanitized diagnostic export created',
        metadata: <String, Object?>{'export_format': 'jsonl'},
      );
      sink.writeln(jsonEncode(header));
      final files = await _logFiles();
      for (final file in files) {
        await for (final line
            in file
                .openRead()
                .transform(utf8.decoder)
                .transform(const LineSplitter())) {
          if (line.length > maxEventBytes) continue;
          try {
            final decoded = jsonDecode(line);
            if (decoded is Map) {
              sink.writeln(
                jsonEncode(
                  _sanitizeExportEvent(Map<String, Object?>.from(decoded)),
                ),
              );
            }
          } on Object {
            // Ignore a partial final line or malformed record.
          }
        }
      }
    } finally {
      await sink.close();
    }
    await _cleanExports(exportDirectory);
    return output;
  }

  Future<void> dispose() async {
    if (_disposed) return;
    await flush();
    _disposed = true;
  }

  Map<String, Object?> _event({
    required DiagnosticSeverity severity,
    required String module,
    required String eventCode,
    required String message,
    String? correlationId,
    String? errorCode,
    Object? exception,
    StackTrace? stackTrace,
    Map<String, Object?> metadata = const {},
  }) {
    final local = _now().toLocal();
    final utc = local.toUtc();
    final event = <String, Object?>{
      'timestamp': _withOffset(local),
      'timestamp_utc': utc.toIso8601String(),
      'severity': severity.wireName,
      'event_code': _safeIdentifier(eventCode),
      'module': _safeIdentifier(module),
      'message': _sanitizeText(message, limit: _maxMessageCharacters),
      'correlation_id': correlationId ?? _newId(_random),
      'session_id': _sessionId,
      'app_version': _safeIdentifier(_appVersion),
      'build_number': _safeIdentifier(_buildNumber),
    };
    if (schemaVersion != null) event['schema_version'] = schemaVersion;
    if (errorCode != null) event['error_code'] = _safeIdentifier(errorCode);
    if (exception != null) {
      event['exception_type'] = _safeIdentifier(
        exception.runtimeType.toString(),
      );
    }
    if (stackTrace != null) {
      event['stack_trace'] = _sanitizeStack(stackTrace.toString());
    }
    final safeMetadata = _safeMetadata(metadata);
    if (safeMetadata.isNotEmpty) event['metadata'] = safeMetadata;
    return event;
  }

  void _enqueue(Map<String, Object?> event) {
    if (_disposed) return;
    final encoded = jsonEncode(event);
    final bounded = _boundEvent(event, encoded.length);
    final severity = _severityFrom(event['severity'] as String?);
    if (_queue.length >= maxQueueEvents) {
      final removable = _queue.indexWhere(
        (item) => item.severity.priority < DiagnosticSeverity.warning.priority,
      );
      if (removable >= 0 &&
          severity.priority >= DiagnosticSeverity.warning.priority) {
        _queue.removeAt(removable);
      } else {
        _droppedEvents++;
        return;
      }
      _droppedEvents++;
    }
    _queue.add(_QueuedEvent(bounded, severity));
    _scheduleDrain();
  }

  Map<String, Object?> _boundEvent(
    Map<String, Object?> event,
    int originalBytes,
  ) {
    if (originalBytes <= maxEventBytes) return event;
    final bounded = <String, Object?>{
      ...event,
      'message': 'Diagnostic event truncated',
      'stack_trace': null,
      'metadata': <String, Object?>{'event_bytes': originalBytes},
    };
    if (jsonEncode(bounded).length <= maxEventBytes) return bounded;
    bounded.remove('metadata');
    if (jsonEncode(bounded).length <= maxEventBytes) return bounded;
    bounded.remove('stack_trace');
    if (jsonEncode(bounded).length <= maxEventBytes) return bounded;
    bounded['message'] = 'Diagnostic event';
    return bounded;
  }

  void _scheduleDrain() {
    if (_disposed || directory == null || _draining != null || _queue.isEmpty) {
      return;
    }
    _draining = _drain().whenComplete(() => _draining = null);
  }

  Future<void> _drain() async {
    while (_queue.isNotEmpty && !_disposed) {
      final event = _queue.removeAt(0);
      try {
        await _append(event.value);
      } on Object {
        _droppedEvents++;
      }
    }
  }

  Future<void> _append(Map<String, Object?> event) async {
    final directory = this.directory;
    if (directory == null) return;
    await directory.create(recursive: true);
    await _withFileLock(
      File('${directory.path}${Platform.pathSeparator}.diagnostics.lock'),
      () async {
        final file = await _currentFile(directory);
        final sink = file.openWrite(mode: FileMode.append);
        try {
          sink.writeln(jsonEncode(event));
        } finally {
          await sink.close();
        }
        await _enforceRetention();
      },
    );
  }

  Future<File> _currentFile(Directory directory) async {
    final files = await _logFiles();
    if (files.isNotEmpty) {
      final current = files.last;
      if (await current.length() < maxSegmentBytes) return current;
    }
    final stamp = _fileTimestamp(_now());
    var sequence = 0;
    File candidate;
    do {
      candidate = File(
        '${directory.path}${Platform.pathSeparator}$_filePrefix$stamp-$sequence$_fileSuffix',
      );
      sequence++;
    } while (await candidate.exists());
    return candidate;
  }

  Future<List<File>> _logFiles() async {
    final directory = this.directory;
    if (directory == null || !await directory.exists()) return <File>[];
    final files = <File>[];
    await for (final entity in directory.list()) {
      if (entity is File &&
          entity.path
              .split(Platform.pathSeparator)
              .last
              .startsWith(_filePrefix) &&
          entity.path.endsWith(_fileSuffix)) {
        files.add(entity);
      }
    }
    files.sort((left, right) => left.path.compareTo(right.path));
    return files;
  }

  Future<void> _enforceRetention() async {
    final files = await _logFiles();
    final cutoff = _now().subtract(retention);
    for (final file in files) {
      try {
        if ((await file.stat()).modified.isBefore(cutoff)) {
          await file.delete();
        }
      } on Object {
        // Best effort only.
      }
    }
    final remaining = await _logFiles();
    var total = 0;
    for (final file in remaining.reversed) {
      final size = await file.length();
      if (total + size > maxStorageBytes) {
        try {
          await file.delete();
        } on Object {
          // Best effort only.
        }
      } else {
        total += size;
      }
    }
  }

  Future<void> _cleanExports(Directory directory) async {
    final files = <File>[];
    if (await directory.exists()) {
      await for (final entity in directory.list()) {
        if (entity is File && entity.path.endsWith(_exportSuffix)) {
          files.add(entity);
        }
      }
    }
    files.sort((left, right) => left.path.compareTo(right.path));
    var total = 0;
    for (final file in files.reversed) {
      final size = await file.length();
      if (total + size > maxStorageBytes) {
        try {
          await file.delete();
        } on Object {
          // Best effort only.
        }
      } else {
        total += size;
      }
    }
  }

  Map<String, Object?> _safeMetadata(Map<String, Object?> metadata) {
    final safe = <String, Object?>{};
    for (final entry in metadata.entries.take(_maxMetadataItems)) {
      if (!_safeMetadataKeys.contains(entry.key)) continue;
      final value = entry.value;
      if (value is String) {
        safe[entry.key] = _sanitizeText(value, limit: 160);
      } else if (value is num || value is bool) {
        safe[entry.key] = value;
      }
    }
    return safe;
  }

  Map<String, Object?> _sanitizeExportEvent(Map<String, Object?> event) {
    final result = <String, Object?>{};
    for (final key in <String>[
      'timestamp',
      'timestamp_utc',
      'severity',
      'event_code',
      'module',
      'message',
      'correlation_id',
      'session_id',
      'app_version',
      'build_number',
      'schema_version',
      'duration_ms',
      'result',
      'error_code',
      'exception_type',
      'stack_trace',
      'metadata',
    ]) {
      if (event.containsKey(key)) result[key] = event[key];
    }
    return result;
  }

  static String _sanitizeText(String value, {int limit = 800}) {
    var result = value
        .replaceAll(
          RegExp(
            r'(password|passphrase|token|secret|key|credential)\s*[:=]\s*[^\s,;]+',
            caseSensitive: false,
          ),
          '[redacted-secret]',
        )
        .replaceAll(
          RegExp(r'(bearer\s+)[A-Za-z0-9._~+/=-]+', caseSensitive: false),
          '[redacted-token]',
        )
        .replaceAll(RegExp(r'(?<!\d)\d{7,}(?!\d)'), '[redacted-number]')
        .replaceAll(
          RegExp(r'[A-Z]:\\[^\s]+', caseSensitive: false),
          '[redacted-path]',
        )
        .replaceAll(
          RegExp(r'/data/user/\d+/[^\s]+', caseSensitive: false),
          '[redacted-path]',
        );
    if (result.length > limit) result = '${result.substring(0, limit)}…';
    return result;
  }

  static String _sanitizeStack(String value) =>
      _sanitizeText(value, limit: _maxStackCharacters);

  static String _safeIdentifier(String value) => value
      .replaceAll(RegExp(r'[^A-Za-z0-9_.:-]'), '_')
      .substring(0, min(value.length, 120));

  static String _withOffset(DateTime value) {
    final offset = value.timeZoneOffset;
    final sign = offset.isNegative ? '-' : '+';
    final absolute = offset.abs();
    final hours = absolute.inHours.toString().padLeft(2, '0');
    final minutes = (absolute.inMinutes % 60).toString().padLeft(2, '0');
    return '${value.toIso8601String()}$sign$hours:$minutes';
  }

  static String _fileTimestamp(DateTime value) =>
      '${value.year.toString().padLeft(4, '0')}${value.month.toString().padLeft(2, '0')}${value.day.toString().padLeft(2, '0')}_${value.hour.toString().padLeft(2, '0')}${value.minute.toString().padLeft(2, '0')}${value.second.toString().padLeft(2, '0')}';

  static String _newId(Random random) {
    final bytes = List<int>.generate(12, (_) => random.nextInt(256));
    return base64UrlEncode(bytes).replaceAll('=', '');
  }

  static DiagnosticSeverity _severityFrom(String? value) => switch (value) {
    'DEBUG' => DiagnosticSeverity.debug,
    'WARNING' => DiagnosticSeverity.warning,
    'ERROR' => DiagnosticSeverity.error,
    'FATAL' => DiagnosticSeverity.fatal,
    _ => DiagnosticSeverity.info,
  };

  Future<T> _withFileLock<T>(File lockFile, Future<T> Function() action) async {
    await lockFile.parent.create(recursive: true);
    final handle = await lockFile.open(mode: FileMode.append);
    try {
      final deadline = _now().add(const Duration(seconds: 30));
      while (true) {
        try {
          await handle.lock(FileLock.exclusive);
          break;
        } on FileSystemException {
          if (_now().isAfter(deadline)) rethrow;
          await Future<void>.delayed(const Duration(milliseconds: 25));
        }
      }
      return await action();
    } finally {
      await handle.close();
    }
  }
}

final class DiagnosticOperation {
  DiagnosticOperation._({
    required this.logger,
    required this.module,
    required this.eventCode,
    required this.correlationId,
    required this.stopwatch,
    required this.metadata,
  });

  final DiagnosticLogService logger;
  final String module;
  final String eventCode;
  final String correlationId;
  final Stopwatch stopwatch;
  final Map<String, Object?> metadata;
  bool _finished = false;

  void complete({String result = 'committed'}) {
    if (_finished) return;
    _finished = true;
    stopwatch.stop();
    logger.info(
      module: module,
      eventCode: '$eventCode.completed',
      message: 'Operation completed',
      correlationId: correlationId,
      metadata: <String, Object?>{
        ...metadata,
        'result': result,
        'duration_ms': stopwatch.elapsedMilliseconds,
      },
    );
  }

  void reject(String errorCode, {StackTrace? stackTrace}) {
    if (_finished) return;
    _finished = true;
    stopwatch.stop();
    logger.warning(
      module: module,
      eventCode: '$eventCode.rejected',
      message: 'Operation rejected',
      correlationId: correlationId,
      errorCode: errorCode,
      metadata: <String, Object?>{
        ...metadata,
        'result': 'rejected',
        'failure_code': errorCode,
        'duration_ms': stopwatch.elapsedMilliseconds,
      },
    );
    if (stackTrace != null && errorCode == 'database_open_failed') {
      logger.error(
        module: module,
        eventCode: '$eventCode.error',
        message: 'Database operation failed',
        correlationId: correlationId,
        errorCode: errorCode,
        stackTrace: stackTrace,
      );
    }
  }

  void fail(Object error, StackTrace stackTrace) {
    if (_finished) return;
    _finished = true;
    stopwatch.stop();
    logger.error(
      module: module,
      eventCode: '$eventCode.failed',
      message: 'Operation failed',
      correlationId: correlationId,
      exception: error,
      stackTrace: stackTrace,
      metadata: <String, Object?>{
        ...metadata,
        'result': 'failed',
        'duration_ms': stopwatch.elapsedMilliseconds,
      },
    );
  }
}

final class DiagnosticExportException implements Exception {
  const DiagnosticExportException(this.code);

  final String code;

  @override
  String toString() => 'DiagnosticExportException($code)';
}

final class _QueuedEvent {
  const _QueuedEvent(this.value, this.severity);

  final Map<String, Object?> value;
  final DiagnosticSeverity severity;
}
