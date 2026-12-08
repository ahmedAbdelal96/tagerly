import 'dart:convert';
import 'dart:io';

import 'package:cryptography/cryptography.dart';
import 'package:tagerly/services/security/activation_service.dart';

/// Developer-side issuer. The private seed is supplied from an owner-controlled
/// path and is never stored in this repository or bundled into the app.
Future<void> main(List<String> args) async {
  final options = _parse(args);
  if (options.containsKey('help') || options.length < 5) {
    stderr.writeln('''Usage:
dart run tool/tagerly_license_issuer.dart \\
  --private-key-file <outside-repo-seed.txt> \\
  --installation-id <device-id> --license-id <id> --key-id <key-id> \\
  --output <license.tgrl> [--features core,backup]''');
    exitCode = 64;
    return;
  }
  final seed = _decode(await File(options['private-key-file']!).readAsString());
  if (seed.length != 32) throw ArgumentError('private seed must be 32 bytes');
  final algorithm = Ed25519();
  final keyPair = await algorithm.newKeyPairFromSeed(seed);
  final payload = canonicalLicensePayload(
    productId: 'tagerly',
    installationId: options['installation-id']!,
    licenseId: options['license-id']!,
    keyId: options['key-id']!,
    issuedAtEpoch: DateTime.now().millisecondsSinceEpoch,
    features: (options['features'] ?? 'core')
        .split(',')
        .map((value) => value.trim())
        .where((value) => value.isNotEmpty)
        .toList(growable: false),
    version: 1,
  );
  final signature = await algorithm.sign(
    utf8.encode(payload),
    keyPair: keyPair,
  );
  final token =
      'TGRL1.${base64UrlEncode(utf8.encode(payload))}.${base64UrlEncode(signature.bytes)}';
  await File(options['output']!).writeAsString(token, flush: true);
  stdout.writeln('License written to ${options['output']}');
}

Map<String, String> _parse(List<String> args) {
  final result = <String, String>{};
  for (var i = 0; i < args.length; i++) {
    final arg = args[i];
    if (arg == '--help') {
      result['help'] = 'true';
    } else if (arg.startsWith('--') && i + 1 < args.length) {
      result[arg.substring(2)] = args[++i];
    }
  }
  return result;
}

List<int> _decode(String raw) {
  final value = raw.trim();
  final padded = value.padRight(
    value.length + ((4 - value.length % 4) % 4),
    '=',
  );
  return base64Url.decode(padded);
}
