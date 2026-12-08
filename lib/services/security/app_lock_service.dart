import 'dart:convert';
import 'dart:math';

import 'package:cryptography/cryptography.dart' as secure_crypto;

import '../../core/errors/app_error.dart';
import 'security_contracts.dart';

const _lockRecordKey = 'app.lock.record.v1';
const _pinKdfName = 'PBKDF2-HMAC-SHA256';
const _pinKdfIterations = 120000;

final class AppLockStatus {
  const AppLockStatus({
    required this.enabled,
    required this.timeoutMinutes,
    this.lockedUntilEpoch,
  });

  final bool enabled;
  final int timeoutMinutes;
  final int? lockedUntilEpoch;
}

final class AppLockService {
  AppLockService({required this.storage, Random? random})
    : _random = random ?? Random.secure();

  final SecureStorage storage;
  final Random _random;

  Future<AppLockStatus> status() async {
    final record = await _readRecord();
    if (record == null) {
      return const AppLockStatus(enabled: false, timeoutMinutes: 5);
    }
    return AppLockStatus(
      enabled: record['enabled'] == true,
      timeoutMinutes: (record['timeout_minutes'] as int?) ?? 5,
      lockedUntilEpoch: record['locked_until_epoch'] as int?,
    );
  }

  Future<void> configure(String pin, {int timeoutMinutes = 5}) async {
    _validatePin(pin);
    if (![1, 5, 15].contains(timeoutMinutes)) {
      throw const ValidationFailure('lock_timeout_invalid');
    }
    final salt = List<int>.generate(16, (_) => _random.nextInt(256));
    final record = <String, Object>{
      'version': 2,
      'enabled': true,
      'salt': base64UrlEncode(salt),
      'kdf': _pinKdfName,
      'iterations': _pinKdfIterations,
      'digest': await _digest(pin, salt),
      'timeout_minutes': timeoutMinutes,
      'failed_attempts': 0,
      'locked_until_epoch': 0,
    };
    await storage.write(_lockRecordKey, jsonEncode(record));
  }

  Future<bool> verify(String pin, {DateTime? now}) async {
    _validatePin(pin);
    final record = await _readRecord();
    if (record == null || record['enabled'] != true) return true;
    final clock = now ?? DateTime.now();
    final lockedUntil = (record['locked_until_epoch'] as int?) ?? 0;
    if (lockedUntil > clock.millisecondsSinceEpoch) {
      throw const ValidationFailure('lock_throttled');
    }
    final salt = base64Url.decode(record['salt'] as String);
    final expected = base64Url.decode(record['digest'] as String);
    final actual = await _digestBytes(pin, salt);
    if (constantTimeEquals(actual, expected)) {
      await _writeUpdated(record, failedAttempts: 0, lockedUntilEpoch: 0);
      return true;
    }
    final failures = ((record['failed_attempts'] as int?) ?? 0) + 1;
    final throttle = failures >= 5
        ? clock.add(const Duration(seconds: 30)).millisecondsSinceEpoch
        : 0;
    await _writeUpdated(
      record,
      failedAttempts: failures,
      lockedUntilEpoch: throttle,
    );
    return false;
  }

  Future<void> disable(String pin) async {
    if (!await verify(pin)) {
      throw const ValidationFailure('lock_pin_invalid');
    }
    await storage.delete(_lockRecordKey);
  }

  Future<void> setTimeout(int timeoutMinutes) async {
    if (![1, 5, 15].contains(timeoutMinutes)) {
      throw const ValidationFailure('lock_timeout_invalid');
    }
    final record = await _readRecord();
    if (record == null || record['enabled'] != true) {
      throw const ValidationFailure('lock_not_enabled');
    }
    record['timeout_minutes'] = timeoutMinutes;
    await storage.write(_lockRecordKey, jsonEncode(record));
  }

  Future<Map<String, dynamic>?> _readRecord() async {
    final raw = await storage.read(_lockRecordKey);
    if (raw == null) return null;
    final value = jsonDecode(raw);
    if (value is! Map<String, dynamic> ||
        value['salt'] is! String ||
        value['digest'] is! String ||
        value['version'] != 2 ||
        value['kdf'] != _pinKdfName ||
        value['iterations'] != _pinKdfIterations) {
      throw const ValidationFailure('lock_record_invalid');
    }
    return value;
  }

  Future<void> _writeUpdated(
    Map<String, dynamic> record, {
    required int failedAttempts,
    required int lockedUntilEpoch,
  }) async {
    record['failed_attempts'] = failedAttempts;
    record['locked_until_epoch'] = lockedUntilEpoch;
    await storage.write(_lockRecordKey, jsonEncode(record));
  }

  Future<String> _digest(String pin, List<int> salt) async =>
      base64UrlEncode(await _digestBytes(pin, salt));

  Future<List<int>> _digestBytes(String pin, List<int> salt) async {
    final algorithm = secure_crypto.Pbkdf2(
      macAlgorithm: secure_crypto.Hmac.sha256(),
      iterations: _pinKdfIterations,
      bits: 256,
    );
    final key = await algorithm.deriveKeyFromPassword(
      password: pin,
      nonce: salt,
    );
    return key.extractBytes();
  }

  void _validatePin(String pin) {
    if (!RegExp(r'^\d{4,8}$').hasMatch(pin)) {
      throw const ValidationFailure('lock_pin_invalid');
    }
  }
}

bool constantTimeEquals(List<int> left, List<int> right) {
  if (left.length != right.length) return false;
  var result = 0;
  for (var i = 0; i < left.length; i++) {
    result |= left[i] ^ right[i];
  }
  return result == 0;
}
