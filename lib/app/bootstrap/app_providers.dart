import 'dart:convert';
import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../data/database/database_health.dart';
import '../../data/database/app_database.dart';
import '../../data/database/production_database_bootstrap.dart';
import '../../data/database/proof_database.dart';
import '../../services/security/android_secure_storage.dart';
import '../../services/security/activation_service.dart';
import '../../services/security/app_lock_service.dart';
import '../../services/security/licensed_database_session.dart';
import '../../services/security/security_contracts.dart';
import '../../services/backup/encrypted_backup_service.dart';
import '../../services/diagnostics/diagnostic_log_service.dart';

/// Whether development-only inspection routes are enabled.
final devRoutesEnabledProvider = Provider<bool>((ref) => kDebugMode);

/// One diagnostic service is composed at the application boundary and is
/// available before the production database provider is evaluated.
final diagnosticLogServiceProvider = Provider<DiagnosticLogService>((ref) {
  final logger = DiagnosticLogService(debugEnabled: kDebugMode);

  Future<void> initialize() async {
    try {
      await logger.initialize(await getApplicationSupportDirectory());
    } on Object {
      // Logging is best effort and cannot make provider composition fail.
    }
  }

  unawaited(initialize());
  ref.onDispose(logger.dispose);
  return logger;
});

/// The only production secret boundary. The UI never receives keys.
final secureStorageProvider = Provider<SecureStorage>(
  (ref) => AndroidSecureStorage(),
);

/// Release builds inject the owner-controlled public key; an empty key fails
/// closed and is never replaced with a test key.
final licenseVerifierProvider = Provider<LicenseVerifier>((ref) {
  const encoded = String.fromEnvironment('TAGERLY_LICENSE_PUBLIC_KEY');
  final key = encoded.isEmpty ? const <int>[] : _decodePublicKey(encoded);
  return LicenseVerifier(publicKey: key);
});

final activationServiceProvider = Provider<ActivationService>((ref) {
  return ActivationService(
    storage: ref.read(secureStorageProvider),
    verifier: ref.read(licenseVerifierProvider),
    diagnostics: ref.read(diagnosticLogServiceProvider),
  );
});

final appLockServiceProvider = Provider<AppLockService>((ref) {
  return AppLockService(storage: ref.read(secureStorageProvider));
});

final appLockStatusProvider = FutureProvider<AppLockStatus>((ref) {
  return ref.read(appLockServiceProvider).status();
});

/// Opens the durable encrypted production database. The existing proof
/// database below remains an isolated development diagnostic database.
final productionDatabaseProvider = FutureProvider<AppDatabase>((ref) async {
  final supportDir = await getApplicationSupportDirectory();
  final dbFile = File(p.join(supportDir.path, 'tagerly.db'));
  final db = await ProductionDatabaseBootstrap(
    ref.read(secureStorageProvider),
    diagnostics: ref.read(diagnosticLogServiceProvider),
  ).open(dbFile);
  ref.onDispose(db.close);
  return db;
});

/// Future production commands and reads use this licensed session rather than
/// handing a raw database to presentation code.
final licensedDatabaseSessionProvider = FutureProvider<LicensedDatabaseSession>(
  (ref) async {
    final database = await ref.watch(productionDatabaseProvider.future);
    return LicensedDatabaseSession(
      database: database,
      gate: ref.read(activationServiceProvider),
    );
  },
);

final backupServiceProvider = FutureProvider<EncryptedBackupService>((
  ref,
) async {
  final supportDir = await getApplicationSupportDirectory();
  final database = await ref.watch(productionDatabaseProvider.future);
  return EncryptedBackupService(
    database: database,
    storage: ref.read(secureStorageProvider),
    privateDirectory: Directory(p.join(supportDir.path, 'backups')),
    diagnostics: ref.read(diagnosticLogServiceProvider),
  );
});

/// Single managed [ProofDatabase] lifetime for the Phase 1 database proof.
///
/// Uses an isolated disposable file (`tagerly_proof_v2.db`) with `sqlite3mc`
/// encryption in production/device runs, or an override in widget tests.
final proofDatabaseProvider = FutureProvider<ProofDatabase>((ref) async {
  final supportDir = await getApplicationSupportDirectory();
  final dbFile = File(p.join(supportDir.path, 'tagerly_proof_v2.db'));

  // Phase 1 disposable proof key (no customer financial data is stored).
  final db = ProofDatabase.encryptedFile(
    file: dbFile,
    passphrase: 'tagerly-phase1-disposable-proof-key',
    runInBackground: true,
  );

  ref.onDispose(db.close);
  return db;
});

/// Exposes live SQLite/Drift readiness diagnostics to the UI.
final databaseHealthProvider = FutureProvider<DatabaseHealthSnapshot>((
  ref,
) async {
  final db = await ref.watch(proofDatabaseProvider.future);
  return db.inspectHealth();
});

List<int> _decodePublicKey(String value) {
  final remainder = value.length % 4;
  return base64Url.decode(
    remainder == 0 ? value : '$value${'=' * (4 - remainder)}',
  );
}
