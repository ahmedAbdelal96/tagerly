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
  test('measures encrypted reconciliation reads and zero confirmations', () async {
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
      expect(health.schemaVersion, 6);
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
                actualQuantity: Quantity.fromWhole(100),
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
      for (final samples in [
        positiveSamples,
        searchSamples,
        saveSamples,
        confirmSamples,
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
      ].map((row) => row.data.values.join(' ')).join('\n');
      expect(planText, contains('idx_stock_balances_location_quantity'));
      expect(planText, contains('idx_stock_reconciliation_lines_document'));
      stdout.writeln(
        jsonEncode({
          'dataset': '40 products, 20 positive stock projections, 20 zero-stock catalog products, 30 snapshots and confirmations',
          'latencyMs': {
            'positiveStockPage': stats(positiveSamples),
            'inlineZeroStockSearch': stats(searchSamples),
            'stockSnapshotSave': stats(saveSamples),
            'zeroVarianceConfirmation': stats(confirmSamples),
          },
          'plans': [
            ...positivePlan,
            ...linePlan,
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
