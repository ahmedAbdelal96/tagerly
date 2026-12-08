import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart' as sqlite;

import '../../core/errors/app_error.dart';
import '../../data/database/app_database.dart';
import '../../data/database/database_lifecycle_lock.dart';
import '../diagnostics/diagnostic_log_service.dart';
import '../security/security_contracts.dart';
import 'backup_contracts.dart';
import 'backup_crypto.dart';

/// Shared WAL-aware backup, manual export and restore implementation.
///
/// The service deliberately knows nothing about screens, share-sheet widgets,
/// or financial posting. All persisted candidates are encrypted before they
/// leave the private staging directory.
final class EncryptedBackupService {
  EncryptedBackupService({
    required this.database,
    required this.storage,
    required this.privateDirectory,
    DateTime Function()? now,
    Random? random,
    this.diagnostics,
  }) : _now = now ?? DateTime.now,
       _random = random ?? Random.secure();

  static const automaticFileName = 'latest_auto.tagerlybackup';
  static const _automaticSecretKey = 'backup.automatic.secret.v1';
  static const _recoverySecretKey = 'backup.recovery.secret.v1';
  static const _productId = 'tagerly';
  static const _currentSchemaVersion = AppDatabase.currentSchemaVersion;

  final AppDatabase database;
  final SecureStorage storage;
  final Directory privateDirectory;
  final DateTime Function() _now;
  final Random _random;
  final DiagnosticLogService? diagnostics;
  Future<void> _serial = Future<void>.value();
  bool _maintenanceLockHeld = false;

  File get automaticFile =>
      File(p.join(privateDirectory.path, automaticFileName));

  /// Creates a temporary encrypted recovery checkpoint for a schema
  /// migration. It is not a user-visible backup and is deleted only after the
  /// migrated database has been validated.
  Future<File> createMigrationRecoverySnapshot({
    required File destination,
  }) async => _withLock(() async {
    final source = database.backingFile;
    final sourceKey = database.encryptionKey;
    if (!database.isEncrypted || source == null || sourceKey == null) {
      throw const DatabaseFailure('encrypted_file_database_required');
    }
    if (!await source.exists()) {
      throw const DatabaseFailure('database_file_missing');
    }
    if (await destination.exists()) {
      final existing = await _readSnapshotHealth(destination, sourceKey);
      if (existing.schemaVersion < AppDatabase.currentSchemaVersion) {
        return destination;
      }
      throw const DatabaseFailure('migration_recovery_invalid');
    }
    await _ensureDirectory(destination.parent);
    await _copyEncryptedDatabase(
      source: source,
      sourceKey: sourceKey,
      destination: destination,
      destinationKey: sourceKey,
    );
    final health = await _readSnapshotHealth(destination, sourceKey);
    if (health.schemaVersion >= AppDatabase.currentSchemaVersion) {
      throw const DatabaseFailure('migration_recovery_invalid');
    }
    return destination;
  });

  /// Runs migration, backup and restore maintenance under one file lock that
  /// is also visible to separate isolates or Android processes.
  Future<T> withMaintenanceLock<T>(Future<T> Function() action) async {
    if (_maintenanceLockHeld) return action();
    final source = database.backingFile;
    if (source == null) return action();
    return withDatabaseLifecycleLock(
      databaseFile: source,
      action: () async {
        _maintenanceLockHeld = true;
        try {
          return await action();
        } finally {
          _maintenanceLockHeld = false;
        }
      },
    );
  }

  Future<RecoverySecretStatus> recoverySecretStatus() async =>
      RecoverySecretStatus(
        configured: await storage.read(_recoverySecretKey) != null,
      );

  /// Configured once. It is intentionally not generated silently because the
  /// trader must be able to keep the secret separately for another device.
  Future<void> configureRecoverySecret(String secret) async {
    if (secret.trim().length < 12) {
      throw const ValidationFailure('recovery_secret_too_short');
    }
    await _withLock(() async {
      if (await storage.read(_recoverySecretKey) != null) {
        throw const ValidationFailure('recovery_secret_already_configured');
      }
      await storage.write(_recoverySecretKey, secret);
    });
  }

