import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:tagerly/core/errors/app_error.dart';
import 'package:tagerly/data/database/production_database_bootstrap.dart';
import 'package:tagerly/services/security/security_contracts.dart';

void main() {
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
}
