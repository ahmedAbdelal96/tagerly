import 'package:flutter_test/flutter_test.dart';
import 'package:tagerly/core/errors/app_error.dart';
import 'package:tagerly/core/money/money.dart';
import 'package:tagerly/data/database/app_database.dart';
import 'package:tagerly/data/repositories/backend_read_repository.dart';
import 'package:tagerly/data/repositories/purchase_posting_contracts.dart';
import 'package:tagerly/data/repositories/purchase_posting_repository.dart';
import 'package:tagerly/data/repositories/reconciliation_contracts.dart';
import 'package:tagerly/data/repositories/reconciliation_posting_repository.dart';
import 'package:tagerly/data/repositories/reconciliation_read_repository.dart';

void main() {
  late AppDatabase db;
  late BackendReadRepository masters;
  late PurchasePostingRepository purchases;
  late ReconciliationPostingRepository posting;
  late ReconciliationReadRepository reads;
  late int stockedProductId;
  late int zeroProductId;
  late int locationId;

  setUp(() async {
    db = AppDatabase.inMemory();
    masters = BackendReadRepository(db);
    purchases = PurchasePostingRepository(db);
    posting = ReconciliationPostingRepository(db);
    reads = ReconciliationReadRepository(db);
    stockedProductId = await masters.createProduct(
      code: 'REC-STOCK',
      name: 'Stocked product',
      baseUnitCode: 'piece',
    );
    zeroProductId = await masters.createProduct(
      code: 'REC-ZERO',
      name: 'Zero stock product',
      baseUnitCode: 'piece',
    );
    locationId = await masters.createStockLocation(
      code: 'REC-VAN',
      name: 'Reconciliation van',
      isDefault: true,
    );
    final supplierId = await masters.createParty(
      code: 'REC-SUP',
      name: 'Reconciliation supplier',
      kind: 'supplier',
    );
    await purchases.postPurchase(
      PurchasePostingCommand(
        operationId: 'rec-seed',
        supplierId: supplierId,
        locationId: locationId,
        lines: [
          PurchaseLineInput(
            sourceLineId: 'rec-seed-line',
            productId: stockedProductId,
            unitCode: 'piece',
            quantity: Quantity.fromWhole(10),
            unitPrice: const Money(100),
          ),
        ],
        paidAmount: Money.zero,
        businessDate: 20261207,
        effectiveAtEpoch: 1,
        postedAtEpoch: 1,
      ),
    );
  });

  tearDown(() => db.close());

  test('reads positive stock only and searches zero stock inline', () async {
    final positive = await reads.fetchPositiveStockProducts(
      locationId: locationId,
    );
    expect(positive.items.map((item) => item.productId), [stockedProductId]);
    expect(positive.items.single.expectedQuantity, Quantity.fromWhole(10));

    final zero = await reads.searchProductsForInlineAdd(
      locationId: locationId,
      query: 'REC-Z',
    );
    expect(zero.items.map((item) => item.productId), [zeroProductId]);
    expect(zero.items.single.expectedQuantity, Quantity.zero);
    expect(zero.items.single.isExistingPositiveStock, isFalse);
  });

  test(
    'saves a multi-line snapshot without changing stock and preserves blank',
    () async {
      final result = await posting.saveStockReconciliation(
        StockReconciliationCommand(
          operationId: 'rec-save',
          locationId: locationId,
          lines: [
            StockReconciliationLineInput(
              productId: stockedProductId,
              actualQuantity: Quantity.zero,
            ),
            StockReconciliationLineInput(productId: zeroProductId),
          ],
          businessDate: 20261207,
          effectiveAtEpoch: 2,
          postedAtEpoch: 2,
        ),
      );

      expect(result.lines, hasLength(2));
      expect(result.lines.first.varianceQuantity, Quantity.fromWhole(-10));
      expect(result.lines.last.actualQuantity, isNull);
      expect(result.lines.first.requiresPolicyApproval, isTrue);
      final stock =
          await (db.select(db.stockBalances)
                ..where((table) => table.productId.equals(stockedProductId)))
              .getSingle();
      expect(stock.quantityMilli, Quantity.fromWhole(10).milliUnits);
      final stored = await db.select(db.stockReconciliationLines).get();
      expect(stored.map((line) => line.actualQuantityMilli), [0, null]);

      final retry = await posting.saveStockReconciliation(
        StockReconciliationCommand(
          operationId: 'rec-save',
          locationId: locationId,
          lines: [
            StockReconciliationLineInput(
              productId: stockedProductId,
              actualQuantity: Quantity.zero,
            ),
            StockReconciliationLineInput(productId: zeroProductId),
          ],
          businessDate: 20261207,
          effectiveAtEpoch: 2,
          postedAtEpoch: 2,
        ),
      );
      expect(retry.wasExisting, isTrue);
      expect(retry.documentId, result.documentId);
    },
  );

  test(
    'does not post unsupported stock adjustments and protects stale counts',
    () async {
      final shortage = await posting.saveStockReconciliation(
        StockReconciliationCommand(
          operationId: 'rec-shortage',
          locationId: locationId,
          lines: [
            StockReconciliationLineInput(
              productId: stockedProductId,
              actualQuantity: Quantity.fromWhole(9),
            ),
          ],
          businessDate: 20261207,
          effectiveAtEpoch: 2,
          postedAtEpoch: 2,
        ),
      );
      await expectLater(
        () => posting.confirmStockReconciliation(
          StockReconciliationConfirmation(
            operationId: 'rec-shortage-confirm',
            documentId: shortage.documentId,
            postedAtEpoch: 3,
          ),
        ),
        throwsA(
          isA<ReconciliationPolicyFailure>().having(
            (failure) => failure.code,
            'code',
            'stock_shortage_adjustment_policy_gated',
          ),
        ),
      );
      expect(
        (await (db.select(db.stockBalances)
                  ..where((table) => table.productId.equals(stockedProductId)))
                .getSingle())
            .quantityMilli,
        Quantity.fromWhole(10).milliUnits,
      );

      final stale = await posting.saveStockReconciliation(
        StockReconciliationCommand(
          operationId: 'rec-stale',
          locationId: locationId,
          lines: [
            StockReconciliationLineInput(
              productId: stockedProductId,
              actualQuantity: Quantity.fromWhole(10),
            ),
          ],
          businessDate: 20261207,
          effectiveAtEpoch: 4,
          postedAtEpoch: 4,
        ),
      );
      await purchases.postPurchase(
        PurchasePostingCommand(
          operationId: 'rec-stale-change',
          supplierId: await _supplierId(db),
          locationId: locationId,
          lines: [
            PurchaseLineInput(
              sourceLineId: 'rec-stale-change-line',
              productId: stockedProductId,
              unitCode: 'piece',
              quantity: Quantity.one,
              unitPrice: const Money(110),
            ),
          ],
          paidAmount: Money.zero,
          businessDate: 20261207,
          effectiveAtEpoch: 5,
          postedAtEpoch: 5,
        ),
      );
      await expectLater(
        () => posting.confirmStockReconciliation(
          StockReconciliationConfirmation(
            operationId: 'rec-stale-confirm',
            documentId: stale.documentId,
            postedAtEpoch: 6,
          ),
        ),
        throwsA(isA<ReconciliationStaleFailure>()),
      );
    },
  );

  test(
    'cash reconciliation reads current balance and gates nonzero adjustment',
    () async {
      await purchases.postCashFunding(
        CashFundingCommand(
          operationId: 'rec-cash-fund',
          amount: const Money(1000),
          source: CashFundingSource.ownerCapital,
          businessDate: 20261207,
          effectiveAtEpoch: 7,
          postedAtEpoch: 7,
        ),
      );
      final expected = await reads.fetchCashExpected();
      expect(expected.expectedBalance, const Money(1000));
      final saved = await posting.saveCashReconciliation(
        CashReconciliationCommand(
          operationId: 'rec-cash',
          cashboxCode: 'main',
          actualBalance: const Money(900),
          businessDate: 20261207,
          effectiveAtEpoch: 8,
          postedAtEpoch: 8,
        ),
      );
      expect(saved.variance, const Money(-100));
      await expectLater(
        () => posting.confirmCashReconciliation(
          CashReconciliationConfirmation(
            operationId: 'rec-cash-confirm',
            documentId: saved.documentId,
            postedAtEpoch: 9,
          ),
        ),
        throwsA(
          isA<ReconciliationPolicyFailure>().having(
            (failure) => failure.code,
            'code',
            'cash_adjustment_policy_gated',
          ),
        ),
      );
      expect((await db.select(db.cashBalances).getSingle()).balanceMinor, 1000);
    },
  );

  test(
    'confirms a zero-variance snapshot without changing projections',
    () async {
      final saved = await posting.saveStockReconciliation(
        StockReconciliationCommand(
          operationId: 'rec-zero-variance',
          locationId: locationId,
          lines: [
            StockReconciliationLineInput(
              productId: stockedProductId,
              actualQuantity: Quantity.fromWhole(10),
            ),
          ],
          businessDate: 20261207,
          effectiveAtEpoch: 10,
          postedAtEpoch: 10,
        ),
      );
      final confirmed = await posting.confirmStockReconciliation(
        StockReconciliationConfirmation(
          operationId: 'rec-zero-variance-confirm',
          documentId: saved.documentId,
          postedAtEpoch: 11,
        ),
      );
      expect(confirmed.status, 'confirmed');
      expect(
        (await (db.select(db.stockReconciliationLines)
                  ..where((line) => line.documentId.equals(saved.documentId)))
                .getSingle())
            .status,
        'confirmed',
      );
      expect(
        (await (db.select(db.stockBalances)
                  ..where((table) => table.productId.equals(stockedProductId)))
                .getSingle())
            .quantityMilli,
        Quantity.fromWhole(10).milliUnits,
      );

      final surplus = await posting.saveStockReconciliation(
        StockReconciliationCommand(
          operationId: 'rec-surplus',
          locationId: locationId,
          lines: [
            StockReconciliationLineInput(
              productId: stockedProductId,
              actualQuantity: Quantity.fromWhole(11),
            ),
          ],
          businessDate: 20261207,
          effectiveAtEpoch: 12,
          postedAtEpoch: 12,
        ),
      );
      await expectLater(
        () => posting.confirmStockReconciliation(
          StockReconciliationConfirmation(
            operationId: 'rec-surplus-confirm',
            documentId: surplus.documentId,
            postedAtEpoch: 13,
          ),
        ),
        throwsA(isA<ReconciliationPolicyFailure>()),
      );
    },
  );
}

Future<int> _supplierId(AppDatabase db) async {
  final supplier = await (db.select(
    db.catalogParties,
  )..where((table) => table.code.equals('REC-SUP'))).getSingle();
  return supplier.id;
}
