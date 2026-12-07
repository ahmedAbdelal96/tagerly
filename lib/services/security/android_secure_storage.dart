import 'package:flutter/services.dart';

import '../../core/errors/app_error.dart';
import 'security_contracts.dart';

/// Android Keystore-backed storage implemented by the app platform boundary.
///
/// Values never leave the process in logs or through a public file. The
/// platform implementation keeps the Keystore wrapping key non-exportable.
final class AndroidSecureStorage implements SecureStorage {
  AndroidSecureStorage({MethodChannel? channel})
    : _channel =
          channel ?? const MethodChannel('com.devspherex.tagerly/security');

  final MethodChannel _channel;

  @override
  Future<String?> read(String key) async {
    final value = await _channel.invokeMethod<String>(
      'secureRead',
      <String, Object>{'key': key},
    );
    return value;
  }

  @override
  Future<void> write(String key, String value) async {
    await _channel.invokeMethod<void>('secureWrite', <String, Object>{
      'key': key,
      'value': value,
    });
  }

  @override
  Future<void> delete(String key) async {
    await _channel.invokeMethod<void>('secureDelete', <String, Object>{
      'key': key,
    });
  }

  @override
  Future<String> installationId() async {
    final value = await _channel.invokeMethod<String>('installationId');
    if (value == null || value.isEmpty) {
      throw const DatabaseFailure('installation_identity_unavailable');
    }
    return value;
  }

  @override
  Future<String> databaseKey({required bool existingDatabase}) async {
    final value = await _channel.invokeMethod<String>(
      'databaseKey',
      <String, Object>{'existingDatabase': existingDatabase},
    );
    if (value == null || value.isEmpty) {
      throw const DatabaseFailure('database_key_unavailable');
    }
    return value;
  }
}
