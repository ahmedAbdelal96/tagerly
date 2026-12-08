import 'dart:convert';

import 'package:cryptography/cryptography.dart';

import '../../core/errors/app_error.dart';
import '../diagnostics/diagnostic_log_service.dart';
import 'security_contracts.dart';

const _licenseStorageKey = 'activation.license.v1';
const _licensePrefix = 'TGRL1';

/// Verifies developer-signed, permanent, installation-bound licenses.
final class LicenseVerifier {
  LicenseVerifier({
    required this.publicKey,
    this.expectedProductId = 'tagerly',
  });

  final List<int> publicKey;
  final String expectedProductId;
  final Ed25519 _algorithm = Ed25519();

  Future<LicenseClaims> verify({
    required String token,
    required String installationId,
  }) async {
    try {
      if (publicKey.length != 32) {
        throw const ValidationFailure('license_public_key_unconfigured');
      }
      final parts = token.split('.');
      if (parts.length != 3 || parts[0] != _licensePrefix) {
        throw const ValidationFailure('license_malformed');
      }
      final payloadBytes = base64Url.decode(_pad(parts[1]));
      final signatureBytes = base64Url.decode(_pad(parts[2]));
      final payload = jsonDecode(utf8.decode(payloadBytes));
      if (payload is! Map<String, dynamic>) {
        throw const ValidationFailure('license_payload_invalid');
      }
      final canonical = _canonicalPayload(
        productId: payload['product_id'],
        installationId: payload['installation_id'],
        licenseId: payload['license_id'],
        keyId: payload['key_id'],
        issuedAtEpoch: payload['issued_at_epoch'],
        features: payload['features'],
        version: payload['version'],
      );
      if (canonical != utf8.decode(payloadBytes)) {
        throw const ValidationFailure('license_encoding_invalid');
      }
      final signature = Signature(
        signatureBytes,
        publicKey: SimplePublicKey(publicKey, type: KeyPairType.ed25519),
      );
      if (!await _algorithm.verify(
        utf8.encode(canonical),
        signature: signature,
      )) {
        throw const ValidationFailure('license_signature_invalid');
      }
      final claims = _claimsFromPayload(payload);
      if (claims.productId != expectedProductId) {
        throw const ValidationFailure('license_product_invalid');
      }
      if (claims.installationId != installationId) {
        throw const ValidationFailure('license_installation_invalid');
      }
      if (claims.licenseId.isEmpty ||
          claims.keyId.isEmpty ||
          claims.version != 1) {
        throw const ValidationFailure('license_claims_invalid');
      }
      return claims;
    } on AppFailure {
      rethrow;
    } on Object {
      throw const ValidationFailure('license_malformed');
    }
  }
}

/// Activation persistence and the single protected-operation boundary.
final class ActivationService implements ProtectedOperationGate {
  ActivationService({
    required this.storage,
    required this.verifier,
    this.diagnostics,
  });

  final SecureStorage storage;
  final LicenseVerifier verifier;
  final DiagnosticLogService? diagnostics;

  Future<ActivationRequest> request() async {
    diagnostics?.info(
      module: 'activation',
      eventCode: 'activation.request.created',
      message: 'Activation request created',
    );
    return ActivationRequest(
      productId: verifier.expectedProductId,
      installationId: await storage.installationId(),
      requestVersion: 1,
    );
  }

