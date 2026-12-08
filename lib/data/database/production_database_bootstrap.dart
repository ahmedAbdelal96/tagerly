import 'dart:io';

import 'package:path/path.dart' as p;

import '../../core/errors/app_error.dart';
import '../../services/backup/encrypted_backup_service.dart';
import '../../services/security/security_contracts.dart';
import 'app_database.dart';

/// Opens the one production database without ever replacing an existing file.
final class ProductionDatabaseBootstrap {
  const ProductionDatabaseBootstrap(this.storage);

  final SecureStorage storage;

  Future<AppDatabase> open(File file) async {
    final exists = await file.exists();
    final key = await storage.databaseKey(existingDatabase: exists);
    if (key.isEmpty) {
      throw const DatabaseFailure('database_key_unavailable');
    }
    final database = AppDatabase.encryptedFile(
      file: file,
      passphrase: key,
      runInBackground: true,
    );
    final recoverySnapshot = File('${file.path}.migration-recovery.db');
    final backup = EncryptedBackupService(
      database: database,
      storage: storage,
      privateDirectory: Directory(p.join(file.parent.path, 'backups')),
    );
    try {
      return await backup.withMaintenanceLock(() async {
        final previousSchema = exists
            ? AppDatabase.readEncryptedSchemaVersion(
                file: file,
                passphrase: key,
              )
            : AppDatabase.currentSchemaVersion;
        if (previousSchema > AppDatabase.currentSchemaVersion) {
          throw const DatabaseFailure('database_schema_newer_than_app');
        }
        final migrationRequired =
            exists && previousSchema < AppDatabase.currentSchemaVersion;
        if (migrationRequired) {
          await backup.createMigrationRecoverySnapshot(
            destination: recoverySnapshot,
          );
        }
        final health = await database.inspectHealth();
        if (!health.isReady ||
            !health.isEncrypted ||
            health.schemaVersion != AppDatabase.currentSchemaVersion ||
            health.cipherVersion == 'none' ||
            health.journalMode.toLowerCase() != 'wal' ||
            health.synchronousMode != 2 ||
            !health.foreignKeysEnabled) {
          throw const DatabaseFailure('database_open_failed');
        }
        if (migrationRequired) {
          final integrity = await database
              .customSelect('PRAGMA integrity_check;')
              .getSingle();
          if (integrity.data.values.first != 'ok') {
            throw const DatabaseFailure('database_integrity_failed');
          }
          final foreignKeys = await database
              .customSelect('PRAGMA foreign_key_check;')
              .get();
          if (foreignKeys.isNotEmpty) {
            throw const DatabaseFailure('database_foreign_key_failed');
          }
        }
        if (await recoverySnapshot.exists()) {
          await recoverySnapshot.delete();
        }
        return database;
      });
    } catch (_) {
      await database.close();
      rethrow;
    }
  }
}
