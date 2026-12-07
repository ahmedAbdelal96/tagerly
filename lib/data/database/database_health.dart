import 'package:flutter/foundation.dart';

/// Diagnostic snapshot from the isolated database technology proof.
@immutable
final class DatabaseHealthSnapshot {
  const DatabaseHealthSnapshot({
    required this.isReady,
    required this.schemaVersion,
    required this.sqliteVersion,
    required this.cipherVersion,
    required this.journalMode,
    required this.synchronousMode,
    required this.foreignKeysEnabled,
    required this.isEncrypted,
    this.errorDetail,
  });

  final bool isReady;
  final int schemaVersion;
  final String sqliteVersion;
  final String cipherVersion;
  final String journalMode;
  final int synchronousMode;
  final bool foreignKeysEnabled;
  final bool isEncrypted;
  final String? errorDetail;
}