  Future<BackupResult> createAutomatic() {
    Future<BackupResult> action() async {
      final secret = await _automaticSecret();
      await _ensureDirectory(privateDirectory);
      if (await automaticFile.exists()) {
        final existing = await _readAndVerify(automaticFile, secret);
        if (existing.localDate == _localDate(_now())) {
          return BackupResult(
            file: automaticFile,
            kind: BackupKind.automatic,
            createdAtEpoch: existing.createdAtEpoch,
            schemaVersion: existing.schemaVersion,
            bytes: existing.bytes,
          );
        }
      }
      final result = await _create(
        kind: BackupKind.automatic,
        secret: secret,
        output: automaticFile,
      );
      final validated = await _readAndVerify(result.file, secret);
      if (!validated.valid) {
        throw const DatabaseFailure('backup_validation_failed');
      }
      return result;
    }

    return _runDiagnostic(
      eventCode: 'backup.automatic',
      action: action,
      metadata: const <String, Object?>{'kind': 'automatic'},
    );
  }

  Future<BackupResult> createManual() {
    Future<BackupResult> action() async {
      final secret = await storage.read(_recoverySecretKey);
      if (secret == null) {
        throw const ValidationFailure('recovery_secret_required');
      }
      final directory = Directory(
        p.join(privateDirectory.path, 'manual_exports'),
      );
      await _ensureDirectory(directory);
      await _cleanManualExports(directory);
      final timestamp = _fileTimestamp(_now());
      final output = File(
        p.join(directory.path, 'tagerly_backup_$timestamp.tagerlybackup'),
      );
      final result = await _create(
        kind: BackupKind.manual,
        secret: secret,
        output: output,
      );
      final validated = await _readAndVerify(result.file, secret);
      if (!validated.valid) {
        throw const DatabaseFailure('backup_validation_failed');
      }
      return result;
    }

    return _runDiagnostic(
      eventCode: 'backup.manual',
      action: action,
      metadata: const <String, Object?>{'kind': 'manual'},
    );
  }

  Future<BackupStatus> automaticStatus() async {
    try {
      final secret = await storage.read(_automaticSecretKey);
      if (secret == null || !await automaticFile.exists()) {
        return const BackupStatus(available: false);
      }
      final parsed = await _readAndVerify(automaticFile, secret);
      if (!parsed.valid) {
        return const BackupStatus(
          available: false,
          failureCode: 'backup_invalid',
        );
      }
      return BackupStatus(
        available: true,
        file: automaticFile,
        createdAtEpoch: parsed.createdAtEpoch,
        schemaVersion: parsed.schemaVersion,
      );
    } on Object catch (error) {
      return BackupStatus(available: false, failureCode: _failureCode(error));
    }
  }

  Future<List<BackupHistoryEntry>> history() async {
    final files = <File>[];
    if (await automaticFile.exists()) files.add(automaticFile);
    final manualDirectory = Directory(
      p.join(privateDirectory.path, 'manual_exports'),
    );
    if (await manualDirectory.exists()) {
      await for (final entity in manualDirectory.list()) {
        if (entity is File && entity.path.endsWith('.tagerlybackup')) {
          files.add(entity);
        }
      }
    }
    final automaticSecret = await storage.read(_automaticSecretKey);
    final recoverySecret = await storage.read(_recoverySecretKey);
    final entries = <BackupHistoryEntry>[];
    for (final file in files) {
      final secret = file.path == automaticFile.path
          ? automaticSecret
          : recoverySecret;
      if (secret == null) {
        entries.add(
          BackupHistoryEntry(
            file: file,
            kind: file.path == automaticFile.path
                ? BackupKind.automatic
                : BackupKind.manual,
            bytes: await file.length(),
            createdAtEpoch: null,
            schemaVersion: null,
            valid: false,
            failureCode: 'backup_secret_unavailable',
          ),
        );
        continue;
      }
      try {
        final parsed = await _readAndVerify(file, secret);
        entries.add(
          BackupHistoryEntry(
            file: file,
            kind: file.path == automaticFile.path
                ? BackupKind.automatic
                : BackupKind.manual,
            bytes: parsed.bytes,
            createdAtEpoch: parsed.createdAtEpoch,
            schemaVersion: parsed.schemaVersion,
            valid: true,
          ),
        );
      } on Object catch (error) {
        entries.add(
          BackupHistoryEntry(
            file: file,
            kind: file.path == automaticFile.path
                ? BackupKind.automatic
                : BackupKind.manual,
            bytes: await file.length(),
            createdAtEpoch: null,
            schemaVersion: null,
            valid: false,
            failureCode: _failureCode(error),
          ),
        );
      }
    }
    entries.sort(
      (left, right) =>
          (right.createdAtEpoch ?? 0).compareTo(left.createdAtEpoch ?? 0),
    );
    return entries;
  }

