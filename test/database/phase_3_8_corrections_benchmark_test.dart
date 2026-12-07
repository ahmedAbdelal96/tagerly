import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:tagerly/core/money/money.dart';
import 'package:tagerly/data/database/app_database.dart';
import 'package:tagerly/data/repositories/backend_read_repository.dart';
import 'package:tagerly/data/repositories/correction_contracts.dart';
import 'package:tagerly/data/repositories/correction_repository.dart';
import 'package:tagerly/data/repositories/purchase_posting_contracts.dart';
import 'package:tagerly/data/repositories/purchase_posting_repository.dart';
import 'package:tagerly/data/repositories/sale_posting_contracts.dart';
import 'package:tagerly/data/repositories/sale_posting_repository.dart';

void main() {
  test('measures encrypted correction preview and cancellation plans', () async {
    final directory = await Directory.systemTemp.createTemp(
      'tagerly_phase_3_8_bench_',
    );
    final file = File(p.join(directory.path, 'corrections.db'));
    final wal = File('${file.path}-wal');
    final db = AppDatabase.encryptedFile(
      file: file,
      passphrase: 'phase-3-8-corrections-key',
      runInBackground: false,
    );
    try {
      final health = await db.inspectHealth();
      expect(health.isReady, isTrue, reason: health.errorDetail);
      expect(health.isEncrypted, isTrue);
      expect(health.schemaVersion, 9);
      final masters = BackendReadRepository(db);
      final purchases = PurchasePostingRepository(db);
      final sales = SalePostingRepository(db);
      final corrections = CorrectionRepository(db);
      final products = <int>[];
      for (var index = 0; index < 20; index++) {
        products.add(
          await masters.createProduct(
            code: 'CORR-BENCH-$index',
            name: 'Correction benchmark $index',
            baseUnitCode: 'piece',
          ),
        );
      }
      final supplier = await masters.createParty(
        code: 'CORR-BENCH-SUP',
        name: 'Correction supplier',
        kind: 'supplier',
      );
      await masters.createStockLocation(
        code: 'CORR-BENCH-VAN',
        name: 'Correction van',
        isDefault: true,
      );
      final priceList = await masters.createPriceList(
        code: 'CORR-BENCH-RETAIL',
        name: 'Correction retail',
        kind: 'retail',
        currencyCode: 'EGP',
      );
      for (final product in products) {
        await masters.setPriceListEntry(
          priceListId: priceList,
          productId: product,
          unitCode: 'piece',
          priceMinor: 150,
        );
        await purchases.postPurchase(
          PurchasePostingCommand(
            operationId: 'corr-bench-purchase-$product',
            supplierId: supplier,
            lines: [
              PurchaseLineInput(
                sourceLineId: 'corr-bench-purchase-line-$product',
                productId: product,
                unitCode: 'piece',
                quantity: Quantity.fromWhole(20),
                unitPrice: const Money(100),
              ),
            ],
            paidAmount: Money.zero,
            businessDate: 20261201,
            effectiveAtEpoch: product + 1,
            postedAtEpoch: product + 1,
          ),
        );
      }
      await purchases.postCashFunding(
        const CashFundingCommand(
          operationId: 'corr-bench-funding',
          amount: Money(1000000),
          source: CashFundingSource.ownerCapital,
          businessDate: 20261201,
          effectiveAtEpoch: 100,
          postedAtEpoch: 100,
        ),
      );
      final salesDocuments = <int>[];
      for (var index = 0; index < products.length; index++) {
        final sale = await sales.postSale(
          SalePostingCommand(
            operationId: 'corr-bench-sale-$index',
            priceListId: priceList,
            lines: [
              SaleLineInput(
                sourceLineId: 'corr-bench-sale-line-$index',
                productId: products[index],
                unitCode: 'piece',
                quantity: Quantity.fromWhole(1),
              ),
            ],
            paidAmount: const Money(150),
            businessDate: 20261201,
            effectiveAtEpoch: 200 + index,
            postedAtEpoch: 200 + index,
          ),
        );
        salesDocuments.add(sale.documentId);
      }
      final previewSamples = <int>[];
      for (var index = 0; index < 30; index++) {
        final stopwatch = Stopwatch()..start();
        await corrections.preview(salesDocuments.last);
        stopwatch.stop();
        previewSamples.add(stopwatch.elapsedMicroseconds);
      }
      final cancelSamples = <int>[];
      for (var index = salesDocuments.length - 1; index >= 0; index--) {
        final stopwatch = Stopwatch()..start();
        await corrections.cancel(
          CorrectionCommand(
            operationId: 'corr-bench-cancel-$index',
            originalDocumentId: salesDocuments[index],
            businessDate: 20261201,
            effectiveAtEpoch: 500 + index,
            postedAtEpoch: 500 + index,
            reason: 'benchmark correction',
          ),
        );
        stopwatch.stop();
        cancelSamples.add(stopwatch.elapsedMicroseconds);
      }
      final plan = await db
          .customSelect(
            'EXPLAIN QUERY PLAN SELECT id FROM inventory_movements '
            'WHERE product_id IN (?, ?) AND location_id = ? AND id > ? LIMIT 1',
            variables: [
              Variable.withInt(products.first),
              Variable.withInt(products[1]),
              Variable.withInt(1),
              Variable.withInt(0),
            ],
          )
          .get();
      await db.customStatement('PRAGMA wal_checkpoint(TRUNCATE);');
      int p95(List<int> values) {
        values.sort();
        return values[((values.length * 95 + 99) ~/ 100) - 1];
      }

      // ignore: avoid_print
      print(
        jsonEncode({
          'dataset': '20 products, 20 purchases, 20 sales, 20 cancellations',
          'latencyUsP95': {
            'preview': p95(previewSamples),
            'cancel': p95(cancelSamples),
          },
          'queryPlan': plan.map((row) => row.data).toList(),
          'databaseBytes': file.lengthSync(),
          'walBytesAfterCheckpoint': wal.existsSync() ? wal.lengthSync() : 0,
          'encrypted': health.cipherVersion,
          'schemaVersion': health.schemaVersion,
        }),
      );
    } finally {
      await db.close();
      await directory.delete(recursive: true);
    }
  });
}
