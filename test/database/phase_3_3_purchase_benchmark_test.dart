import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:tagerly/core/money/money.dart';
import 'package:tagerly/data/database/app_database.dart';
import 'package:tagerly/data/repositories/backend_read_repository.dart';
import 'package:tagerly/data/repositories/purchase_posting_contracts.dart';
import 'package:tagerly/data/repositories/purchase_posting_repository.dart';

void main() {
  test('measures encrypted five-line purchase commits on the host', () async {
    final directory = await Directory.systemTemp.createTemp(
      'tagerly_phase_3_3_bench_',
    );
    final file = File(p.join(directory.path, 'purchase.db'));
    final wal = File('${file.path}-wal');
    final db = AppDatabase.encryptedFile(
      file: file,
      passphrase: 'phase-3-3-benchmark-key',
      runInBackground: false,
    );
    try {
      final health = await db.inspectHealth();
      expect(health.isReady, isTrue, reason: health.errorDetail);
      expect(health.isEncrypted, isTrue);
      expect(health.cipherVersion, isNot('none'));
      final masters = BackendReadRepository(db);
      final posting = PurchasePostingRepository(db);
      final products = <int>[];
      for (var index = 0; index < 20; index++) {
        products.add(
          await masters.createProduct(
            code: 'BENCH-$index',
            name: 'Benchmark $index',
            baseUnitCode: 'piece',
          ),
        );
      }
      final supplier = await masters.createParty(
        code: 'BENCH-SUP',
        name: 'Benchmark supplier',
        kind: 'supplier',
      );
      await masters.createStockLocation(
        code: 'BENCH-VAN',
        name: 'Benchmark vehicle',
        isDefault: true,
      );

      PurchasePostingCommand commandFor(int operation) =>
          PurchasePostingCommand(
            operationId: 'bench-$operation',
            supplierId: supplier,
            lines: [
              for (var line = 0; line < 5; line++)
                PurchaseLineInput(
                  sourceLineId: 'bench-$operation-line-$line',
                  productId: products[(operation * 5 + line) % products.length],
                  unitCode: 'piece',
                  quantity: Quantity.fromWhole(10),
                  unitPrice: Money(10000 + line * 100),
                ),
            ],
            paidAmount: Money.zero,
            businessDate: 20261207,
            effectiveAtEpoch: operation + 1,
            postedAtEpoch: operation + 1,
          );

      for (var warmup = 0; warmup < 5; warmup++) {
        await posting.postPurchase(commandFor(warmup));
      }
      final samples = <int>[];
      for (var sample = 5; sample < 35; sample++) {
        final stopwatch = Stopwatch()..start();
        await posting.postPurchase(commandFor(sample));
        stopwatch.stop();
        samples.add(stopwatch.elapsedMicroseconds);
      }
      samples.sort();
      final p50 = samples[samples.length ~/ 2];
      final p95 = samples[((samples.length * 95 + 99) ~/ 100) - 1];
      final beforeCheckpoint = {
        'databaseBytes': file.lengthSync(),
        'walBytes': wal.existsSync() ? wal.lengthSync() : 0,
      };
      await db.customStatement('PRAGMA wal_checkpoint(TRUNCATE);');
      final afterCheckpoint = {
        'databaseBytes': file.lengthSync(),
        'walBytes': wal.existsSync() ? wal.lengthSync() : 0,
      };
      stdout.writeln(
        jsonEncode({
          'dataset': '35 posted purchase documents, 5 lines each, 20 products, 1 supplier',
          'samples': samples.length,
          'warmups': 5,
          'latencyMs': {
            'p50': p50 / 1000,
            'p95': p95 / 1000,
            'max': samples.last / 1000,
          },
          'beforeCheckpoint': beforeCheckpoint,
          'afterCheckpoint': afterCheckpoint,
          'rssBytes': ProcessInfo.currentRss,
          'encrypted': health.cipherVersion,
          'platform': Platform.operatingSystem,
        }),
      );
    } finally {
      await db.close();
      await directory.delete(recursive: true);
    }
  });
}