  Future<RestorePreview> previewAutomatic() async {
    final secret = await storage.read(_automaticSecretKey);
    if (secret == null) {
      return const RestorePreview(
        valid: false,
        failureCode: 'automatic_backup_key_unavailable',
      );
    }
    return preview(backup: automaticFile, recoverySecret: secret);
  }

  Future<RestoreResult> restoreAutomatic({
    required File destination,
    required String destinationKey,
    required bool confirmed,
    Future<void> Function()? closeCurrent,
    Future<void> Function()? reopen,
  }) async {
    final secret = await storage.read(_automaticSecretKey);
    if (secret == null) {
      return const RestoreResult(
        replaced: false,
        failureCode: 'automatic_backup_key_unavailable',
      );
    }
    return restore(
      backup: automaticFile,
      recoverySecret: secret,
      destination: destination,
      destinationKey: destinationKey,
      confirmed: confirmed,
      closeCurrent: closeCurrent,
      reopen: reopen,
    );
  }

  Future<RestorePreview> preview({
    required File backup,
    required String recoverySecret,
  }) async {
    try {
      final parsed = await _readAndVerify(backup, recoverySecret);
      return RestorePreview(
        valid: parsed.valid,
        createdAtEpoch: parsed.createdAtEpoch,
        schemaVersion: parsed.schemaVersion,
        bytes: parsed.bytes,
        failureCode: null,
      );
    } on Object catch (error) {
      return RestorePreview(valid: false, failureCode: _failureCode(error));
    }
  }

  /// Replaces a closed destination database only after authentication and
  /// isolated schema validation. The current file remains recoverable until
  /// the optional reopen callback succeeds.
  Future<RestoreResult> restore({
    required File backup,
    required String recoverySecret,
    required File destination,
    required String destinationKey,
    required bool confirmed,
    Future<void> Function()? closeCurrent,
    Future<void> Function()? reopen,
  }) async => _runDiagnostic(
    eventCode: 'backup.restore',
    action: () => _withLock(() async {
      if (!confirmed) {
        return const RestoreResult(
          replaced: false,
          failureCode: 'confirmation_required',
        );
      }
      final parsed = await _readAndVerify(backup, recoverySecret);
      if (!parsed.valid) {
        return const RestoreResult(
          replaced: false,
          failureCode: 'backup_invalid',
        );
      }
      final staging = File('${destination.path}.restore-source.tmp');
      final candidate = File('${destination.path}.restore-candidate.tmp');
      final previous = File('${destination.path}.restore-previous.tmp');
      final destinationWal = File('${destination.path}-wal');
      final destinationShm = File('${destination.path}-shm');
      final previousWal = File('${previous.path}-wal');
      final previousShm = File('${previous.path}-shm');
      try {
        await _copyPayload(backup, parsed, staging);
        await _copyEncryptedDatabase(
          source: staging,
          sourceKey: parsed.sqliteKey,
          destination: candidate,
          destinationKey: destinationKey,
        );
        await closeCurrent?.call();
        try {
          await _validateEncryptedDatabase(candidate, destinationKey);
        } catch (error) {
          await reopen?.call();
          return RestoreResult(
            replaced: false,
            failureCode: _failureCode(error),
          );
        }

        if (await previous.exists()) await previous.delete();
        await _deleteIfExists(previousWal);
        await _deleteIfExists(previousShm);
        try {
          if (await destination.exists()) {
            await _moveIfExists(destinationWal, previousWal);
            await _moveIfExists(destinationShm, previousShm);
            await destination.rename(previous.path);
          }
          await candidate.rename(destination.path);
        } catch (error) {
          await _restorePrevious(
            destination: destination,
            previous: previous,
            destinationWal: destinationWal,
            destinationShm: destinationShm,
            previousWal: previousWal,
            previousShm: previousShm,
          );
          rethrow;
        }
        try {
          await reopen?.call();
        } catch (error) {
          if (await destination.exists()) await destination.delete();
          await _restorePrevious(
            destination: destination,
            previous: previous,
            destinationWal: destinationWal,
            destinationShm: destinationShm,
            previousWal: previousWal,
            previousShm: previousShm,
          );
          await reopen?.call();
          return RestoreResult(
            replaced: false,
            failureCode: _failureCode(error),
          );
        }
        if (await previous.exists()) await previous.delete();
        await _deleteIfExists(previousWal);
        await _deleteIfExists(previousShm);
        return const RestoreResult(replaced: true);
      } finally {
        await _deleteIfExists(staging);
        await _deleteIfExists(candidate);
      }
    }),
    metadata: const <String, Object?>{'kind': 'restore'},
  );

