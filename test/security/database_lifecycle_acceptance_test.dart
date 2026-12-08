import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart' as sqlite;
import 'package:tagerly/core/errors/app_error.dart';
import 'package:tagerly/data/database/database_lifecycle_lock.dart';
import 'package:tagerly/data/database/production_database_bootstrap.dart';
import 'package:tagerly/services/security/security_contracts.dart';

void main() {
  test('maintenance lock serializes independent lifecycle owners', () async {
    final directory = await Directory.systemTemp.createTemp(
      'tagerly_lifecycle_lock_',
    );
    addTearDown(() => directory.delete(recursive: true));
    final databaseFile = File(p.join(directory.path, 'tagerly.db'));
    final events = <String>[];

    final first = withDatabaseLifecycleLock(
      databaseFile: databaseFile,
      action: () async {
        events.add('first-start');
        await Future<void>.delayed(const Duration(milliseconds: 20));
        events.add('first-end');
      },
    );
    final second = withDatabaseLifecycleLock(
      databaseFile: databaseFile,
      action: () async {
        events.add('second-start');
        events.add('second-end');
      },
    );
    await Future.wait([first, second]);

    expect(events, ['first-start', 'first-end', 'second-start', 'second-end']);
  });

  test('production bootstrap reopens the same encrypted database', () async {
    final directory = await Directory.systemTemp.createTemp(
      'tagerly_lifecycle_reopen_',
    );
    addTearDown(() => directory.delete(recursive: true));
    final file = File(p.join(directory.path, 'tagerly.db'));
    final storage = MemorySecureStorage(installationId: 'lifecycle-install');
    final bootstrap = ProductionDatabaseBootstrap(storage);

    final first = await bootstrap.open(file);
    final firstHealth = await first.inspectHealth();
    expect(firstHealth.isReady, isTrue, reason: firstHealth.errorDetail);
    expect(firstHealth.isEncrypted, isTrue);
    expect(firstHealth.cipherVersion, isNot('none'));
    expect(firstHealth.journalMode.toLowerCase(), 'wal');
    expect(firstHealth.synchronousMode, 2);
    expect(firstHealth.foreignKeysEnabled, isTrue);
    await first.customStatement(
      'CREATE TABLE lifecycle_marker (value TEXT NOT NULL);',
    );
    await first.customStatement(
      "INSERT INTO lifecycle_marker(value) VALUES ('committed');",
    );
    await first.close();

    final second = await bootstrap.open(file);
    final rows = await second
        .customSelect('SELECT value FROM lifecycle_marker')
        .get();
    expect(rows.single.read<String>('value'), 'committed');
    expect((await second.inspectHealth()).schemaVersion, 9);
    await second.close();
    expect(await File('${file.path}.migration-recovery.db').exists(), isFalse);
  });

  test(
    'existing database without its key fails closed without replacement',
    () async {
      final directory = await Directory.systemTemp.createTemp(
        'tagerly_lifecycle_missing_key_',
      );
      addTearDown(() => directory.delete(recursive: true));
      final file = File(p.join(directory.path, 'tagerly.db'));
      final ownerStorage = MemorySecureStorage();
      final owner = await ProductionDatabaseBootstrap(ownerStorage).open(file);
      await owner.close();
      final before = await file.readAsBytes();

      expect(
        () => ProductionDatabaseBootstrap(MemorySecureStorage()).open(file),
        throwsA(isA<StateError>()),
      );

      expect(await file.exists(), isTrue);
      expect(await file.readAsBytes(), before);
      expect(String.fromCharCodes(before.take(15)), isNot('SQLite format 3'));
    },
  );

  test(
    'wrong key is rejected after opening health and does not replace data',
    () async {
      final directory = await Directory.systemTemp.createTemp(
        'tagerly_lifecycle_wrong_key_',
      );
      addTearDown(() => directory.delete(recursive: true));
      final file = File(p.join(directory.path, 'tagerly.db'));
      final ownerStorage = MemorySecureStorage();
      final owner = await ProductionDatabaseBootstrap(ownerStorage).open(file);
      await owner.close();
      final before = await file.readAsBytes();

      final wrongStorage = MemorySecureStorage();
      await wrongStorage.write('test.database.key', 'wrong-key');
      expect(
        () => ProductionDatabaseBootstrap(wrongStorage).open(file),
        throwsA(isA<DatabaseFailure>()),
      );

      expect(await file.exists(), isTrue);
      expect(await file.readAsBytes(), before);
      expect(String.fromCharCodes(before.take(15)), isNot('SQLite format 3'));
    },
  );

  test(
    'future schema is rejected without replacing the encrypted database',
    () async {
      final directory = await Directory.systemTemp.createTemp(
        'tagerly_lifecycle_future_schema_',
      );
      addTearDown(() => directory.delete(recursive: true));
      final file = File(p.join(directory.path, 'tagerly.db'));
      final storage = MemorySecureStorage();
      final database = await ProductionDatabaseBootstrap(storage).open(file);
      await database.close();
      final key = await storage.read('test.database.key');
      final raw = sqlite.sqlite3.open(file.path);
      raw.execute("PRAGMA key = '$key';");
      raw.execute('PRAGMA user_version = 10;');
      raw.close();
      final before = await file.readAsBytes();

      expect(
        () => ProductionDatabaseBootstrap(storage).open(file),
        throwsA(isA<DatabaseFailure>()),
      );
      expect(await file.readAsBytes(), before);
      expect(
        await File('${file.path}.migration-recovery.db').exists(),
        isFalse,
      );
    },
  );

  test(
    'failed migration keeps an encrypted recovery snapshot for retry',
    () async {
      final directory = await Directory.systemTemp.createTemp(
        'tagerly_lifecycle_migration_failure_',
      );
      addTearDown(() => directory.delete(recursive: true));
      final file = File(p.join(directory.path, 'tagerly.db'));
      final storage = MemorySecureStorage();
      final database = await ProductionDatabaseBootstrap(storage).open(file);
      await database.customStatement(
        'CREATE TABLE lifecycle_failure_marker (value TEXT NOT NULL);',
      );
      await database.customStatement(
        "INSERT INTO lifecycle_failure_marker(value) VALUES ('preserved');",
      );
      await database.close();
      final key = await storage.read('test.database.key');
      final raw = sqlite.sqlite3.open(file.path);
      raw.execute("PRAGMA key = '$key';");
      raw.execute('PRAGMA user_version = 8;');
      raw.close();

      final bootstrap = ProductionDatabaseBootstrap(storage);
      Object? firstFailure;
      try {
        await bootstrap.open(file);
      } catch (error) {
        firstFailure = error;
      }
      expect(firstFailure, isA<DatabaseFailure>());
      final recovery = File('${file.path}.migration-recovery.db');
      expect(await recovery.exists(), isTrue);

      final preserved = sqlite.sqlite3.open(file.path);
      preserved.execute("PRAGMA key = '$key';");
      expect(
        preserved
            .select('SELECT value FROM lifecycle_failure_marker')
            .single
            .values,
        ['preserved'],
      );
      preserved.close();

      Object? secondFailure;
      try {
        await bootstrap.open(file);
      } catch (error) {
        secondFailure = error;
      }
      expect(secondFailure, isA<DatabaseFailure>());
      expect(await recovery.exists(), isTrue);
    },
  );
}
