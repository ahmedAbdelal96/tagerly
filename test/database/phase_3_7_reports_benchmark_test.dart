import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:tagerly/core/money/money.dart';
import 'package:tagerly/data/database/app_database.dart';
import 'package:tagerly/data/repositories/backend_read_repository.dart';
import 'package:tagerly/data/repositories/expense_posting_contracts.dart';
import 'package:tagerly/data/repositories/expense_posting_repository.dart';
import 'package:tagerly/data/repositories/purchase_posting_contracts.dart';
import 'package:tagerly/data/repositories/purchase_posting_repository.dart';
import 'package:tagerly/data/repositories/report_contracts.dart';
import 'package:tagerly/data/repositories/report_read_repository.dart';
import 'package:tagerly/data/repositories/sale_posting_contracts.dart';
import 'package:tagerly/data/repositories/sale_posting_repository.dart';

void main() {
  test(
    'measures encrypted expense and report reads with query plans',
    () async {
      final directory = await Directory.systemTemp.createTemp(
        'tagerly_phase_3_7_bench_',
      );
      final file = File(p.join(directory.path, 'reports.db'));
      final wal = File('${file.path}-wal');
      final db = AppDatabase.encryptedFile(
        file: file,
        passphrase: 'phase-3-7-benchmark-key',
        runInBackground: false,
      );
      try {
        final health = await db.inspectHealth();
        expect(health.isReady, isTrue, reason: health.errorDetail);
        expect(health.isEncrypted, isTrue);
        expect(health.schemaVersion, 8);
        final masters = BackendReadRepository(db);
        final purchases = PurchasePostingRepository(db);
        final sales = SalePostingRepository(db);
        final expenses = ExpensePostingRepository(db);
        final reports = ReportReadRepository(db);
        final products = <int>[];
        for (var index = 0; index < 20; index++) {
          products.add(
            await masters.createProduct(
              code: 'REPORT-BENCH-$index',
              name: 'Report benchmark $index',
              baseUnitCode: 'piece',
            ),
          );
        }
        final supplier = await masters.createParty(
          code: 'REPORT-BENCH-SUP',
          name: 'Report benchmark supplier',
          kind: 'supplier',
        );
        await masters.createStockLocation(
          code: 'REPORT-BENCH-VAN',
          name: 'Report benchmark van',
          isDefault: true,
        );
        final priceList = await masters.createPriceList(
          code: 'REPORT-BENCH-RETAIL',
          name: 'Report benchmark retail',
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
              operationId: 'report-bench-purchase-$product',
              supplierId: supplier,
              lines: [
                PurchaseLineInput(
                  sourceLineId: 'report-bench-purchase-line-$product',
                  productId: product,
                  unitCode: 'piece',
                  quantity: Quantity.fromWhole(100),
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
            operationId: 'report-bench-funding',
            amount: Money(1000000),
            source: CashFundingSource.ownerCapital,
            businessDate: 20261201,
            effectiveAtEpoch: 100,
            postedAtEpoch: 100,
          ),
        );
        for (var index = 0; index < 35; index++) {
          final product = products[index % products.length];
          await sales.postSale(
            SalePostingCommand(
              operationId: 'report-bench-sale-$index',
              priceListId: priceList,
              lines: [
                SaleLineInput(
                  sourceLineId: 'report-bench-sale-line-$index',
                  productId: product,
                  unitCode: 'piece',
                  quantity: Quantity.fromWhole(2),
                ),
              ],
              paidAmount: const Money(300),
              businessDate: 20261202,
              effectiveAtEpoch: 200 + index,
              postedAtEpoch: 200 + index,
            ),
          );
        }
        final category = (await expenses.listExpenseCategories()).first;
        for (var index = 0; index < 20; index++) {
          await expenses.postExpense(
            ExpensePostingCommand(
              operationId: 'report-bench-expense-$index',
              categoryId: category.id,
              amount: const Money(25),
              businessDate: 20261202,
              effectiveAtEpoch: 300 + index,
              postedAtEpoch: 300 + index,
            ),
          );
        }
        const period = ReportPeriod(
          startBusinessDate: 20261201,
          endBusinessDateExclusive: 20261203,
        );
        for (var index = 0; index < 5; index++) {
          await reports.fetchProfitReport(period);
          await reports.fetchProductProfitPage(period, limit: 20);
          await reports.fetchExpenseHistory(period: period, limit: 20);
        }
        final profitSamples = <int>[];
        final productSamples = <int>[];
        final expenseSamples = <int>[];
        for (var index = 0; index < 30; index++) {
          var stopwatch = Stopwatch()..start();
          await reports.fetchProfitReport(period);
          stopwatch.stop();
          profitSamples.add(stopwatch.elapsedMicroseconds);

          stopwatch = Stopwatch()..start();
          await reports.fetchProductProfitPage(period, limit: 20);
          stopwatch.stop();
          productSamples.add(stopwatch.elapsedMicroseconds);

          stopwatch = Stopwatch()..start();
          await reports.fetchExpenseHistory(period: period, limit: 20);
          stopwatch.stop();
          expenseSamples.add(stopwatch.elapsedMicroseconds);
        }
        final plans = await db
            .customSelect(
              'EXPLAIN QUERY PLAN SELECT business_date FROM financial_daily_summaries '
              'WHERE business_date >= ? AND business_date < ?',
              variables: [
                Variable.withInt(20261201),
                Variable.withInt(20261203),
              ],
            )
            .get();
        await db.customStatement('PRAGMA wal_checkpoint(TRUNCATE);');
        int percentile(List<int> values) {
          values.sort();
          return values[(values.length * 95 ~/ 100).clamp(
            0,
            values.length - 1,
          )];
        }

        // ignore: avoid_print
        print(
          jsonEncode({
            'dataset': '20 products, 20 purchases, 35 sales, 20 expenses',
            'latencyUsP95': {
              'profit': percentile(profitSamples),
              'productProfit': percentile(productSamples),
              'expenseHistory': percentile(expenseSamples),
            },
            'queryPlan': plans.map((row) => row.data).toList(),
            'databaseBytes': file.lengthSync(),
            'walBytesAfterCheckpoint': wal.existsSync() ? wal.lengthSync() : 0,
            'encrypted': health.cipherVersion,
            'schemaVersion': health.schemaVersion,
          }),
        );
      } finally {
        await db.close();
      }
    },
  );
}
