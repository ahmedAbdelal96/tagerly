import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:cryptography/cryptography.dart' as secure_crypto;

const backupMagic = <int>[0x54, 0x47, 0x52, 0x42]; // TGRB
const backupFormatVersion = 1;
const backupKdfIterations = 120000;
const backupTagLength = 32;

final class BackupDerivedKeys {
  const BackupDerivedKeys({required this.sqliteKey, required this.macKey});

  final List<int> sqliteKey;
  final List<int> macKey;
}

Future<BackupDerivedKeys> deriveBackupKeys({
  required String recoverySecret,
  required List<int> salt,
}) async {
  if (recoverySecret.trim().length < 12) {
    throw const FormatException('recovery_secret_too_short');
  }
  final algorithm = secure_crypto.Pbkdf2(
    macAlgorithm: secure_crypto.Hmac.sha256(),
    iterations: backupKdfIterations,
    bits: 512,
  );
  final derived = await algorithm.deriveKeyFromPassword(
    password: recoverySecret,
    nonce: salt,
  );
  final bytes = await derived.extractBytes();
  return BackupDerivedKeys(
    sqliteKey: bytes.sublist(0, 32),
    macKey: bytes.sublist(32, 64),
  );
}

String encodeBytes(List<int> bytes) =>
    base64Url.encode(bytes).replaceAll('=', '');

List<int> decodeBytes(String value) {
  final remainder = value.length % 4;
  return base64Url.decode(
    remainder == 0 ? value : '$value${'=' * (4 - remainder)}',
  );
}

Future<List<int>> computeFileTag({
  required File file,
  required List<int> headerBytes,
  required int payloadOffset,
  required int payloadLength,
  required List<int> macKey,
}) async {
  final collector = _DigestCollector();
  final sink = Hmac(sha256, macKey).startChunkedConversion(collector);
  sink.add(headerBytes);
  final input = await file.open();
  try {
    await input.setPosition(payloadOffset);
    var remaining = payloadLength;
    while (remaining > 0) {
      final chunk = await input.read(
        remaining > 64 * 1024 ? 64 * 1024 : remaining,
      );
      if (chunk.isEmpty) throw const FormatException('backup_truncated');
      sink.add(chunk);
      remaining -= chunk.length;
    }
    sink.close();
  } finally {
    await input.close();
  }
  return collector.digest;
}

bool constantTimeEquals(List<int> left, List<int> right) {
  if (left.length != right.length) return false;
  var result = 0;
  for (var index = 0; index < left.length; index++) {
    result |= left[index] ^ right[index];
  }
  return result == 0;
}

final class _DigestCollector implements Sink<Digest> {
  List<int> digest = const <int>[];

  @override
  void add(Digest value) => digest = value.bytes;

  @override
  void close() {}
}

Uint8List uint32Bytes(int value) {
  final data = ByteData(4)..setUint32(0, value, Endian.big);
  return data.buffer.asUint8List();
}

int readUint32(List<int> bytes, int offset) => ByteData.sublistView(
  Uint8List.fromList(bytes),
  offset,
  offset + 4,
).getUint32(0, Endian.big);
