import 'dart:io';

enum BackupKind { automatic, manual }

final class BackupStatus {
  const BackupStatus({
    required this.available,
    this.file,
    this.createdAtEpoch,
    this.schemaVersion,
    this.failureCode,
  });

  final bool available;
  final File? file;
  final int? createdAtEpoch;
  final int? schemaVersion;
  final String? failureCode;
}

final class BackupResult {
  const BackupResult({
    required this.file,
    required this.kind,
    required this.createdAtEpoch,
    required this.schemaVersion,
    required this.bytes,
  });

  final File file;
  final BackupKind kind;
  final int createdAtEpoch;
  final int schemaVersion;
  final int bytes;
}

final class RestorePreview {
  const RestorePreview({
    required this.valid,
    this.createdAtEpoch,
    this.schemaVersion,
    this.bytes,
    this.failureCode,
  });

  final bool valid;
  final int? createdAtEpoch;
  final int? schemaVersion;
  final int? bytes;
  final String? failureCode;
}

final class RestoreResult {
  const RestoreResult({required this.replaced, this.failureCode});

  final bool replaced;
  final String? failureCode;
}

final class RecoverySecretStatus {
  const RecoverySecretStatus({required this.configured});

  final bool configured;
}

final class BackupHistoryEntry {
  const BackupHistoryEntry({
    required this.file,
    required this.kind,
    required this.bytes,
    required this.createdAtEpoch,
    required this.schemaVersion,
    required this.valid,
    this.failureCode,
  });

  final File file;
  final BackupKind kind;
  final int bytes;
  final int? createdAtEpoch;
  final int? schemaVersion;
  final bool valid;
  final String? failureCode;
}