  Future<T> _runDiagnostic<T>({
    required String eventCode,
    required Future<T> Function() action,
    Map<String, Object?> metadata = const {},
  }) {
    final logger = diagnostics;
    if (logger == null) return action();
    return logger.runOperation(
      module: 'backup',
      eventCode: eventCode,
      action: action,
      metadata: metadata,
    );
  }

  void _logStage(
    String eventCode,
    Stopwatch stopwatch, {
    Map<String, Object?> metadata = const {},
  }) {
    diagnostics?.info(
      module: 'backup',
      eventCode: eventCode,
      message: 'Backup stage completed',
      metadata: <String, Object?>{
        ...metadata,
        'duration_ms': stopwatch.elapsedMilliseconds,
      },
    );
  }

  Future<BackupResult> _create({
    required BackupKind kind,
    required String secret,
    required File output,
  }) async {
    final source = database.backingFile;
    final sourceKey = database.encryptionKey;
    if (!database.isEncrypted || source == null || sourceKey == null) {
      throw const DatabaseFailure('encrypted_file_database_required');
    }
    if (!await source.exists()) {
      throw const DatabaseFailure('database_file_missing');
    }
    final salt = List<int>.generate(16, (_) => _random.nextInt(256));
    final keyDerivation = Stopwatch()..start();
    final keys = await deriveBackupKeys(recoverySecret: secret, salt: salt);
    keyDerivation.stop();
    _logStage(
      'backup.key_derivation.completed',
      keyDerivation,
      metadata: <String, Object?>{'kind': kind.name},
    );
    final sqliteKey = encodeBytes(keys.sqliteKey);
    final stagingDirectory = Directory(
      p.join(privateDirectory.path, 'staging'),
    );
    await _ensureDirectory(stagingDirectory);
    final id =
        '${DateTime.now().microsecondsSinceEpoch}_${_random.nextInt(1 << 30)}';
    final snapshot = File(p.join(stagingDirectory.path, 'snapshot_$id.db'));
    final temporaryOutput = File('${output.path}.$id.tmp');
    try {
      final snapshotTimer = Stopwatch()..start();
      await _copyEncryptedDatabase(
        source: source,
        sourceKey: sourceKey,
        destination: snapshot,
        destinationKey: sqliteKey,
      );
      snapshotTimer.stop();
      _logStage(
        'backup.snapshot.completed',
        snapshotTimer,
        metadata: <String, Object?>{'kind': kind.name, 'stage': 'snapshot'},
      );
      final snapshotValidation = Stopwatch()..start();
      final health = await _readSnapshotHealth(snapshot, sqliteKey);
      snapshotValidation.stop();
      _logStage(
        'backup.snapshot_validation.completed',
        snapshotValidation,
        metadata: <String, Object?>{'kind': kind.name},
      );
      final createdAt = _now().millisecondsSinceEpoch;
      final manifest = <String, Object>{
        'app_build': '0.1.0+1',
        'backup_created_at_epoch': createdAt,
        'backup_kind': kind.name,
        'backup_local_date': _localDate(_now()),
        'kdf': 'PBKDF2-HMAC-SHA256',
        'kdf_iterations': backupKdfIterations,
        'payload_bytes': await snapshot.length(),
        'product_id': _productId,
        'schema_version': health.schemaVersion,
        'salt': encodeBytes(salt),
        'sqlite_cipher': health.cipher,
      };
      final encryption = Stopwatch()..start();
      await _writeContainer(
        snapshot: snapshot,
        output: temporaryOutput,
        manifest: manifest,
        macKey: keys.macKey,
      );
      encryption.stop();
      _logStage(
        'backup.container_write.completed',
        encryption,
        metadata: <String, Object?>{'kind': kind.name},
      );
      final validation = Stopwatch()..start();
      await _validateContainerFile(temporaryOutput, secret);
      validation.stop();
      _logStage(
        'backup.container_validation.completed',
        validation,
        metadata: <String, Object?>{'kind': kind.name},
      );
      await _publish(temporaryOutput, output, kind == BackupKind.automatic);
      return BackupResult(
        file: output,
        kind: kind,
        createdAtEpoch: createdAt,
        schemaVersion: health.schemaVersion,
        bytes: await output.length(),
      );
    } finally {
      await _deleteIfExists(snapshot);
      await _deleteIfExists(temporaryOutput);
    }
  }

