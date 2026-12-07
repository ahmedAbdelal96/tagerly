import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:tagerly/core/money/money.dart';
import 'package:tagerly/data/database/app_database.dart';
import 'package:tagerly/data/repositories/backend_read_repository.dart';
import 'package:tagerly/data/repositories/purchase_posting_contracts.dart';
import 'package:tagerly/data/repositories/purchase_posting_repository.dart';
import 'package:tagerly/data/repositories/sale_posting_contracts.dart';
import 'package:tagerly/data/repositories/sale_posting_repository.dart';
import 'package:tagerly/data/repositories/sales_read_repository.dart';

void main() {
  test(
    'measures encrypted sale, collection and account reads on the host',
    () async {
      final directory = await Directory.systemTemp.createTemp(
        'tagerly_phase_3_4_bench_',
      );
      final file = File(p.join(directory.path, 'sales.db'));
      final wal = File('${file.path}-wal');
      final db = AppDatabase.encryptedFile(
        file: file,
        passphrase: 'phase-3-4-benchmark-key',
        runInBackground: false,
      );
      try {
        final health = await db.inspectHealth();
        expect(health.isReady, isTrue, reason: health.errorDetail);
        expect(health.isEncrypted, isTrue);
        expect(health.schemaVersion, 7);
        final masters = BackendReadRepository(db);
        final purchases = PurchasePostingRepository(db);
        final sales = SalePostingRepository(db);
        final reads = SalesReadRepository(db);
        final products = <int>[];
        for (var index = 0; index < 20; index++) {
          products.add(
            await masters.createProduct(
              code: 'SALE-BENCH-$index',
              name: 'Sale benchmark $index',
              baseUnitCode: 'piece',
            ),
          );
        }
        final supplier = await masters.createParty(
          code: 'SALE-BENCH-SUP',
          name: 'Sale benchmark supplier',
          kind: 'supplier',
        );
        final customer = await masters.createParty(
          code: 'SALE-BENCH-CUS',
          name: 'Sale benchmark customer',
          kind: 'customer',
        );
        await masters.createStockLocation(
          code: 'SALE-BENCH-VAN',
          name: 'Sale benchmark vehicle',
          isDefault: true,
        );
        final priceList = await masters.createPriceList(
          code: 'SALE-BENCH-RETAIL',
          name: 'Sale benchmark retail',
          kind: 'retail',
          currencyCode: 'EGP',
        );
        for (final product in products) {
          await masters.setPriceListEntry(
            priceListId: priceList,
            productId: product,
            unitCode: 'piece',
            priceMinor: 15000,
          );
          await purchases.postPurchase(
            PurchasePostingCommand(
              operationId: 'sale-bench-purchase-$product',
              supplierId: supplier,
              lines: [
                PurchaseLineInput(
                  sourceLineId: 'sale-bench-purchase-line-$product',
                  productId: product,
                  unitCode: 'piece',
                  quantity: Quantity.fromWhole(200),
                  unitPrice: const Money(10000),
                ),
              ],
              paidAmount: Money.zero,
              businessDate: 20261201,
              effectiveAtEpoch: product + 1,
              postedAtEpoch: product + 1,
            ),
          );
        }
        SalePostingCommand commandFor(int operation) => SalePostingCommand(
          operationId: 'sale-bench-$operation',
          customerId: customer,
          priceListId: priceList,
          lines: [
            for (var line = 0; line < 5; line++)
              SaleLineInput(
                sourceLineId: 'sale-bench-$operation-line-$line',
                productId: products[(operation * 5 + line) % products.length],
                unitCode: 'piece',
                quantity: Quantity.one,
              ),
          ],
          paidAmount: const Money(75000),
          businessDate: 20261207,
          effectiveAtEpoch: 100 + operation,
          postedAtEpoch: 100 + operation,
        );
        for (var warmup = 0; warmup < 5; warmup++) {
          await sales.postSale(commandFor(warmup));
        }
        final saveSamples = <int>[];
        final pickerSamples = <int>[];
        final statementSamples = <int>[];
        final historySamples = <int>[];
        for (var sample = 5; sample < 35; sample++) {
          var stopwatch = Stopwatch()..start();
          await sales.postSale(commandFor(sample));
          stopwatch.stop();
          saveSamples.add(stopwatch.elapsedMicroseconds);
          stopwatch = Stopwatch()..start();
          await reads.fetchSaleProductPicker(priceListId: priceList, limit: 20);
          stopwatch.stop();
          pickerSamples.add(stopwatch.elapsedMicroseconds);
          stopwatch = Stopwatch()..start();
          await reads.fetchCustomerStatement(customerId: customer, limit: 20);
          stopwatch.stop();
          statementSamples.add(stopwatch.elapsedMicroseconds);
          stopwatch = Stopwatch()..start();
          await masters.fetchDocumentHistory(documentType: 'sale', limit: 20);
          stopwatch.stop();
          historySamples.add(stopwatch.elapsedMicroseconds);
        }
        for (final samples in [
          saveSamples,
          pickerSamples,
          statementSamples,
          historySamples,
        ]) {
          samples.sort();
        }
        Future<Map<String, double>> statistics(List<int> samples) async => {
          'p50': samples[samples.length ~/ 2] / 1000,
          'p95': samples[((samples.length * 95 + 99) ~/ 100) - 1] / 1000,
          'max': samples.last / 1000,
        };
        final plans = await db
            .customSelect(
              '''EXPLAIN QUERY PLAN
               SELECT id FROM customer_entries
               WHERE party_id = ? AND (effective_at_epoch, posting_sequence, id) < (?, ?, ?)
               ORDER BY effective_at_epoch DESC, posting_sequence DESC, id DESC LIMIT 20''',
              variables: [
                Variable.withInt(customer),
                Variable.withInt(1000),
                Variable.withInt(1000),
                Variable.withInt(1000),
              ],
              readsFrom: {db.customerEntries},
            )
            .get();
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
            'dataset': '35 posted sales, 5 lines each, 20 products, 1 customer, 35 collections-ready account entries',
            'samples': 30,
            'warmups': 5,
            'latencyMs': {
              'saleCommit': await statistics(saveSamples),
              'picker': await statistics(pickerSamples),
              'customerStatement': await statistics(statementSamples),
              'saleHistory': await statistics(historySamples),
            },
            'customerStatementPlan': plans.map((row) => row.data).toList(),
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
    },
  );
}
