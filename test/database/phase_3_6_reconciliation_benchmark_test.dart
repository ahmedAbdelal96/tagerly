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
import 'package:tagerly/data/repositories/reconciliation_contracts.dart';
import 'package:tagerly/data/repositories/reconciliation_posting_repository.dart';
import 'package:tagerly/data/repositories/reconciliation_read_repository.dart';

void main() {
  test('measures encrypted reconciliation reads and adjustment confirmations', () async {
    final directory = await Directory.systemTemp.createTemp(
      'tagerly_phase_3_6_bench_',
    );
    final file = File(p.join(directory.path, 'reconciliation.db'));
    final wal = File('${file.path}-wal');
    final db = AppDatabase.encryptedFile(
      file: file,
      passphrase: 'phase-3-6-benchmark-key',
      runInBackground: false,
    );
    try {
      final health = await db.inspectHealth();
      expect(health.isReady, isTrue, reason: health.errorDetail);
      expect(health.schemaVersion, 8);
      final masters = BackendReadRepository(db);
      final purchases = PurchasePostingRepository(db);
      final reads = ReconciliationReadRepository(db);
      final posting = ReconciliationPostingRepository(db);
      final products = <int>[];
      for (var i = 0; i < 40; i++) {
        products.add(
          await masters.createProduct(
            code: i < 20 ? 'REC-BENCH-P-$i' : 'REC-BENCH-Z-$i',
            name: 'Reconciliation benchmark $i',
            baseUnitCode: 'piece',
          ),
        );
      }
      final supplier = await masters.createParty(
        code: 'REC-BENCH-SUP',
        name: 'Reconciliation benchmark supplier',
        kind: 'supplier',
      );
      final location = await masters.createStockLocation(
        code: 'REC-BENCH-VAN',
        name: 'Reconciliation benchmark van',
        isDefault: true,
      );
      for (var i = 0; i < 20; i++) {
        await purchases.postPurchase(
          PurchasePostingCommand(
            operationId: 'rec-bench-purchase-$i',
            supplierId: supplier,
            locationId: location,
            lines: [
              PurchaseLineInput(
                sourceLineId: 'rec-bench-purchase-line-$i',
                productId: products[i],
                unitCode: 'piece',
                quantity: Quantity.fromWhole(100),
                unitPrice: const Money(100),
              ),
            ],
            paidAmount: Money.zero,
            businessDate: 20261207,
            effectiveAtEpoch: i + 1,
            postedAtEpoch: i + 1,
          ),
        );
      }

      for (var i = 0; i < 5; i++) {
        await reads.fetchPositiveStockProducts(locationId: location, limit: 20);
        await reads.searchProductsForInlineAdd(
          locationId: location,
          query: 'REC-BENCH-Z',
          limit: 20,
        );
      }
      final positiveSamples = <int>[];
      final searchSamples = <int>[];
      final saveSamples = <int>[];
      final confirmSamples = <int>[];
      for (var i = 0; i < 30; i++) {
        var stopwatch = Stopwatch()..start();
        await reads.fetchPositiveStockProducts(locationId: location, limit: 20);
        stopwatch.stop();
        positiveSamples.add(stopwatch.elapsedMicroseconds);

        stopwatch = Stopwatch()..start();
        await reads.searchProductsForInlineAdd(
          locationId: location,
          query: 'REC-BENCH-Z',
          limit: 20,
        );
        stopwatch.stop();
        searchSamples.add(stopwatch.elapsedMicroseconds);

        final operationId = 'rec-bench-stock-$i';
        stopwatch = Stopwatch()..start();
        final saved = await posting.saveStockReconciliation(
          StockReconciliationCommand(
            operationId: operationId,
            locationId: location,
            lines: [
              StockReconciliationLineInput(
                productId: products[i % 20],
                actualQuantity: Quantity.fromWhole(i < 10 ? 99 : 101),
              ),
            ],
            businessDate: 20261207,
            effectiveAtEpoch: 1000 + i,
            postedAtEpoch: 1000 + i,
          ),
        );
        stopwatch.stop();
        saveSamples.add(stopwatch.elapsedMicroseconds);

        stopwatch = Stopwatch()..start();
        await posting.confirmStockReconciliation(
          StockReconciliationConfirmation(
            operationId: '$operationId-confirm',
            documentId: saved.documentId,
            postedAtEpoch: 1000 + i,
          ),
        );
        stopwatch.stop();
        confirmSamples.add(stopwatch.elapsedMicroseconds);
      }
      await purchases.postCashFunding(
        CashFundingCommand(
          operationId: 'rec-bench-cash-funding',
          amount: const Money(100000),
          source: CashFundingSource.ownerCapital,
          businessDate: 20261207,
          effectiveAtEpoch: 2000,
          postedAtEpoch: 2000,
        ),
      );
      final cashSaveSamples = <int>[];
      final cashConfirmSamples = <int>[];
      for (var i = 0; i < 10; i++) {
        final expected = await reads.fetchCashExpected();
        final saveWatch = Stopwatch()..start();
        final saved = await posting.saveCashReconciliation(
          CashReconciliationCommand(
            operationId: 'rec-bench-cash-$i',
            cashboxCode: expected.cashboxCode,
            actualBalance: Money(expected.expectedBalance.minorUnits - 1),
            businessDate: 20261207,
            effectiveAtEpoch: 2100 + i,
            postedAtEpoch: 2100 + i,
          ),
        );
        saveWatch.stop();
        cashSaveSamples.add(saveWatch.elapsedMicroseconds);
        final confirmWatch = Stopwatch()..start();
        await posting.confirmCashReconciliation(
          CashReconciliationConfirmation(
            operationId: 'rec-bench-cash-$i-confirm',
            documentId: saved.documentId,
            postedAtEpoch: 2100 + i,
          ),
        );
        confirmWatch.stop();
        cashConfirmSamples.add(confirmWatch.elapsedMicroseconds);
      }
      for (final samples in [
        positiveSamples,
        searchSamples,
        saveSamples,
        confirmSamples,
        cashSaveSamples,
        cashConfirmSamples,
      ]) {
        samples.sort();
      }
      Map<String, double> stats(List<int> samples) => {
        'p50': samples[samples.length ~/ 2] / 1000,
        'p95': samples[((samples.length * 95 + 99) ~/ 100) - 1] / 1000,
        'max': samples.last / 1000,
      };
      final positivePlan = await db
          .customSelect(
            'EXPLAIN QUERY PLAN SELECT p.id FROM stock_balances s '
            'JOIN catalog_products p ON p.id = s.product_id '
            'WHERE s.location_id = ? AND s.quantity_milli > 0 AND p.active = 1 '
            'ORDER BY p.normalized_name, p.id LIMIT 21',
            variables: [Variable.withInt(location)],
          )
          .get();
      final linePlan = await db
          .customSelect(
            'EXPLAIN QUERY PLAN SELECT * FROM stock_reconciliation_lines '
            'WHERE document_id = ? ORDER BY line_number',
            variables: [Variable.withInt(1)],
          )
          .get();
      final acquisitionPlan = await db
          .customSelect(
            'EXPLAIN QUERY PLAN SELECT l.product_id, l.source_event_id '
            'FROM latest_product_purchase_prices l '
            'JOIN purchase_price_events e ON e.id = l.source_event_id '
            'WHERE l.product_id IN (?, ?) AND l.is_commercial = 1 '
            'AND e.is_commercial = 1 AND e.reversed_at_epoch IS NULL',
            variables: [
              Variable.withInt(products.first),
              Variable.withInt(products.last),
            ],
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
      final planText = [
        ...positivePlan,
        ...linePlan,
        ...acquisitionPlan,
      ].map((row) => row.data.values.join(' ')).join('\n');
      expect(planText, contains('idx_stock_balances_location_quantity'));
      expect(planText, contains('idx_stock_reconciliation_lines_document'));
      expect(planText, contains('SEARCH l USING INTEGER PRIMARY KEY'));
      expect(planText, contains('SEARCH e USING INTEGER PRIMARY KEY'));
      stdout.writeln(
        jsonEncode({
          'dataset': '40 products, 20 positive stock projections, 20 zero-stock catalog products, 30 mixed stock adjustments (including 10 shortages and 10 surpluses), 10 cash shortages',
          'latencyMs': {
            'positiveStockPage': stats(positiveSamples),
            'inlineZeroStockSearch': stats(searchSamples),
            'stockSnapshotSave': stats(saveSamples),
            'stockAdjustmentConfirmation': stats(confirmSamples),
            'cashAdjustmentSave': stats(cashSaveSamples),
            'cashAdjustmentConfirmation': stats(cashConfirmSamples),
          },
          'plans': [
            ...positivePlan,
            ...linePlan,
            ...acquisitionPlan,
          ].map((row) => row.data).toList(),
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
  });
}