  Future<String> _automaticSecret() async {
    final existing = await storage.read(_automaticSecretKey);
    if (existing != null) return existing;
    if (await automaticFile.exists()) {
      throw const DatabaseFailure('automatic_backup_key_unavailable');
    }
    final bytes = List<int>.generate(32, (_) => _random.nextInt(256));
    final generated = encodeBytes(bytes);
    await storage.write(_automaticSecretKey, generated);
    return generated;
  }

  Future<void> _writeContainer({
    required File snapshot,
    required File output,
    required Map<String, Object> manifest,
    required List<int> macKey,
  }) async {
    final header = utf8.encode(jsonEncode(manifest));
    if (header.length > 64 * 1024) {
      throw const DatabaseFailure('backup_manifest_too_large');
    }
    final fixedHeader = <int>[
      ...backupMagic,
      backupFormatVersion,
      ...uint32Bytes(header.length),
    ];
    final collector = _DigestCollectorForService();
    final hmac = Hmac(sha256, macKey).startChunkedConversion(collector);
    final outputFile = await output.open(mode: FileMode.write);
    try {
      await outputFile.writeFrom(fixedHeader);
      await outputFile.writeFrom(header);
      hmac.add(fixedHeader);
      hmac.add(header);
      final input = snapshot.openRead();
      await for (final chunk in input) {
        await outputFile.writeFrom(chunk);
        hmac.add(chunk);
      }
      hmac.close();
      await outputFile.writeFrom(collector.digest);
      await outputFile.flush();
    } finally {
      await outputFile.close();
    }
  }

  Future<_ParsedBackup> _readAndVerify(File file, String secret) async {
    if (!await file.exists()) {
      throw const FormatException('backup_file_missing');
    }
    final length = await file.length();
    if (length < 9 + backupTagLength) {
      throw const FormatException('backup_truncated');
    }
    final input = await file.open();
    try {
      final fixedHeader = await input.read(9);
      if (fixedHeader.length != 9 ||
          !_sameBytes(fixedHeader.sublist(0, 4), backupMagic)) {
        throw const FormatException('backup_magic_invalid');
      }
      if (fixedHeader[4] != backupFormatVersion) {
        throw const FormatException('backup_version_unsupported');
      }
      final headerLength = readUint32(fixedHeader, 5);
      if (headerLength <= 0 || headerLength > 64 * 1024) {
        throw const FormatException('backup_header_invalid');
      }
      final headerBytes = await input.read(headerLength);
      if (headerBytes.length != headerLength) {
        throw const FormatException('backup_truncated');
      }
      final manifest = jsonDecode(utf8.decode(headerBytes));
      if (manifest is! Map<String, dynamic>) {
        throw const FormatException('backup_manifest_invalid');
      }
      final payloadLength = manifest['payload_bytes'];
      final schemaVersion = manifest['schema_version'];
      final createdAt = manifest['backup_created_at_epoch'];
      final localDate = manifest['backup_local_date'];
      final saltText = manifest['salt'];
      if (manifest['product_id'] != _productId ||
          manifest['kdf'] != 'PBKDF2-HMAC-SHA256' ||
          manifest['kdf_iterations'] != backupKdfIterations ||
          payloadLength is! int ||
          payloadLength < 1 ||
          schemaVersion is! int ||
          schemaVersion > _currentSchemaVersion ||
          createdAt is! int ||
          localDate is! String ||
          saltText is! String) {
        throw const FormatException('backup_manifest_invalid');
      }
      final salt = decodeBytes(saltText);
      if (salt.length != 16) throw const FormatException('backup_salt_invalid');
      final keys = await deriveBackupKeys(recoverySecret: secret, salt: salt);
      final payloadOffset = 9 + headerLength;
      final expectedLength = payloadOffset + payloadLength + backupTagLength;
      if (expectedLength != length) {
        throw const FormatException('backup_length_invalid');
      }
      await input.setPosition(payloadOffset + payloadLength);
      final expectedTag = await input.read(backupTagLength);
      if (expectedTag.length != backupTagLength) {
        throw const FormatException('backup_truncated');
      }
      final calculated = await computeFileTag(
        file: file,
        headerBytes: <int>[...fixedHeader, ...headerBytes],
        payloadOffset: payloadOffset,
        payloadLength: payloadLength,
        macKey: keys.macKey,
      );
      if (!constantTimeEquals(calculated, expectedTag)) {
        throw const FormatException('backup_authentication_failed');
      }
      return _ParsedBackup(
        valid: true,
        createdAtEpoch: createdAt,
        localDate: localDate,
        schemaVersion: schemaVersion,
        bytes: length,
        payloadOffset: payloadOffset,
        payloadLength: payloadLength,
        sqliteKey: encodeBytes(keys.sqliteKey),
      );
    } finally {
      await input.close();
    }
  }

