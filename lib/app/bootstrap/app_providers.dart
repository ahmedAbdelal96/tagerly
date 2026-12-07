import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../data/database/database_health.dart';
import '../../data/database/proof_database.dart';

/// Whether development-only inspection routes are enabled.
final devRoutesEnabledProvider = Provider<bool>((ref) => kDebugMode);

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