  Future<ActivationStatus> activate(String token) async {
    try {
      final claims = await verifier.verify(
        token: token,
        installationId: await storage.installationId(),
      );
      await storage.write(_licenseStorageKey, token);
      diagnostics?.info(
        module: 'activation',
        eventCode: 'activation.verified',
        message: 'Activation verified and stored',
        metadata: const <String, Object?>{'result': 'active'},
      );
      return ActivationStatus(state: ActivationState.active, claims: claims);
    } on AppFailure catch (error) {
      diagnostics?.warning(
        module: 'activation',
        eventCode: 'activation.rejected',
        message: 'Activation rejected',
        metadata: <String, Object?>{
          'failure_code': error.code,
          'result': 'rejected',
        },
      );
      return ActivationStatus(
        state: ActivationState.invalid,
        reason: error.code,
      );
    } on Object {
      diagnostics?.error(
        module: 'activation',
        eventCode: 'activation.storage_failed',
        message: 'Activation storage failed',
        errorCode: 'activation_storage_unavailable',
      );
      return const ActivationStatus(
        state: ActivationState.storageUnavailable,
        reason: 'activation_storage_unavailable',
      );
    }
  }

  Future<ActivationStatus> status() async {
    try {
      final token = await storage.read(_licenseStorageKey);
      if (token == null) {
        return const ActivationStatus(state: ActivationState.notActivated);
      }
      final claims = await verifier.verify(
        token: token,
        installationId: await storage.installationId(),
      );
      diagnostics?.info(
        module: 'activation',
        eventCode: 'activation.status.checked',
        message: 'Activation status checked',
        metadata: const <String, Object?>{'result': 'active'},
      );
      return ActivationStatus(state: ActivationState.active, claims: claims);
    } on AppFailure catch (error) {
      diagnostics?.warning(
        module: 'activation',
        eventCode: 'activation.status.invalid',
        message: 'Stored activation is invalid',
        metadata: <String, Object?>{
          'failure_code': error.code,
          'result': 'rejected',
        },
      );
      return ActivationStatus(
        state: ActivationState.invalid,
        reason: error.code,
      );
    } on Object {
      diagnostics?.error(
        module: 'activation',
        eventCode: 'activation.status_storage_failed',
        message: 'Activation status storage failed',
        errorCode: 'activation_storage_unavailable',
      );
      return const ActivationStatus(
        state: ActivationState.storageUnavailable,
        reason: 'activation_storage_unavailable',
      );
    }
  }

  @override
  Future<void> requireActive() async {
    final current = await status();
    if (!current.isActive) {
      throw ValidationFailure(current.reason ?? 'activation_required');
    }
  }
}

String canonicalLicensePayload({
  required String productId,
  required String installationId,
  required String licenseId,
  required String keyId,
  required int issuedAtEpoch,
  required List<String> features,
  required int version,
}) => _canonicalPayload(
  productId: productId,
  installationId: installationId,
  licenseId: licenseId,
  keyId: keyId,
  issuedAtEpoch: issuedAtEpoch,
  features: features,
  version: version,
);

String _canonicalPayload({
  required Object? productId,
  required Object? installationId,
  required Object? licenseId,
  required Object? keyId,
  required Object? issuedAtEpoch,
  required Object? features,
  required Object? version,
}) {
  if (productId is! String ||
      installationId is! String ||
      licenseId is! String ||
      keyId is! String ||
      issuedAtEpoch is! int ||
      features is! List ||
      features.any((feature) => feature is! String) ||
      version is! int) {
    throw const ValidationFailure('license_claims_invalid');
  }
  final sortedFeatures = features.cast<String>()..sort();
  return jsonEncode(<String, Object>{
    'features': sortedFeatures,
    'installation_id': installationId,
    'issued_at_epoch': issuedAtEpoch,
    'key_id': keyId,
    'license_id': licenseId,
    'product_id': productId,
    'version': version,
  });
}

LicenseClaims _claimsFromPayload(Map<String, dynamic> payload) => LicenseClaims(
  productId: payload['product_id'] as String,
  installationId: payload['installation_id'] as String,
  licenseId: payload['license_id'] as String,
  keyId: payload['key_id'] as String,
  issuedAtEpoch: payload['issued_at_epoch'] as int,
  features: List<String>.from(payload['features'] as List<dynamic>),
  version: payload['version'] as int,
);

String _pad(String value) {
  final remainder = value.length % 4;
  return remainder == 0 ? value : '$value${'=' * (4 - remainder)}';
}
