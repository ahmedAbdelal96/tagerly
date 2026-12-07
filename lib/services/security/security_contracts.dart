import 'dart:typed_data';

/// Stable activation state exposed to the future presentation layer.
enum ActivationState { notActivated, active, invalid, storageUnavailable }

/// The small, device-bound request a developer uses to issue a license.
final class ActivationRequest {
  const ActivationRequest({
    required this.productId,
    required this.installationId,
    required this.requestVersion,
  });

  final String productId;
  final String installationId;
  final int requestVersion;
}

/// Signed permanent offline license claims.
final class LicenseClaims {
  const LicenseClaims({
    required this.productId,
    required this.installationId,
    required this.licenseId,
    required this.keyId,
    required this.issuedAtEpoch,
    required this.features,
    required this.version,
  });

  final String productId;
  final String installationId;
  final String licenseId;
  final String keyId;
  final int issuedAtEpoch;
  final List<String> features;
  final int version;
}

final class ActivationStatus {
  const ActivationStatus({required this.state, this.claims, this.reason});

  final ActivationState state;
  final LicenseClaims? claims;
  final String? reason;

  bool get isActive => state == ActivationState.active;
}

/// Narrow secure-storage boundary. Implementations must never log values.
abstract interface class SecureStorage {
  Future<String?> read(String key);

  Future<void> write(String key, String value);

  Future<void> delete(String key);

  Future<String> installationId();

  Future<String> databaseKey({required bool existingDatabase});
}

/// In-memory storage for deterministic unit and host integration tests.
final class MemorySecureStorage implements SecureStorage {
  MemorySecureStorage({String? installationId})
    : _installationId = installationId ?? 'test-installation';

  final Map<String, String> _values = <String, String>{};
  final String _installationId;

  @override
  Future<String?> read(String key) async => _values[key];

  @override
  Future<void> write(String key, String value) async => _values[key] = value;

  @override
  Future<void> delete(String key) async => _values.remove(key);

  @override
  Future<String> installationId() async => _installationId;

  @override
  Future<String> databaseKey({required bool existingDatabase}) async {
    const keyName = 'test.database.key';
    final existing = _values[keyName];
    if (existing != null) return existing;
    if (existingDatabase) {
      throw StateError('database_key_unavailable');
    }
    final generated = Uint8List.fromList(
      List<int>.generate(32, (index) => index + 1),
    );
    final value = String.fromCharCodes(generated);
    _values[keyName] = value;
    return value;
  }
}

/// A single gate used by production composition before protected commands or
/// reads are handed a live database.
abstract interface class ProtectedOperationGate {
  Future<void> requireActive();
}