  Future<void> _validateContainerFile(File file, String secret) async {
    final parsed = await _readAndVerify(file, secret);
    if (!parsed.valid) throw const FormatException('backup_validation_failed');
  }

  Future<void> _copyPayload(
    File source,
    _ParsedBackup parsed,
    File target,
  ) async {
    final input = await source.open();
    final output = await target.open(mode: FileMode.write);
    try {
      await input.setPosition(parsed.payloadOffset);
      var remaining = parsed.payloadLength;
      while (remaining > 0) {
        final chunk = await input.read(
          remaining > 64 * 1024 ? 64 * 1024 : remaining,
        );
        if (chunk.isEmpty) throw const FormatException('backup_truncated');
        await output.writeFrom(chunk);
        remaining -= chunk.length;
      }
      await output.flush();
    } finally {
      await input.close();
      await output.close();
    }
  }

  Future<void> _copyEncryptedDatabase({
    required File source,
    required String sourceKey,
    required File destination,
    required String destinationKey,
  }) async {
    await _deleteIfExists(destination);
    final sourceDb = sqlite.sqlite3.open(
      source.path,
      mode: sqlite.OpenMode.readOnly,
    );
    sqlite.Database? destinationDb;
    try {
      _configureEncryptedRawDatabase(sourceDb, sourceKey);
      destinationDb = sqlite.sqlite3.open(destination.path);
      _configureEncryptedRawDatabase(destinationDb, destinationKey);
      destinationDb.execute('PRAGMA journal_mode = DELETE;');
      await sourceDb.backup(destinationDb, nPage: 16).drain<void>();
      final integrity = destinationDb.select('PRAGMA integrity_check;');
      if (integrity.isEmpty || integrity.first.values.first != 'ok') {
        throw const DatabaseFailure('backup_snapshot_integrity_failed');
      }
    } finally {
      destinationDb?.close();
      sourceDb.close();
    }
  }

  Future<_SnapshotHealth> _readSnapshotHealth(File file, String key) async {
    final db = sqlite.sqlite3.open(file.path, mode: sqlite.OpenMode.readOnly);
    try {
      _configureEncryptedRawDatabase(db, key);
      final schema = db.select('PRAGMA user_version;').first.values.first;
      final cipher =
          db.select('PRAGMA cipher;').first.values.first?.toString() ??
          'unknown';
      return _SnapshotHealth(schemaVersion: schema as int, cipher: cipher);
    } finally {
      db.close();
    }
  }

  Future<void> _validateEncryptedDatabase(File file, String key) async {
    final health = await _readSnapshotHealth(file, key);
    if (health.schemaVersion > _currentSchemaVersion) {
      throw const DatabaseFailure('backup_schema_newer_than_app');
    }
    final appDb = AppDatabase.encryptedFile(
      file: file,
      passphrase: key,
      runInBackground: false,
    );
    try {
      final inspected = await appDb.inspectHealth();
      if (!inspected.isEncrypted ||
          inspected.schemaVersion > _currentSchemaVersion) {
        throw const DatabaseFailure('restore_validation_failed');
      }
      final foreignKeys = await appDb
          .customSelect('PRAGMA foreign_key_check;')
          .get();
      if (foreignKeys.isNotEmpty) {
        throw const DatabaseFailure('restore_foreign_key_failed');
      }
    } finally {
      await appDb.close();
    }
  }

