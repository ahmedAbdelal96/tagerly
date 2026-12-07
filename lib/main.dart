import 'dart:io';
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:flutter/services.dart';

import 'app/tagerly_app.dart';
import 'data/database/app_database.dart';
import 'data/database/production_database_bootstrap.dart';
import 'services/backup/encrypted_backup_service.dart';
import 'services/backup/android_backup_platform.dart';
import 'services/security/android_secure_storage.dart';

const _backupWorkerChannel = MethodChannel(
  'com.devspherex.tagerly/backup_worker',
);

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  unawaited(AndroidBackupPlatform().scheduleDailyAutomaticBackup());
  runApp(const ProviderScope(child: TagerlyApp()));
}

/// Headless entrypoint used by Android's persistent daily backup worker.
@pragma('vm:entry-point')
void tagerlyBackupWorker() {
  WidgetsFlutterBinding.ensureInitialized();
  _backupWorkerChannel.setMethodCallHandler((call) async {
    if (call.method != 'runAutomaticBackup') return false;
    AppDatabase? database;
    try {
      final supportDir = await getApplicationSupportDirectory();
      database = await ProductionDatabaseBootstrap(AndroidSecureStorage())
          .open(File(p.join(supportDir.path, 'tagerly.db')));
      final service = EncryptedBackupService(
        database: database,
        storage: AndroidSecureStorage(),
        privateDirectory: Directory(p.join(supportDir.path, 'backups')),
      );
      await service.createAutomatic();
      return true;
    } on Object {
      return false;
    } finally {
      await database?.close();
    }
  });
}
