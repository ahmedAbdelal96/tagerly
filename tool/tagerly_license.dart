import 'dart:convert';
import 'dart:io';

import 'package:cryptography/cryptography.dart';
import 'package:tagerly/services/security/activation_service.dart';

Future<void> main(List<String> arguments) async {
  if (arguments.isEmpty || arguments.first == 'help') {
    _usage();
    return;
  }
  switch (arguments.first) {
    case 'generate-key':
      final pair = await Ed25519().newKeyPair();
      stdout.writeln(
        'private_seed_base64=${base64UrlEncode(await pair.extractPrivateKeyBytes())}',
      );
      stdout.writeln(
        'public_key_base64=${base64UrlEncode((await pair.extractPublicKey()).bytes)}',
      );
    case 'issue':
      final options = _options(arguments.skip(1));
      final privateSeed = _decode(options['private-seed']);
      final payload = canonicalLicensePayload(
        productId: options['product'] ?? 'tagerly',
        installationId: _required(options, 'installation'),
        licenseId: _required(options, 'license-id'),
        keyId: _required(options, 'key-id'),
        issuedAtEpoch: int.parse(
          options['issued-at'] ?? '${DateTime.now().millisecondsSinceEpoch}',
        ),
        features: (options['features'] ?? 'core').split(',')..sort(),
        version: 1,
      );
      final signature = await Ed25519().sign(
        utf8.encode(payload),
        keyPair: await Ed25519().newKeyPairFromSeed(privateSeed),
      );
      stdout.writeln(
        'TGRL1.${base64UrlEncode(utf8.encode(payload))}.${base64UrlEncode(signature.bytes)}',
      );
    default:
      _usage();
  }
}

Map<String, String> _options(Iterable<String> arguments) {
  final result = <String, String>{};
  for (final argument in arguments) {
    final separator = argument.indexOf('=');
    if (!argument.startsWith('--') || separator < 3) {
      throw FormatException('Expected --name=value, got $argument');
    }
    result[argument.substring(2, separator)] = argument.substring(
      separator + 1,
    );
  }
  return result;
}

List<int> _decode(String? value) {
  if (value == null || value.isEmpty) {
    throw const FormatException('--private-seed is required');
  }
  final remainder = value.length % 4;
  return base64Url.decode(
    remainder == 0 ? value : '$value${'=' * (4 - remainder)}',
  );
}

String _required(Map<String, String> options, String name) {
  final value = options[name];
  if (value == null || value.isEmpty) {
    throw FormatException('--$name is required');
  }
  return value;
}

void _usage() {
  stdout.writeln('generate-key');
  stdout.writeln(
    'issue --private-seed=... --installation=... --license-id=... --key-id=...',
  );
}
