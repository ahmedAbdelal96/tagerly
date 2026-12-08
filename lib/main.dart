import 'dart:io';
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:flutter/services.dart';

import 'app/tagerly_app.dart';
import 'core/errors/app_error.dart';
import 'data/database/app_database.dart';
import 'data/database/production_database_bootstrap.dart';
import 'services/backup/encrypted_backup_service.dart';
import 'services/backup/android_backup_platform.dart';
import 'services/security/android_secure_storage.dart';
import 'services/diagnostics/diagnostic_log_service.dart';
import 'app/bootstrap/app_providers.dart';

const _backupWorkerChannel = MethodChannel(
  'com.devspherex.tagerly/backup_worker',
);

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final diagnostics = DiagnosticLogService(debugEnabled: kDebugMode);
  _installGlobalDiagnostics(diagnostics);
  diagnostics.info(
    module: 'app',
    eventCode: 'app.startup.started',
    message: 'Application startup started',
  );
  unawaited(_initializeDiagnostics(diagnostics));
  unawaited(_scheduleAutomaticBackup(diagnostics));
  runApp(
    ProviderScope(
      overrides: [diagnosticLogServiceProvider.overrideWithValue(diagnostics)],
      child: const TagerlyApp(),
    ),
  );
  diagnostics.info(
    module: 'app',
    eventCode: 'app.startup.run_app',
    message: 'Application root mounted',
  );
}

/// Headless entrypoint used by Android's persistent daily backup worker.
@pragma('vm:entry-point')
void tagerlyBackupWorker() {
  WidgetsFlutterBinding.ensureInitialized();
  _backupWorkerChannel.setMethodCallHandler((call) async {
    if (call.method != 'runAutomaticBackup') return false;
    final diagnostics = DiagnosticLogService(debugEnabled: false);
    await _initializeDiagnostics(diagnostics);
    AppDatabase? database;
    try {
      diagnostics.info(
        module: 'backup_worker',
        eventCode: 'backup.worker.started',
        message: 'Automatic backup worker started',
        metadata: const <String, Object?>{'schedule': '02:00'},
      );
      final supportDir = await getApplicationSupportDirectory();
      final storage = AndroidSecureStorage();
      database = await ProductionDatabaseBootstrap(
        storage,
        diagnostics: diagnostics,
      ).open(File(p.join(supportDir.path, 'tagerly.db')));
      final service = EncryptedBackupService(
        database: database,
        storage: storage,
        privateDirectory: Directory(p.join(supportDir.path, 'backups')),
        diagnostics: diagnostics,
      );
      await service.createAutomatic();
      diagnostics.info(
        module: 'backup_worker',
        eventCode: 'backup.worker.completed',
        message: 'Automatic backup worker completed',
      );
      return true;
    } on Object catch (error, stackTrace) {
      diagnostics.recordException(
        module: 'backup_worker',
        eventCode: 'backup.worker.failed',
        error: error,
        stackTrace: stackTrace,
        errorCode: error is AppFailure ? error.code : null,
      );
      return false;
    } finally {
      await database?.close();
      await diagnostics.flush();
    }
  });
}

Future<void> _initializeDiagnostics(DiagnosticLogService diagnostics) async {
  try {
    await diagnostics.initialize(await getApplicationSupportDirectory());
  } on Object {
    // Diagnostics must remain best effort during path-provider failures.
  }
}

Future<void> _scheduleAutomaticBackup(DiagnosticLogService diagnostics) async {
  try {
    final scheduled = await AndroidBackupPlatform()
        .scheduleDailyAutomaticBackup();
    diagnostics.info(
      module: 'backup',
      eventCode: scheduled
          ? 'backup.schedule.registered'
          : 'backup.schedule.unavailable',
      message: scheduled
          ? 'Automatic backup schedule registered'
          : 'Automatic backup schedule unavailable',
      metadata: const <String, Object?>{
        'schedule': '02:00',
        'result': 'checked',
      },
    );
  } on Object catch (error, stackTrace) {
    diagnostics.recordException(
      module: 'backup',
      eventCode: 'backup.schedule.failed',
      error: error,
      stackTrace: stackTrace,
    );
  }
}

void _installGlobalDiagnostics(DiagnosticLogService diagnostics) {
  final previousFlutterError = FlutterError.onError;
  FlutterError.onError = (details) {
    diagnostics.recordException(
      module: 'flutter',
      eventCode: 'flutter.error',
      error: details.exception,
      stackTrace: details.stack ?? StackTrace.current,
    );
    if (previousFlutterError != null) {
      previousFlutterError(details);
    } else {
      FlutterError.presentError(details);
    }
  };

  final previousPlatformError = PlatformDispatcher.instance.onError;
  PlatformDispatcher.instance.onError = (error, stackTrace) {
    diagnostics.recordException(
      module: 'dart',
      eventCode: 'dart.unhandled_error',
      error: error,
      stackTrace: stackTrace,
    );
    return previousPlatformError?.call(error, stackTrace) ?? false;
  };
}
