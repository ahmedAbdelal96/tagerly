import 'dart:convert';
import 'dart:io';

import 'package:cryptography/cryptography.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

import 'package:tagerly/core/errors/app_error.dart';
import 'package:tagerly/data/database/app_database.dart';
import 'package:tagerly/data/database/production_database_bootstrap.dart';
import 'package:tagerly/services/backup/encrypted_backup_service.dart';
import 'package:tagerly/services/diagnostics/diagnostic_log_service.dart';
import 'package:tagerly/services/security/activation_service.dart';
import 'package:tagerly/services/security/licensed_database_session.dart';
import 'package:tagerly/services/security/security_contracts.dart';

void main() {
  test(
    'signed permanent activation rejects tampering and wrong installation',
    () async {
      final algorithm = Ed25519();
      final keyPair = await algorithm.newKeyPair();
      final publicKey = await keyPair.extractPublicKey();
      final storage = MemorySecureStorage(installationId: 'install-a');
      final verifier = LicenseVerifier(publicKey: publicKey.bytes);
      final activation = ActivationService(
        storage: storage,
        verifier: verifier,
      );
      final token = await _token(
        algorithm: algorithm,
        keyPair: keyPair,
        installationId: 'install-a',
      );

      expect((await activation.activate(token)).isActive, isTrue);
      expect((await activation.status()).isActive, isTrue);
      await activation.requireActive();

      final tampered = token.replaceFirst('TGRL1.', 'TGRL1.x');
      expect(
        (await activation.activate(tampered)).state,
        ActivationState.invalid,
      );
      expect((await activation.status()).isActive, isTrue);

      final otherStorage = MemorySecureStorage(installationId: 'install-b');
      final otherActivation = ActivationService(
        storage: otherStorage,
        verifier: verifier,
      );
      expect(
        (await otherActivation.activate(token)).state,
        ActivationState.invalid,
      );
    },
  );

  test(
    'encrypted manual backup authenticates and restores to a new key',
    () async {
      final root = await Directory.systemTemp.createTemp('tagerly_phase_3_9_');
      addTearDown(() => root.delete(recursive: true));
      final sourceFile = File(p.join(root.path, 'source.db'));
      final source = AppDatabase.encryptedFile(
        file: sourceFile,
        passphrase: 'source-db-key',
        runInBackground: false,
      );
      await source.inspectHealth();
      await source.customStatement('''
      INSERT INTO expense_categories
        (code, name, normalized_name, active, is_system, created_at_epoch)
      VALUES ('backup_test', 'Backup Test', 'backup test', 1, 0, 1)
    ''');
      addTearDown(source.close);

      final storage = MemorySecureStorage(installationId: 'backup-install-a');
      final diagnostics = DiagnosticLogService(
        directory: Directory(p.join(root.path, 'diagnostics')),
      );
      await diagnostics.initialize(Directory(p.join(root.path, 'diagnostics')));
      final service = EncryptedBackupService(
        database: source,
        storage: storage,
        privateDirectory: Directory(p.join(root.path, 'backups')),
        now: () => DateTime(2026, 12, 7, 2, 5),
        diagnostics: diagnostics,
      );
      await service.configureRecoverySecret('recovery-secret-123');
      final manual = await service.createManual();
      await diagnostics.flush();
      final diagnosticText = await _diagnosticText(diagnostics);
      expect(diagnosticText, contains('backup.manual.completed'));
      final header = await manual.file
          .openRead(0, 4)
          .fold<List<int>>(
            <int>[],
            (bytes, chunk) => <int>[...bytes, ...chunk],
          );
      expect(utf8.decode(header, allowMalformed: true), 'TGRB');

      final validPreview = await service.preview(
        backup: manual.file,
        recoverySecret: 'recovery-secret-123',
      );
      expect(validPreview.valid, isTrue);
      expect(validPreview.schemaVersion, 9);
      expect(
        (await service.preview(
          backup: manual.file,
          recoverySecret: 'wrong-recovery-secret',
        )).valid,
        isFalse,
      );

      final tampered = File(p.join(root.path, 'tampered.tagerlybackup'));
      final bytes = await manual.file.readAsBytes();
      bytes[bytes.length - 1] ^= 1;
      await tampered.writeAsBytes(bytes, flush: true);
      expect(
        (await service.preview(
          backup: tampered,
          recoverySecret: 'recovery-secret-123',
        )).valid,
        isFalse,
      );

      // A production owner closes the managed database before candidate
      // migration/validation; the service then swaps only after validation.
      await source.close();
      final destination = File(p.join(root.path, 'destination.db'));
      final restored = await service.restore(
        backup: manual.file,
        recoverySecret: 'recovery-secret-123',
        destination: destination,
        destinationKey: 'destination-db-key',
        confirmed: true,
      );
      expect(restored.replaced, isTrue);

      final restoredDb = AppDatabase.encryptedFile(
        file: destination,
        passphrase: 'destination-db-key',
        runInBackground: false,
      );
      addTearDown(restoredDb.close);
      await restoredDb.inspectHealth();
      final rows = await restoredDb
          .customSelect(
            "SELECT code FROM expense_categories WHERE code = 'backup_test'",
          )
          .get();
      expect(rows, hasLength(1));
      await diagnostics.flush();
      expect(
        await _diagnosticText(diagnostics),
        contains('backup.restore.completed'),
      );
    },
  );

  test(
    'missing key for an existing database fails closed without replacement',
    () async {
      final root = await Directory.systemTemp.createTemp(
        'tagerly_phase_3_9_key_',
      );
      addTearDown(() => root.delete(recursive: true));
      final file = File(p.join(root.path, 'existing.db'));
      final original = AppDatabase.encryptedFile(
        file: file,
        passphrase: 'original-key',
        runInBackground: false,
      );
      await original.inspectHealth();
      await original.close();
      final before = await file.readAsBytes();
      expect(
        () => ProductionDatabaseBootstrap(
          MemorySecureStorage(installationId: 'key-test'),
        ).open(file),
        throwsA(isA<StateError>()),
      );
      expect(await file.readAsBytes(), before);
    },
  );

  test(
    'licensed database session rejects ordinary work before activation',
    () async {
      final db = AppDatabase.inMemory();
      addTearDown(db.close);
      final gate = ActivationService(
        storage: MemorySecureStorage(),
        verifier: LicenseVerifier(publicKey: const <int>[]),
      );
      final session = LicensedDatabaseSession(database: db, gate: gate);
      expect(
        () => session.read((database) async => database.inspectHealth()),
        throwsA(isA<ValidationFailure>()),
      );
    },
  );

  test(
    'automatic backup retains one valid file and skips a duplicate local date',
    () async {
      final root = await Directory.systemTemp.createTemp(
        'tagerly_phase_3_9_auto_',
      );
      addTearDown(() => root.delete(recursive: true));
      final source = AppDatabase.encryptedFile(
        file: File(p.join(root.path, 'source.db')),
        passphrase: 'source-db-key',
        runInBackground: false,
      );
      await source.inspectHealth();
      addTearDown(source.close);
      final service = EncryptedBackupService(
        database: source,
        storage: MemorySecureStorage(),
        privateDirectory: Directory(p.join(root.path, 'backups')),
        now: () => DateTime(2026, 12, 7, 2, 5),
      );

      final first = await service.createAutomatic();
      final second = await service.createAutomatic();
      expect(second.bytes, first.bytes);
      expect((await service.automaticStatus()).available, isTrue);
      expect(
        (await Directory(p.join(root.path, 'backups')).list().toList())
            .whereType<File>()
            .map((file) => p.basename(file.path))
            .where((name) => name == EncryptedBackupService.automaticFileName),
        hasLength(1),
      );
    },
  );
}

Future<String> _diagnosticText(DiagnosticLogService diagnostics) async {
  final directory = diagnostics.directory;
  if (directory == null) return '';
  final chunks = <String>[];
  await for (final entity in directory.list()) {
    if (entity is File && entity.path.endsWith('.jsonl')) {
      chunks.add(await entity.readAsString());
    }
  }
  return chunks.join('\n');
}

Future<String> _token({
  required Ed25519 algorithm,
  required KeyPair keyPair,
  required String installationId,
}) async {
  final payload = canonicalLicensePayload(
    productId: 'tagerly',
    installationId: installationId,
    licenseId: 'license-1',
    keyId: 'test-key',
    issuedAtEpoch: 1,
    features: <String>['core'],
    version: 1,
  );
  final signature = await algorithm.sign(
    utf8.encode(payload),
    keyPair: keyPair,
  );
  return 'TGRL1.${base64UrlEncode(utf8.encode(payload))}.${base64UrlEncode(signature.bytes)}';
}
