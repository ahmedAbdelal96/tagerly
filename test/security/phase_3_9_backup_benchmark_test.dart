import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

import 'package:tagerly/data/database/app_database.dart';
import 'package:tagerly/services/backup/encrypted_backup_service.dart';
import 'package:tagerly/services/security/security_contracts.dart';

void main() {
  test(
    'measures encrypted backup streaming on a bounded relational fixture',
    () async {
      final root = await Directory.systemTemp.createTemp(
        'tagerly_phase_3_9_bench_',
      );
      addTearDown(() => root.delete(recursive: true));
      final sourceFile = File(p.join(root.path, 'source.db'));
      final db = AppDatabase.encryptedFile(
        file: sourceFile,
        passphrase: 'benchmark-db-key',
        runInBackground: false,
      );
      addTearDown(db.close);
      await db.inspectHealth();
      await db.batch(
        (batch) => batch.insertAll(
          db.expenseCategories,
          List<ExpenseCategoriesCompanion>.generate(
            5000,
            (index) => ExpenseCategoriesCompanion.insert(
              code: 'bench_$index',
              name: 'Benchmark category $index',
              normalizedName: 'benchmark category $index',
              createdAtEpoch: index,
            ),
          ),
        ),
      );
      await db.customStatement('PRAGMA wal_checkpoint(TRUNCATE);');
      final storage = MemorySecureStorage();
      final service = EncryptedBackupService(
        database: db,
        storage: storage,
        privateDirectory: Directory(p.join(root.path, 'backups')),
        now: () => DateTime(2026, 12, 7, 2, 5),
        random: Random(7),
      );
      await service.configureRecoverySecret('benchmark-recovery-secret');
      final stopwatch = Stopwatch()..start();
      final result = await service.createManual();
      stopwatch.stop();
      final sourceBytes = await sourceFile.length();
      final backupBytes = await result.file.length();
      final firstBytes = await result.file
          .openRead(0, 4)
          .fold<List<int>>(
            <int>[],
            (bytes, chunk) => <int>[...bytes, ...chunk],
          );
      expect(utf8.decode(firstBytes), 'TGRB');
      // Keep the fixture and method explicit; peak RSS is not exposed by the
      // Windows Flutter test runner, so it is not presented as a measurement.
      stdout.writeln(
        jsonEncode(<String, Object>{
          'dataset': 'schema v9, 5000 expense-category rows',
          'encrypted': 'chacha20',
          'sourceBytes': sourceBytes,
          'backupBytes': backupBytes,
          'createMilliseconds': stopwatch.elapsedMilliseconds,
          'peakMemory': 'not available from host test runner',
        }),
      );
    },
  );
}
