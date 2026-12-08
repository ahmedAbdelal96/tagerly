import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

import 'package:tagerly/data/database/app_database.dart';
import 'package:tagerly/core/errors/app_error.dart';
import 'package:tagerly/services/backup/encrypted_backup_service.dart';
import 'package:tagerly/services/security/app_lock_service.dart';
import 'package:tagerly/services/security/security_contracts.dart';

void main() {
  test(
    'stores only a salted PIN digest and throttles repeated failures',
    () async {
      final storage = MemorySecureStorage();
      final service = AppLockService(storage: storage);

      await service.configure('1234', timeoutMinutes: 1);
      final stored = await storage.read('app.lock.record.v1');
      expect(stored, isNotNull);
      expect(stored, isNot(contains('1234')));
      expect(stored, contains('PBKDF2-HMAC-SHA256'));
      expect(await service.verify('9999'), isFalse);
      expect(await service.verify('9999'), isFalse);
      expect(await service.verify('9999'), isFalse);
      expect(await service.verify('9999'), isFalse);
      expect(await service.verify('9999'), isFalse);
      await expectLater(
        service.verify('1234'),
        throwsA(isA<ValidationFailure>()),
      );
      expect(await service.status(), isA<AppLockStatus>());
      expect(
        await AppLockService(
          storage: storage,
        ).verify('1234', now: DateTime.now().add(const Duration(seconds: 31))),
        isTrue,
      );
    },
  );

  test('portable backup rejects wrong, truncated and modified files', () async {
    final root = await Directory.systemTemp.createTemp('tagerly_phase_5_');
    addTearDown(() => root.delete(recursive: true));
    final source = AppDatabase.encryptedFile(
      file: File(p.join(root.path, 'source.db')),
      passphrase: 'phase-5-source-key',
      runInBackground: false,
    );
    addTearDown(source.close);
    await source.inspectHealth();
    final service = EncryptedBackupService(
      database: source,
      storage: MemorySecureStorage(),
      privateDirectory: Directory(p.join(root.path, 'backups')),
      now: () => DateTime(2026, 12, 8, 3),
    );
    await service.configureRecoverySecret('phase-5-recovery-secret');
    final result = await service.createManual();

    expect(
      (await service.preview(
        backup: result.file,
        recoverySecret: 'wrong-phase-5-secret',
      )).valid,
      isFalse,
    );
    final truncated = File(p.join(root.path, 'truncated.tagerlybackup'));
    final bytes = await result.file.readAsBytes();
    await truncated.writeAsBytes(bytes.sublist(0, bytes.length - 3));
    expect(
      (await service.preview(
        backup: truncated,
        recoverySecret: 'phase-5-recovery-secret',
      )).valid,
      isFalse,
    );
    final tampered = File(p.join(root.path, 'tampered.tagerlybackup'));
    bytes[bytes.length - 1] ^= 1;
    await tampered.writeAsBytes(bytes);
    expect(
      (await service.preview(
        backup: tampered,
        recoverySecret: 'phase-5-recovery-secret',
      )).valid,
      isFalse,
    );
    expect((await service.history()).single.valid, isTrue);
  });

  test('cancelled restore does not replace the destination database', () async {
    final root = await Directory.systemTemp.createTemp(
      'tagerly_phase_5_restore_',
    );
    addTearDown(() => root.delete(recursive: true));
    final source = AppDatabase.encryptedFile(
      file: File(p.join(root.path, 'source.db')),
      passphrase: 'phase-5-source-key',
      runInBackground: false,
    );
    final destination = File(p.join(root.path, 'destination.db'));
    final current = AppDatabase.encryptedFile(
      file: destination,
      passphrase: 'phase-5-destination-key',
      runInBackground: false,
    );
    addTearDown(source.close);
    addTearDown(current.close);
    await source.inspectHealth();
    await current.inspectHealth();
    await current.customStatement(
      'CREATE TABLE IF NOT EXISTS keep_me (value TEXT NOT NULL);',
    );
    await current.customStatement(
      "INSERT INTO keep_me(value) VALUES ('current');",
    );
    final service = EncryptedBackupService(
      database: source,
      storage: MemorySecureStorage(),
      privateDirectory: Directory(p.join(root.path, 'backups')),
    );
    await service.configureRecoverySecret('phase-5-recovery-secret');
    final backup = await service.createManual();
    final result = await service.restore(
      backup: backup.file,
      recoverySecret: 'phase-5-recovery-secret',
      destination: destination,
      destinationKey: 'phase-5-destination-key',
      confirmed: false,
    );
    expect(result.replaced, isFalse);
    final reopened = AppDatabase.encryptedFile(
      file: destination,
      passphrase: 'phase-5-destination-key',
      runInBackground: false,
    );
    addTearDown(reopened.close);
    final rows = await reopened.customSelect('SELECT value FROM keep_me').get();
    expect(rows.single.read<String>('value'), 'current');
  });

  test('restores an encrypted snapshot across database keys', () async {
    final root = await Directory.systemTemp.createTemp(
      'tagerly_phase_5_cross_install_',
    );
    addTearDown(() => root.delete(recursive: true));
    final source = AppDatabase.encryptedFile(
      file: File(p.join(root.path, 'source.db')),
      passphrase: 'source-install-key',
      runInBackground: false,
    );
    final destination = File(p.join(root.path, 'destination.db'));
    final current = AppDatabase.encryptedFile(
      file: destination,
      passphrase: 'destination-install-key',
      runInBackground: false,
    );
    addTearDown(source.close);
    await source.inspectHealth();
    await current.inspectHealth();
    await source.customStatement(
      'CREATE TABLE IF NOT EXISTS restore_marker (value TEXT NOT NULL);',
    );
    await source.customStatement(
      "INSERT INTO restore_marker(value) VALUES ('from-source');",
    );
    final service = EncryptedBackupService(
      database: source,
      storage: MemorySecureStorage(),
      privateDirectory: Directory(p.join(root.path, 'backups')),
      now: () => DateTime(2026, 12, 8, 5),
    );
    await service.configureRecoverySecret('phase-5-cross-install-secret');
    final backup = await service.createManual();
    await current.close();

    final result = await service.restore(
      backup: backup.file,
      recoverySecret: 'phase-5-cross-install-secret',
      destination: destination,
      destinationKey: 'destination-install-key',
      confirmed: true,
    );
    expect(result.replaced, isTrue);

    final restored = AppDatabase.encryptedFile(
      file: destination,
      passphrase: 'destination-install-key',
      runInBackground: false,
    );
    addTearDown(restored.close);
    final rows = await restored
        .customSelect('SELECT value FROM restore_marker')
        .get();
    expect(rows.single.read<String>('value'), 'from-source');
  });
}
