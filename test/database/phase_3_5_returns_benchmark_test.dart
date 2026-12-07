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
import 'package:tagerly/data/repositories/return_posting_contracts.dart';
import 'package:tagerly/data/repositories/return_posting_repository.dart';
import 'package:tagerly/data/repositories/sale_posting_contracts.dart';
import 'package:tagerly/data/repositories/sale_posting_repository.dart';
import 'package:tagerly/data/repositories/returns_read_repository.dart';

void main() {
  test(
    'measures encrypted multi-line return posting and source reads',
    () async {
      final directory = await Directory.systemTemp.createTemp(
        'tagerly_phase_3_5_bench_',
      );
      final file = File(p.join(directory.path, 'returns.db'));
      final wal = File('${file.path}-wal');
      final db = AppDatabase.encryptedFile(
        file: file,
        passphrase: 'phase-3-5-benchmark-key',
        runInBackground: false,
      );
      try {
        final health = await db.inspectHealth();
        expect(health.isReady, isTrue, reason: health.errorDetail);
        expect(health.schemaVersion, 6);
        final masters = BackendReadRepository(db);
        final purchases = PurchasePostingRepository(db);
        final sales = SalePostingRepository(db);
        final returns = ReturnPostingRepository(db);
        final reads = ReturnsReadRepository(db);
        final products = <int>[];
        for (var i = 0; i < 24; i++) {
          products.add(
            await masters.createProduct(
              code: 'RET-BENCH-$i',
              name: 'Return benchmark $i',
              baseUnitCode: 'piece',
            ),
          );
        }
        final supplier = await masters.createParty(
          code: 'RET-BENCH-SUP',
          name: 'Return benchmark supplier',
          kind: 'supplier',
        );
        final customer = await masters.createParty(
          code: 'RET-BENCH-CUS',
          name: 'Return benchmark customer',
          kind: 'customer',
        );
        await masters.createStockLocation(
          code: 'RET-BENCH-VAN',
          name: 'Return benchmark van',
          isDefault: true,
        );
        final priceList = await masters.createPriceList(
          code: 'RET-BENCH-PRICE',
          name: 'Return benchmark price',
          kind: 'retail',
          currencyCode: 'EGP',
        );
        for (final product in products) {
          await masters.setPriceListEntry(
            priceListId: priceList,
            productId: product,
            unitCode: 'piece',
            priceMinor: 200,
          );
          await purchases.postPurchase(
            PurchasePostingCommand(
              operationId: 'ret-bench-purchase-$product',
              supplierId: supplier,
              lines: [
                PurchaseLineInput(
                  sourceLineId: 'ret-bench-purchase-line-$product',
                  productId: product,
                  unitCode: 'piece',
                  quantity: Quantity.fromWhole(100),
                  unitPrice: const Money(100),
                ),
              ],
              paidAmount: Money.zero,
              businessDate: 20261207,
              effectiveAtEpoch: product + 1,
              postedAtEpoch: product + 1,
            ),
          );
          await sales.postSale(
            SalePostingCommand(
              operationId: 'ret-bench-sale-$product',
              customerId: customer,
              priceListId: priceList,
              lines: [
                SaleLineInput(
                  sourceLineId: 'ret-bench-sale-line-$product',
                  productId: product,
                  unitCode: 'piece',
                  quantity: Quantity.fromWhole(5),
                ),
              ],
              paidAmount: Money.zero,
              businessDate: 20261207,
              effectiveAtEpoch: 100 + product,
              postedAtEpoch: 100 + product,
            ),
          );
        }
        final purchaseLines = await db.select(db.purchaseLines).get();
        final saleLines = await db.select(db.saleLines).get();
        for (var i = 0; i < 5; i++) {
          await returns.postPurchaseReturn(
            PurchaseReturnCommand(
              operationId: 'ret-bench-purchase-return-$i',
              supplierId: supplier,
              lines: [
                PurchaseReturnLineInput(
                  returnLineId: 'ret-bench-purchase-return-line-$i',
                  sourcePurchaseLineId: purchaseLines[i].sourceLineId,
                  quantity: Quantity.one,
                ),
              ],
              settlement: SupplierReturnSettlement.supplierCredit,
              businessDate: 20261207,
              effectiveAtEpoch: 200 + i,
              postedAtEpoch: 200 + i,
            ),
          );
          await returns.postCustomerReturn(
            CustomerReturnCommand(
              operationId: 'ret-bench-sale-return-$i',
              customerId: customer,
              lines: [
                SaleReturnLineInput(
                  returnLineId: 'ret-bench-sale-return-line-$i',
                  sourceSaleLineId: saleLines[i].sourceLineId,
                  quantity: Quantity.one,
                ),
              ],
              settlement: CustomerReturnSettlement.accountCredit,
              businessDate: 20261207,
              effectiveAtEpoch: 300 + i,
              postedAtEpoch: 300 + i,
            ),
          );
        }
        final purchaseSamples = <int>[];
        final saleSamples = <int>[];
        final detailSamples = <int>[];
        for (var i = 5; i < 24; i++) {
          var stopwatch = Stopwatch()..start();
          final purchaseLine = purchaseLines[i];
          await returns.postPurchaseReturn(
            PurchaseReturnCommand(
              operationId: 'ret-bench-purchase-return-$i',
              supplierId: supplier,
              lines: [
                PurchaseReturnLineInput(
                  returnLineId: 'ret-bench-purchase-return-line-$i',
                  sourcePurchaseLineId: purchaseLine.sourceLineId,
                  quantity: Quantity.one,
                ),
              ],
              settlement: SupplierReturnSettlement.supplierCredit,
              businessDate: 20261207,
              effectiveAtEpoch: 400 + i,
              postedAtEpoch: 400 + i,
            ),
          );
          stopwatch.stop();
          purchaseSamples.add(stopwatch.elapsedMicroseconds);
          stopwatch = Stopwatch()..start();
          final saleLine = saleLines[i];
          await returns.postCustomerReturn(
            CustomerReturnCommand(
              operationId: 'ret-bench-sale-return-$i',
              customerId: customer,
              lines: [
                SaleReturnLineInput(
                  returnLineId: 'ret-bench-sale-return-line-$i',
                  sourceSaleLineId: saleLine.sourceLineId,
                  quantity: Quantity.one,
                ),
              ],
              settlement: CustomerReturnSettlement.accountCredit,
              businessDate: 20261207,
              effectiveAtEpoch: 500 + i,
              postedAtEpoch: 500 + i,
            ),
          );
          stopwatch.stop();
          saleSamples.add(stopwatch.elapsedMicroseconds);
          stopwatch = Stopwatch()..start();
          await reads.fetchPurchaseSourceDetail(purchaseLine.documentId);
          stopwatch.stop();
          detailSamples.add(stopwatch.elapsedMicroseconds);
        }
        for (final samples in [purchaseSamples, saleSamples, detailSamples]) {
          samples.sort();
        }
        Map<String, double> stats(List<int> samples) => {
          'p50': samples[samples.length ~/ 2] / 1000,
          'p95': samples[((samples.length * 95 + 99) ~/ 100) - 1] / 1000,
          'max': samples.last / 1000,
        };
        final plans = await db
            .customSelect(
              'EXPLAIN QUERY PLAN SELECT source_purchase_line_id, SUM(base_quantity_milli) '
              'FROM purchase_return_lines WHERE source_purchase_line_id IN (?, ?) '
              'GROUP BY source_purchase_line_id',
              variables: [
                Variable.withString(purchaseLines.first.sourceLineId),
                Variable.withString(purchaseLines[1].sourceLineId),
              ],
              readsFrom: {db.purchaseReturnLines},
            )
            .get();
        final before = {
          'databaseBytes': file.lengthSync(),
          'walBytes': wal.existsSync() ? wal.lengthSync() : 0,
        };
        await db.customStatement('PRAGMA wal_checkpoint(TRUNCATE);');
        final after = {
          'databaseBytes': file.lengthSync(),
          'walBytes': wal.existsSync() ? wal.lengthSync() : 0,
        };
        stdout.writeln(
          jsonEncode({
            'dataset':
                '24 products, 24 purchase and 24 sale sources, 38 return saves',
            'latencyMs': {
              'purchaseReturn': stats(purchaseSamples),
              'saleReturn': stats(saleSamples),
              'purchaseSourceDetail': stats(detailSamples),
            },
            'returnAggregationPlan': plans.map((row) => row.data).toList(),
            'beforeCheckpoint': before,
            'afterCheckpoint': after,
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
