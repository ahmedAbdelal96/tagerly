import 'dart:io';

import 'package:path/path.dart' as p;

import '../../core/errors/app_error.dart';
import '../../services/backup/encrypted_backup_service.dart';
import '../../services/diagnostics/diagnostic_log_service.dart';
import '../../services/security/security_contracts.dart';
import 'app_database.dart';

/// Opens the one production database without ever replacing an existing file.
final class ProductionDatabaseBootstrap {
  const ProductionDatabaseBootstrap(this.storage, {this.diagnostics});

  final SecureStorage storage;
  final DiagnosticLogService? diagnostics;

  Future<AppDatabase> open(File file) async {
    final exists = await file.exists();
    diagnostics?.info(
      module: 'database',
      eventCode: exists
          ? 'database.existing_discovered'
          : 'database.first_install_discovered',
      message: exists
          ? 'Existing database discovered'
          : 'New database file expected',
      metadata: <String, Object?>{'stage': 'discovery', 'is_encrypted': true},
    );
    String key;
    try {
      key = await storage.databaseKey(existingDatabase: exists);
    } catch (error, stackTrace) {
      diagnostics?.error(
        module: 'database',
        eventCode: 'database.key_unavailable',
        message: 'Database key unavailable',
        errorCode: 'database_key_unavailable',
        exception: error,
        stackTrace: stackTrace,
      );
      rethrow;
    }
    if (key.isEmpty) {
      diagnostics?.error(
        module: 'database',
        eventCode: 'database.key_missing',
        message: 'Database key missing',
        errorCode: 'database_key_unavailable',
      );
      throw const DatabaseFailure('database_key_unavailable');
    }
    final database = AppDatabase.encryptedFile(
      file: file,
      passphrase: key,
      runInBackground: true,
      diagnostics: diagnostics,
    );
    final recoverySnapshot = File('${file.path}.migration-recovery.db');
    final backup = EncryptedBackupService(
      database: database,
      storage: storage,
      privateDirectory: Directory(p.join(file.parent.path, 'backups')),
      diagnostics: diagnostics,
    );
    DiagnosticOperation? migrationOperation;
    try {
      return await backup.withMaintenanceLock(() async {
        final previousSchema = exists
            ? AppDatabase.readEncryptedSchemaVersion(
                file: file,
                passphrase: key,
              )
            : AppDatabase.currentSchemaVersion;
        diagnostics?.info(
          module: 'database',
          eventCode: 'database.schema_detected',
          message: 'Database schema detected',
          metadata: <String, Object?>{
            'schema_version': previousSchema,
            'target_schema_version': AppDatabase.currentSchemaVersion,
          },
        );
        if (previousSchema > AppDatabase.currentSchemaVersion) {
          diagnostics?.warning(
            module: 'database',
            eventCode: 'database.future_schema_rejected',
            message: 'Unsupported future schema rejected',
            metadata: <String, Object?>{
              'schema_version': previousSchema,
              'target_schema_version': AppDatabase.currentSchemaVersion,
              'result': 'rejected',
            },
          );
          throw const DatabaseFailure('database_schema_newer_than_app');
        }
        final migrationRequired =
            exists && previousSchema < AppDatabase.currentSchemaVersion;
        if (migrationRequired) {
          migrationOperation = diagnostics?.startOperation(
            module: 'database',
            eventCode: 'database.migration',
            metadata: <String, Object?>{
              'schema_version': previousSchema,
              'target_schema_version': AppDatabase.currentSchemaVersion,
            },
          );
          try {
            await backup.createMigrationRecoverySnapshot(
              destination: recoverySnapshot,
            );
            diagnostics?.info(
              module: 'database',
              eventCode: 'database.recovery_snapshot.created',
              message: 'Pre-migration recovery snapshot created',
              metadata: <String, Object?>{
                'schema_version': previousSchema,
                'target_schema_version': AppDatabase.currentSchemaVersion,
              },
            );
          } catch (error, stackTrace) {
            migrationOperation?.fail(error, stackTrace);
            rethrow;
          }
        } else {
          diagnostics?.info(
            module: 'database',
            eventCode: 'database.same_schema_fast_start',
            message: 'Same-schema database startup',
            metadata: <String, Object?>{
              'schema_version': previousSchema,
              'target_schema_version': AppDatabase.currentSchemaVersion,
            },
          );
          migrationOperation?.complete(result: 'migrated');
        }
        final health = await database.inspectHealth();
        if (!health.isReady ||
            !health.isEncrypted ||
            health.schemaVersion != AppDatabase.currentSchemaVersion ||
            health.cipherVersion == 'none' ||
            health.journalMode.toLowerCase() != 'wal' ||
            health.synchronousMode != 2 ||
            !health.foreignKeysEnabled) {
          diagnostics?.error(
            module: 'database',
            eventCode: 'database.health_check_failed',
            message: 'Database health check failed',
            errorCode: 'database_open_failed',
            metadata: <String, Object?>{
              'schema_version': health.schemaVersion,
              'target_schema_version': AppDatabase.currentSchemaVersion,
              'is_encrypted': health.isEncrypted,
              'journal_mode': health.journalMode,
              'foreign_keys': health.foreignKeysEnabled,
              'cipher': health.cipherVersion,
            },
          );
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
          diagnostics?.info(
            module: 'database',
            eventCode: 'database.integrity_verified',
            message: 'Database integrity verified after migration',
            metadata: <String, Object?>{
              'schema_version': health.schemaVersion,
              'target_schema_version': AppDatabase.currentSchemaVersion,
            },
          );
        }
        if (await recoverySnapshot.exists()) {
          await recoverySnapshot.delete();
        }
        diagnostics?.info(
          module: 'database',
          eventCode: 'database.opened',
          message: 'Encrypted database opened',
          metadata: <String, Object?>{
            'schema_version': health.schemaVersion,
            'target_schema_version': AppDatabase.currentSchemaVersion,
            'is_encrypted': health.isEncrypted,
          },
        );
        return database;
      });
    } catch (error, stackTrace) {
      // A migration operation may fail while Drift opens the database or
      // while post-migration integrity checks run.
      migrationOperation?.fail(error, stackTrace);
      diagnostics?.recordException(
        module: 'database',
        eventCode: 'database.open_failed',
        error: error,
        stackTrace: stackTrace,
        errorCode: error is DatabaseFailure ? error.code : null,
      );
      await database.close();
      rethrow;
    }
  }
}