  Future<void> _publish(File candidate, File output, bool automatic) async {
    await _ensureDirectory(output.parent);
    if (!automatic) {
      await candidate.rename(output.path);
      return;
    }
    final previous = File('${output.path}.previous.tmp');
    if (await previous.exists()) await previous.delete();
    if (await output.exists()) await output.rename(previous.path);
    try {
      await candidate.rename(output.path);
    } catch (_) {
      if (await previous.exists()) await previous.rename(output.path);
      rethrow;
    }
    if (await previous.exists()) await previous.delete();
  }

  Future<void> _cleanManualExports(Directory directory) async {
    final cutoff = _now().subtract(const Duration(days: 3));
    await for (final entity in directory.list()) {
      if (entity is File && entity.path.endsWith('.tagerlybackup')) {
        final modified = await entity.lastModified();
        if (modified.isBefore(cutoff)) await entity.delete();
      }
    }
  }

  Future<T> _withLock<T>(Future<T> Function() action) async {
    final previous = _serial;
    final completer = Completer<void>();
    _serial = completer.future;
    await previous;
    try {
      return await withMaintenanceLock(action);
    } finally {
      completer.complete();
    }
  }

  Future<void> _ensureDirectory(Directory directory) =>
      directory.create(recursive: true);

  Future<void> _deleteIfExists(File file) async {
    if (await file.exists()) await file.delete();
  }

  Future<void> _moveIfExists(File source, File destination) async {
    if (await source.exists()) await source.rename(destination.path);
  }

  Future<void> _restorePrevious({
    required File destination,
    required File previous,
    required File destinationWal,
    required File destinationShm,
    required File previousWal,
    required File previousShm,
  }) async {
    if (await destination.exists()) await destination.delete();
    if (await destinationWal.exists()) await destinationWal.delete();
    if (await destinationShm.exists()) await destinationShm.delete();
    if (await previous.exists()) await previous.rename(destination.path);
    await _moveIfExists(previousWal, destinationWal);
    await _moveIfExists(previousShm, destinationShm);
  }
}

void _configureEncryptedRawDatabase(sqlite.Database db, String key) {
  final escaped = key.replaceAll("'", "''");
  db.execute("PRAGMA key = '$escaped';");
  final cipher = db.select('PRAGMA cipher;');
  if (cipher.isEmpty || cipher.first.values.first == null) {
    throw const DatabaseFailure('encryption_unavailable');
  }
  db.select('SELECT count(*) FROM sqlite_master;');
  db.execute('PRAGMA foreign_keys = ON;');
}

bool _sameBytes(List<int> left, List<int> right) {
  if (left.length != right.length) return false;
  for (var index = 0; index < left.length; index++) {
    if (left[index] != right[index]) return false;
  }
  return true;
}

String _failureCode(Object error) => switch (error) {
  AppFailure failure => failure.code,
  FormatException format when format.message.isNotEmpty => format.message,
  _ => 'backup_failed',
};

String _fileTimestamp(DateTime value) {
  String two(int number) => number.toString().padLeft(2, '0');
  return '${value.year}${two(value.month)}${two(value.day)}_${two(value.hour)}${two(value.minute)}${two(value.second)}';
}

String _localDate(DateTime value) =>
    '${value.year.toString().padLeft(4, '0')}-'
    '${value.month.toString().padLeft(2, '0')}-'
    '${value.day.toString().padLeft(2, '0')}';

final class _ParsedBackup {
  const _ParsedBackup({
    required this.valid,
    required this.createdAtEpoch,
    required this.localDate,
    required this.schemaVersion,
    required this.bytes,
    required this.payloadOffset,
    required this.payloadLength,
    required this.sqliteKey,
  });

  final bool valid;
  final int createdAtEpoch;
  final String localDate;
  final int schemaVersion;
  final int bytes;
  final int payloadOffset;
  final int payloadLength;
  final String sqliteKey;
}

final class _SnapshotHealth {
  const _SnapshotHealth({required this.schemaVersion, required this.cipher});

  final int schemaVersion;
  final String cipher;
}

final class _DigestCollectorForService implements Sink<Digest> {
  List<int> digest = const <int>[];

  @override
  void add(Digest value) => digest = value.bytes;

  @override
  void close() {}
}
