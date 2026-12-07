import 'package:flutter_test/flutter_test.dart';
import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:tagerly/core/errors/app_error.dart';
import 'package:tagerly/core/money/money.dart';
import 'package:tagerly/data/database/app_database.dart';
import 'package:tagerly/data/database/app_database.dart' as database;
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
      expect(result.lines.first.status, 'shortage');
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
    'posts multi-line shortages at the captured MWA cost atomically',
    () async {
      final secondProductId = await masters.createProduct(
        code: 'REC-STOCK-2',
        name: 'Second stocked product',
        baseUnitCode: 'piece',
      );
      await purchases.postPurchase(
        PurchasePostingCommand(
          operationId: 'rec-seed-2',
          supplierId: await _supplierId(db),
          locationId: locationId,
          lines: [
            PurchaseLineInput(
              sourceLineId: 'rec-seed-line-2',
              productId: secondProductId,
              unitCode: 'piece',
              quantity: Quantity.fromWhole(5),
              unitPrice: const Money(200),
            ),
          ],
          paidAmount: Money.zero,
          businessDate: 20261207,
          effectiveAtEpoch: 2,
          postedAtEpoch: 2,
        ),
      );
      final shortage = await posting.saveStockReconciliation(
        StockReconciliationCommand(
          operationId: 'rec-shortage',
          locationId: locationId,
          lines: [
            StockReconciliationLineInput(
              productId: stockedProductId,
              actualQuantity: Quantity.fromWhole(9),
            ),
            StockReconciliationLineInput(
              productId: secondProductId,
              actualQuantity: Quantity.fromWhole(3),
            ),
          ],
          businessDate: 20261207,
          effectiveAtEpoch: 2,
          postedAtEpoch: 2,
        ),
      );
      await masters.recordPostedPurchasePrice(
        productId: stockedProductId,
        sourceOperationId: 'rec-later-price',
        sourceLineId: 'rec-later-price-line',
        unitCode: 'piece',
        currencyCode: 'EGP',
        actualUnitPriceMinor: 999,
        lineNetAmountMinor: 999,
        receivedQuantityMilli: Quantity.one.milliUnits,
        businessDate: 20261207,
        effectiveAtEpoch: 2,
        postingSequence: 20,
        postedAtEpoch: 20,
      );
      final confirmed = await posting.confirmStockReconciliation(
        StockReconciliationConfirmation(
          operationId: 'rec-shortage-confirm',
          documentId: shortage.documentId,
          postedAtEpoch: 3,
        ),
      );
      expect(confirmed.status, 'adjusted');
      expect(
        (await (db.select(db.stockBalances)
                  ..where((table) => table.productId.equals(stockedProductId)))
                .getSingle())
            .quantityMilli,
        Quantity.fromWhole(9).milliUnits,
      );
      expect(
        (await (db.select(db.stockBalances)
                  ..where((table) => table.productId.equals(secondProductId)))
                .getSingle())
            .quantityMilli,
        Quantity.fromWhole(3).milliUnits,
      );
      final storedLines = await db.select(db.stockReconciliationLines).get();
      expect(
        storedLines,
        everyElement(
          predicate<database.StockReconciliationLine>(
            (line) => line.status == 'adjusted',
          ),
        ),
      );
      expect(storedLines.map((line) => line.valuationCostMinor), [100, 400]);
      expect(
        (await db.select(db.journalLines).get()).where(
          (line) => line.accountRole == 'stock_shortage_expense',
        ),
        hasLength(2),
      );
      expect(
        (await db.select(db.inventoryMovements).get()).where(
          (movement) => movement.stockReconciliationLineId != null,
        ),
        hasLength(2),
      );
      final adjustmentDocumentId = storedLines.first.adjustmentDocumentId;
      expect(adjustmentDocumentId, isNotNull);
      expect(
        (await db.select(db.journalEntries).get()).where(
          (entry) => entry.documentId == adjustmentDocumentId,
        ),
        hasLength(1),
      );
      final retry = await posting.confirmStockReconciliation(
        StockReconciliationConfirmation(
          operationId: 'rec-shortage-confirm',
          documentId: shortage.documentId,
          postedAtEpoch: 3,
        ),
      );
      expect(retry.wasExisting, isTrue);
      await expectLater(
        () => posting.confirmStockReconciliation(
          StockReconciliationConfirmation(
            operationId: 'rec-shortage-confirm',
            documentId: shortage.documentId,
            postedAtEpoch: 33,
          ),
        ),
        throwsA(isA<IdempotencyConflictFailure>()),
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
    'blocks a surplus without a reliable acquisition cost and writes nothing',
    () async {
      final unpricedProductId = await masters.createProduct(
        code: 'REC-UNPRICED',
        name: 'Unpriced product',
        baseUnitCode: 'piece',
      );
      final saved = await posting.saveStockReconciliation(
        StockReconciliationCommand(
          operationId: 'rec-unpriced-surplus',
          locationId: locationId,
          lines: [
            StockReconciliationLineInput(
              productId: stockedProductId,
              actualQuantity: Quantity.fromWhole(9),
            ),
            StockReconciliationLineInput(
              productId: unpricedProductId,
              actualQuantity: Quantity.one,
            ),
          ],
          businessDate: 20261207,
          effectiveAtEpoch: 20,
          postedAtEpoch: 20,
        ),
      );
      expect(saved.canConfirm, isFalse);
      expect(saved.confirmationBlockedReason, 'stock_surplus_cost_unavailable');
      await expectLater(
        () => posting.confirmStockReconciliation(
          StockReconciliationConfirmation(
            operationId: 'rec-unpriced-surplus-confirm',
            documentId: saved.documentId,
            postedAtEpoch: 21,
          ),
        ),
        throwsA(
          isA<ReconciliationPolicyFailure>().having(
            (failure) => failure.code,
            'code',
            'stock_surplus_cost_unavailable',
          ),
        ),
      );
      expect(
        (await db.select(db.inventoryMovements).get()).where(
          (movement) => movement.stockReconciliationLineId != null,
        ),
        isEmpty,
      );
      expect(
        (await db.select(db.financialDocuments).get()).where(
          (document) => document.documentType == 'stock_adjustment',
        ),
        isEmpty,
      );
      final stored = await (db.select(
        db.stockReconciliationLines,
      )..where((line) => line.documentId.equals(saved.documentId))).get();
      expect(stored, hasLength(2));
      expect(
        stored,
        everyElement(
          predicate<database.StockReconciliationLine>(
            (line) =>
                line.status == 'counted' && line.adjustmentDocumentId == null,
          ),
        ),
      );
    },
  );

  test(
    'fails closed when a shortage has no proven MWA source snapshot',
    () async {
      await (db.update(db.stockBalances)
            ..where((row) => row.productId.equals(stockedProductId)))
          .write(const StockBalancesCompanion(sourceSequence: Value(0)));
      final saved = await posting.saveStockReconciliation(
        StockReconciliationCommand(
          operationId: 'rec-missing-mwa',
          locationId: locationId,
          lines: [
            StockReconciliationLineInput(
              productId: stockedProductId,
              actualQuantity: Quantity.fromWhole(9),
            ),
          ],
          businessDate: 20261207,
          effectiveAtEpoch: 25,
          postedAtEpoch: 25,
        ),
      );
      expect(saved.canConfirm, isFalse);
      expect(
        saved.confirmationBlockedReason,
        'stock_shortage_cost_unavailable',
      );
      await expectLater(
        () => posting.confirmStockReconciliation(
          StockReconciliationConfirmation(
            operationId: 'rec-missing-mwa-confirm',
            documentId: saved.documentId,
            postedAtEpoch: 26,
          ),
        ),
        throwsA(isA<ReconciliationPolicyFailure>()),
      );
      expect(
        (await db.select(db.inventoryMovements).get()).where(
          (movement) => movement.stockReconciliationLineId != null,
        ),
        isEmpty,
      );
    },
  );

  test('concurrent confirmations post one adjustment only', () async {
    final saved = await posting.saveStockReconciliation(
      StockReconciliationCommand(
        operationId: 'rec-concurrent',
        locationId: locationId,
        lines: [
          StockReconciliationLineInput(
            productId: stockedProductId,
            actualQuantity: Quantity.fromWhole(9),
          ),
        ],
        businessDate: 20261207,
        effectiveAtEpoch: 27,
        postedAtEpoch: 27,
      ),
    );
    final outcomes = await Future.wait<Object>([
      _capture(
        () => posting.confirmStockReconciliation(
          StockReconciliationConfirmation(
            operationId: 'rec-concurrent-a',
            documentId: saved.documentId,
            postedAtEpoch: 28,
          ),
        ),
      ),
      _capture(
        () => posting.confirmStockReconciliation(
          StockReconciliationConfirmation(
            operationId: 'rec-concurrent-b',
            documentId: saved.documentId,
            postedAtEpoch: 29,
          ),
        ),
      ),
    ]);
    expect(outcomes.whereType<StockReconciliationResult>(), hasLength(1));
    expect(outcomes.whereType<ValidationFailure>(), hasLength(1));
    expect(
      (await db.select(db.inventoryMovements).get()).where(
        (movement) => movement.stockReconciliationLineId != null,
      ),
      hasLength(1),
    );
    expect(await db.select(db.journalEntries).get(), hasLength(2));
  });

  test(
    'rejects a cash confirmation when its expected balance is stale',
    () async {
      final saved = await posting.saveCashReconciliation(
        CashReconciliationCommand(
          operationId: 'rec-cash-stale',
          cashboxCode: 'main',
          actualBalance: Money.zero,
          businessDate: 20261207,
          effectiveAtEpoch: 22,
          postedAtEpoch: 22,
        ),
      );
      await purchases.postCashFunding(
        CashFundingCommand(
          operationId: 'rec-cash-stale-funding',
          amount: const Money(1),
          source: CashFundingSource.ownerCapital,
          businessDate: 20261207,
          effectiveAtEpoch: 23,
          postedAtEpoch: 23,
        ),
      );
      await expectLater(
        () => posting.confirmCashReconciliation(
          CashReconciliationConfirmation(
            operationId: 'rec-cash-stale-confirm',
            documentId: saved.documentId,
            postedAtEpoch: 24,
          ),
        ),
        throwsA(isA<ReconciliationStaleFailure>()),
      );
      final stored = await (db.select(
        db.cashReconciliations,
      )..where((row) => row.documentId.equals(saved.documentId))).getSingle();
      expect(stored.status, 'review');
      expect(
        (await db.select(db.financialDocuments).get()).where(
          (document) => document.documentType == 'cash_adjustment',
        ),
        isEmpty,
      );
    },
  );

  test(
    'posts cash shortage and surplus as dedicated variance movements',
    () async {
      final supplierEntryCount =
          (await db.select(db.supplierEntries).get()).length;
      final customerEntryCount =
          (await db.select(db.customerEntries).get()).length;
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
      final shortage = await posting.confirmCashReconciliation(
        CashReconciliationConfirmation(
          operationId: 'rec-cash-confirm',
          documentId: saved.documentId,
          postedAtEpoch: 9,
        ),
      );
      expect(shortage.status, 'adjusted');
      expect((await db.select(db.cashBalances).getSingle()).balanceMinor, 900);
      expect(
        (await db.select(db.cashEntries).get()).where(
          (entry) => entry.entryKind == 'cash_reconciliation_shortage',
        ),
        hasLength(1),
      );
      expect(
        (await db.select(db.journalLines).get()).where(
          (line) => line.accountRole == 'cash_shortage_variance',
        ),
        hasLength(1),
      );
      final surplusSaved = await posting.saveCashReconciliation(
        CashReconciliationCommand(
          operationId: 'rec-cash-surplus',
          cashboxCode: 'main',
          actualBalance: const Money(1000),
          businessDate: 20261207,
          effectiveAtEpoch: 10,
          postedAtEpoch: 10,
        ),
      );
      final surplus = await posting.confirmCashReconciliation(
        CashReconciliationConfirmation(
          operationId: 'rec-cash-surplus-confirm',
          documentId: surplusSaved.documentId,
          postedAtEpoch: 11,
        ),
      );
      expect(surplus.status, 'adjusted');
      expect((await db.select(db.cashBalances).getSingle()).balanceMinor, 1000);
      expect(
        (await db.select(db.cashEntries).get()).where(
          (entry) => entry.entryKind == 'cash_reconciliation_surplus',
        ),
        hasLength(1),
      );
      expect(
        (await db.select(db.journalLines).get()).where(
          (line) => line.accountRole == 'cash_surplus_variance',
        ),
        hasLength(1),
      );
      expect(
        await db.select(db.supplierEntries).get(),
        hasLength(supplierEntryCount),
      );
      expect(
        await db.select(db.customerEntries).get(),
        hasLength(customerEntryCount),
      );
      expect(
        (await db.select(db.financialDocuments).get()).where(
          (document) =>
              document.documentType == 'sale' ||
              document.documentType == 'customer_collection',
        ),
        isEmpty,
      );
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

      await masters.recordPostedPurchasePrice(
        productId: stockedProductId,
        sourceOperationId: 'rec-gift-price',
        sourceLineId: 'rec-gift-price-line',
        unitCode: 'piece',
        currencyCode: 'EGP',
        actualUnitPriceMinor: 999,
        lineNetAmountMinor: 0,
        receivedQuantityMilli: Quantity.fromWhole(1).milliUnits,
        businessDate: 20261207,
        effectiveAtEpoch: 12,
        postingSequence: 12,
        postedAtEpoch: 12,
        isCommercial: false,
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
          effectiveAtEpoch: 13,
          postedAtEpoch: 13,
        ),
      );
      final confirmedSurplus = await posting.confirmStockReconciliation(
        StockReconciliationConfirmation(
          operationId: 'rec-surplus-confirm',
          documentId: surplus.documentId,
          postedAtEpoch: 14,
        ),
      );
      expect(confirmedSurplus.status, 'adjusted');
      final surplusLine = (await db.select(db.stockReconciliationLines).get())
          .singleWhere((line) => line.documentId == surplus.documentId);
      expect(surplusLine.valuationSource, 'purchase_net_cost');
      expect(surplusLine.valuationCostMinor, 100);
      expect(
        (await (db.select(db.stockBalances)
                  ..where((table) => table.productId.equals(stockedProductId)))
                .getSingle())
            .carryingCostMinor,
        1100,
      );

      await masters.recordPostedPurchasePrice(
        productId: zeroProductId,
        sourceOperationId: 'rec-fallback-price',
        sourceLineId: 'rec-fallback-price-line',
        unitCode: 'piece',
        currencyCode: 'EGP',
        actualUnitPriceMinor: 50,
        lineNetAmountMinor: 0,
        receivedQuantityMilli: Quantity.fromWhole(1).milliUnits,
        businessDate: 20261207,
        effectiveAtEpoch: 15,
        postingSequence: 15,
        postedAtEpoch: 15,
      );
      final fallback = await posting.saveStockReconciliation(
        StockReconciliationCommand(
          operationId: 'rec-fallback-surplus',
          locationId: locationId,
          lines: [
            StockReconciliationLineInput(
              productId: zeroProductId,
              actualQuantity: Quantity.fromWhole(2),
            ),
          ],
          businessDate: 20261207,
          effectiveAtEpoch: 16,
          postedAtEpoch: 16,
        ),
      );
      await posting.confirmStockReconciliation(
        StockReconciliationConfirmation(
          operationId: 'rec-fallback-surplus-confirm',
          documentId: fallback.documentId,
          postedAtEpoch: 17,
        ),
      );
      final fallbackLine = (await db.select(db.stockReconciliationLines).get())
          .singleWhere((line) => line.documentId == fallback.documentId);
      expect(fallbackLine.valuationSource, 'latest_commercial_purchase_price');
      expect(fallbackLine.valuationCostMinor, 100);
    },
  );
}

Future<Object> _capture(Future<Object> Function() operation) async {
  try {
    return await operation();
  } catch (error) {
    return error;
  }
}

Future<int> _supplierId(AppDatabase db) async {
  final supplier = await (db.select(
    db.catalogParties,
  )..where((table) => table.code.equals('REC-SUP'))).getSingle();
  return supplier.id;
}
