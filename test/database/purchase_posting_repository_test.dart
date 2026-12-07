import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:flutter_test/flutter_test.dart';
import 'package:tagerly/core/errors/app_error.dart';
import 'package:tagerly/core/money/money.dart';
import 'package:tagerly/data/database/app_database.dart';
import 'package:tagerly/data/repositories/backend_read_repository.dart';
import 'package:tagerly/data/repositories/purchase_posting_contracts.dart';
import 'package:tagerly/data/repositories/purchase_posting_repository.dart';

void main() {
  late AppDatabase db;
  late BackendReadRepository masters;
  late PurchasePostingRepository posting;
  late int productId;
  late int supplierId;
  late int locationId;

  setUp(() async {
    db = AppDatabase.inMemory();
    masters = BackendReadRepository(db);
    posting = PurchasePostingRepository(db);
    productId = await masters.createProduct(
      code: 'SKU-POST',
      name: 'Posting product',
      baseUnitCode: 'piece',
    );
    await masters.addProductUnit(
      productId: productId,
      unitCode: 'carton',
      conversionNumerator: 12,
      conversionDenominator: 1,
    );
    supplierId = await masters.createParty(
      code: 'SUP-1',
      name: 'Supplier',
      kind: 'supplier',
    );
    locationId = await masters.createStockLocation(
      code: 'VAN-1',
      name: 'Vehicle',
      isDefault: true,
    );
  });

  tearDown(() => db.close());

  test(
    'posts purchase with bonus, discount, cash and latest price separately',
    () async {
      await posting.postCashFunding(
        CashFundingCommand(
          operationId: 'fund-1',
          amount: const Money(5000000),
          source: CashFundingSource.ownerCapital,
          businessDate: 20261207,
          effectiveAtEpoch: 1,
          postedAtEpoch: 1,
        ),
      );
      final result = await posting.postPurchase(
        PurchasePostingCommand(
          operationId: 'purchase-1',
          supplierId: supplierId,
          lines: [
            PurchaseLineInput(
              sourceLineId: 'purchase-1-line-1',
              productId: productId,
              unitCode: 'piece',
              quantity: Quantity.fromWhole(100),
              bonusQuantity: Quantity.fromWhole(3),
              unitPrice: const Money(40000),
            ),
          ],
          discount: const PurchaseDiscount.fixed(Money(70000)),
          paidAmount: const Money(1000000),
          businessDate: 20261207,
          effectiveAtEpoch: 2,
          postedAtEpoch: 2,
        ),
      );

      expect(result.total, const Money(3930000));
      final stock = await (db.select(
        db.stockBalances,
      )..where((t) => t.productId.equals(productId))).getSingle();
      expect(stock.locationId, locationId);
      expect(stock.quantityMilli, 103000);
      expect(stock.carryingCostMinor, 3930000);
      expect(
        (await db.select(db.partyBalances).getSingle()).payableMinor,
        2930000,
      );
      expect(
        (await db.select(db.cashBalances).getSingle()).balanceMinor,
        4000000,
      );
      expect(await db.select(db.purchaseLines).get(), hasLength(1));
      expect(await db.select(db.inventoryMovements).get(), hasLength(1));
      expect(await db.select(db.journalEntries).get(), hasLength(2));
      final journalLines = await db.select(db.journalLines).get();
      expect(
        journalLines.fold(0, (sum, line) => sum + line.debitMinor),
        journalLines.fold(0, (sum, line) => sum + line.creditMinor),
      );
      expect(
        (await masters.fetchProductPriceSnapshot(productId))!
            .latestActualPurchasePrice!
            .actualUnitPriceMinor,
        40000,
      );

      final retry = await posting.postPurchase(
        PurchasePostingCommand(
          operationId: 'purchase-1',
          supplierId: supplierId,
          lines: [
            PurchaseLineInput(
              sourceLineId: 'purchase-1-line-1',
              productId: productId,
              unitCode: 'piece',
              quantity: Quantity.fromWhole(100),
              bonusQuantity: Quantity.fromWhole(3),
              unitPrice: const Money(40000),
            ),
          ],
          discount: const PurchaseDiscount.fixed(Money(70000)),
          paidAmount: const Money(1000000),
          businessDate: 20261207,
          effectiveAtEpoch: 2,
          postedAtEpoch: 2,
        ),
      );
      expect(retry.wasExisting, isTrue);
      expect(retry.documentId, result.documentId);
      expect(await db.select(db.financialDocuments).get(), hasLength(2));

      await expectLater(
        () => posting.postPurchase(
          PurchasePostingCommand(
            operationId: 'purchase-1',
            supplierId: supplierId,
            lines: [
              PurchaseLineInput(
                sourceLineId: 'purchase-1-line-1',
                productId: productId,
                unitCode: 'piece',
                quantity: Quantity.fromWhole(100),
                bonusQuantity: Quantity.fromWhole(3),
                unitPrice: const Money(40000),
              ),
            ],
            discount: const PurchaseDiscount.fixed(Money(70000)),
            paidAmount: const Money(900000),
            businessDate: 20261207,
            effectiveAtEpoch: 2,
            postedAtEpoch: 2,
          ),
        ),
        throwsA(isA<IdempotencyConflictFailure>()),
      );

      await posting.postPurchase(
        PurchasePostingCommand(
          operationId: 'purchase-2',
          supplierId: supplierId,
          lines: [
            PurchaseLineInput(
              sourceLineId: 'purchase-2-line-1',
              productId: productId,
              unitCode: 'piece',
              quantity: Quantity.fromWhole(100),
              unitPrice: const Money(50000),
            ),
          ],
          paidAmount: Money.zero,
          businessDate: 20261208,
          effectiveAtEpoch: 3,
          postedAtEpoch: 3,
        ),
      );
      final historicalLines = await (db.select(
        db.purchaseLines,
      )..orderBy([(t) => OrderingTerm.asc(t.id)])).get();
      expect(historicalLines.first.unitPriceMinor, 40000);
      expect(historicalLines.first.netAmountMinor, 3930000);
      expect(
        (await masters.fetchProductPriceSnapshot(productId))!
            .latestActualPurchasePrice!
            .actualUnitPriceMinor,
        50000,
      );
      final stockAfterSecondPurchase = await (db.select(
        db.stockBalances,
      )..where((t) => t.productId.equals(productId))).getSingle();
      expect(stockAfterSecondPurchase.quantityMilli, 203000);
      expect(stockAfterSecondPurchase.carryingCostMinor, 8930000);
    },
  );

  test(
    'keeps repeated product lines distinct and converts cartons exactly',
    () async {
      final result = await posting.postPurchase(
        PurchasePostingCommand(
          operationId: 'purchase-repeat',
          supplierId: supplierId,
          lines: [
            PurchaseLineInput(
              sourceLineId: 'repeat-1',
              productId: productId,
              unitCode: 'carton',
              quantity: Quantity.fromWhole(2),
              unitPrice: const Money(120000),
            ),
            PurchaseLineInput(
              sourceLineId: 'repeat-2',
              productId: productId,
              unitCode: 'piece',
              quantity: Quantity.fromWhole(3),
              unitPrice: const Money(11000),
            ),
          ],
          paidAmount: Money.zero,
          businessDate: 20261207,
          effectiveAtEpoch: 10,
          postedAtEpoch: 10,
        ),
      );
      expect(result.wasExisting, isFalse);
      expect(await db.select(db.purchasePriceEvents).get(), hasLength(2));
      expect(await db.select(db.purchaseLines).get(), hasLength(2));
      final stock = await db.select(db.stockBalances).getSingle();
      expect(stock.quantityMilli, 27000);
      expect(stock.carryingCostMinor, 273000);
      expect(
        (await masters.fetchProductPriceSnapshot(productId))!
            .latestActualPurchasePrice!
            .sourceLineId,
        'repeat-2',
      );
    },
  );

  test(
    'supplier payment settles debt, creates an advance, and guards cash',
    () async {
      await posting.postCashFunding(
        CashFundingCommand(
          operationId: 'fund-payment',
          amount: const Money(1000000),
          source: CashFundingSource.borrowing,
          businessDate: 20261207,
          effectiveAtEpoch: 1,
          postedAtEpoch: 1,
        ),
      );
      await posting.postPurchase(
        PurchasePostingCommand(
          operationId: 'credit-purchase',
          supplierId: supplierId,
          lines: [
            PurchaseLineInput(
              sourceLineId: 'credit-line',
              productId: productId,
              unitCode: 'piece',
              quantity: Quantity.fromWhole(10),
              unitPrice: const Money(20000),
            ),
          ],
          paidAmount: Money.zero,
          businessDate: 20261207,
          effectiveAtEpoch: 2,
          postedAtEpoch: 2,
        ),
      );
      await posting.postSupplierPayment(
        SupplierPaymentCommand(
          operationId: 'supplier-payment',
          supplierId: supplierId,
          amount: const Money(250000),
          businessDate: 20261207,
          effectiveAtEpoch: 3,
          postedAtEpoch: 3,
        ),
      );
      final balance = await db.select(db.partyBalances).getSingle();
      expect(balance.payableMinor, 0);
      expect(balance.supplierAdvanceMinor, 50000);
      expect(
        (await db.select(db.cashBalances).getSingle()).balanceMinor,
        750000,
      );
      await expectLater(
        () => posting.postSupplierPayment(
          SupplierPaymentCommand(
            operationId: 'too-much',
            supplierId: supplierId,
            amount: const Money(800000),
            businessDate: 20261207,
            effectiveAtEpoch: 4,
            postedAtEpoch: 4,
          ),
        ),
        throwsA(isA<InsufficientCashFailure>()),
      );
      expect(await db.select(db.operationReceipts).get(), hasLength(3));
    },
  );

  test('insufficient cash leaves the whole purchase absent', () async {
    await expectLater(
      () => posting.postPurchase(
        PurchasePostingCommand(
          operationId: 'cash-fail',
          supplierId: supplierId,
          lines: [
            PurchaseLineInput(
              sourceLineId: 'cash-fail-line',
              productId: productId,
              unitCode: 'piece',
              quantity: Quantity.fromWhole(1),
              unitPrice: const Money(100),
            ),
          ],
          paidAmount: const Money(100),
          businessDate: 20261207,
          effectiveAtEpoch: 1,
          postedAtEpoch: 1,
        ),
      ),
      throwsA(isA<InsufficientCashFailure>()),
    );
    expect(await db.select(db.operationReceipts).get(), isEmpty);
    expect(await db.select(db.financialDocuments).get(), isEmpty);
    expect(await db.select(db.purchasePriceEvents).get(), isEmpty);
  });

  test('posting read paths use bounded composite indexes', () async {
    final historyPlan = await db
        .customSelect(
          'EXPLAIN QUERY PLAN SELECT id FROM financial_documents '
          'WHERE supplier_id = ? AND '
          '(effective_at_epoch, posting_sequence, id) < (?, ?, ?) '
          'ORDER BY effective_at_epoch DESC, posting_sequence DESC, id DESC '
          'LIMIT 20',
          variables: [
            Variable.withInt(supplierId),
            Variable.withInt(100),
            Variable.withInt(100),
            Variable.withInt(100),
          ],
        )
        .get();
    final historyText = historyPlan
        .map((row) => row.data.values.join(' '))
        .join('\n');
    expect(historyText, contains('idx_financial_documents_supplier_history'));

    final cashPlan = await db
        .customSelect(
          'EXPLAIN QUERY PLAN SELECT balance_minor FROM cash_balances '
          'WHERE cashbox_code = ?',
          variables: [Variable.withString('main')],
        )
        .get();
    expect(
      cashPlan.map((row) => row.data.values.join(' ')).join('\n'),
      contains('sqlite_autoindex_cash_balances_1'),
    );
  });
}
