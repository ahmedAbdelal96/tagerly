import 'package:flutter_test/flutter_test.dart';
import 'package:drift/drift.dart';
import 'package:tagerly/core/errors/app_error.dart';
import 'package:tagerly/core/money/money.dart';
import 'package:tagerly/data/database/app_database.dart';
import 'package:tagerly/data/repositories/backend_read_repository.dart';
import 'package:tagerly/data/repositories/purchase_posting_contracts.dart';
import 'package:tagerly/data/repositories/purchase_posting_repository.dart';
import 'package:tagerly/data/repositories/sale_posting_contracts.dart';
import 'package:tagerly/data/repositories/sale_posting_repository.dart';
import 'package:tagerly/data/repositories/sales_read_repository.dart';

void main() {
  late AppDatabase db;
  late BackendReadRepository masters;
  late PurchasePostingRepository purchases;
  late SalePostingRepository sales;
  late SalesReadRepository reads;
  late int productId;
  late int customerId;
  late int locationId;
  late int priceListId;

  setUp(() async {
    db = AppDatabase.inMemory();
    masters = BackendReadRepository(db);
    purchases = PurchasePostingRepository(db);
    sales = SalePostingRepository(db);
    reads = SalesReadRepository(db);
    productId = await masters.createProduct(
      code: 'SKU-SALE',
      name: 'Sale product',
      baseUnitCode: 'piece',
    );
    await masters.addProductUnit(
      productId: productId,
      unitCode: 'carton',
      conversionNumerator: 12,
      conversionDenominator: 1,
    );
    customerId = await masters.createParty(
      code: 'CUS-1',
      name: 'Customer',
      kind: 'customer',
    );
    locationId = await masters.createStockLocation(
      code: 'VAN-1',
      name: 'Vehicle',
      isDefault: true,
    );
    priceListId = await masters.createPriceList(
      code: 'retail',
      name: 'Retail',
      kind: 'retail',
      currencyCode: 'EGP',
    );
    await masters.setPriceListEntry(
      priceListId: priceListId,
      productId: productId,
      unitCode: 'piece',
      priceMinor: 60000,
    );
    await masters.setPriceListEntry(
      priceListId: priceListId,
      productId: productId,
      unitCode: 'carton',
      priceMinor: 600000,
    );
  });

  tearDown(() => db.close());

  Future<void> receiveStock({int quantity = 100}) async {
    await purchases.postPurchase(
      PurchasePostingCommand(
        operationId: 'purchase-stock',
        supplierId: await masters.createParty(
          code: 'SUP-1',
          name: 'Supplier',
          kind: 'supplier',
        ),
        lines: [
          PurchaseLineInput(
            sourceLineId: 'purchase-stock-line',
            productId: productId,
            unitCode: 'piece',
            quantity: Quantity.fromWhole(quantity),
            unitPrice: const Money(40000),
          ),
        ],
        paidAmount: Money.zero,
        businessDate: 20261207,
        effectiveAtEpoch: 1,
        postedAtEpoch: 1,
      ),
    );
  }

  SalePostingCommand sale({
    required String operationId,
    required int effectiveAtEpoch,
    int? customer,
    required Money paid,
    SaleDiscount discount = const SaleDiscount.none(),
    String? previewToken,
    Quantity quantity = const Quantity(10000),
    Money? overridePrice,
  }) => SalePostingCommand(
    operationId: operationId,
    customerId: customer,
    priceListId: priceListId,
    lines: [
      SaleLineInput(
        sourceLineId: '$operationId-line',
        productId: productId,
        unitCode: 'piece',
        quantity: quantity,
        priceOverride: overridePrice,
      ),
    ],
    discount: discount,
    paidAmount: paid,
    businessDate: 20261207,
    effectiveAtEpoch: effectiveAtEpoch,
    postedAtEpoch: effectiveAtEpoch,
    previewToken: previewToken,
  );

  test(
    'posts anonymous cash sale with exact MWA COGS and simple totals',
    () async {
      await receiveStock();
      final result = await sales.postSale(
        sale(
          operationId: 'sale-cash',
          effectiveAtEpoch: 2,
          paid: const Money(600000),
          quantity: Quantity.fromWhole(10),
        ),
      );

      expect(result.total, const Money(600000));
      expect(result.costOfGoodsSold, const Money(400000));
      expect(result.grossProfit, const Money(200000));
      expect(result.amountDue, Money.zero);
      expect(await db.select(db.customerEntries).get(), isEmpty);
      final stock = await db.select(db.stockBalances).getSingle();
      expect(stock.locationId, locationId);
      expect(stock.quantityMilli, 90000);
      expect(stock.carryingCostMinor, 3600000);
      expect((await reads.fetchCurrentCash()).balance, const Money(600000));
    },
  );

  test('posts named credit, collection and customer statement without revenue duplication', () async {
    await receiveStock();
    final saleResult = await sales.postSale(
      sale(
        operationId: 'sale-credit',
        effectiveAtEpoch: 2,
        customer: customerId,
        paid: const Money(100000),
        quantity: Quantity.fromWhole(10),
      ),
    );
    expect(saleResult.amountDue, const Money(500000));
    final collection = await sales.postCustomerCollection(
      CustomerCollectionCommand(
        operationId: 'collection-1',
        customerId: customerId,
        amount: const Money(200000),
        businessDate: 20261207,
        effectiveAtEpoch: 3,
        postedAtEpoch: 3,
      ),
    );
    expect(collection.amountApplied, const Money(200000));
    expect(collection.customerCredit, Money.zero);
    final account = await reads.fetchCustomerAccount(customerId);
    expect(account!.amountOwed, const Money(300000));
    final statement = await reads.fetchCustomerStatement(
      customerId: customerId,
      limit: 1,
    );
    expect(statement.items, hasLength(1));
    expect(statement.items.single.kind, 'customer_collection');
    expect(statement.items.single.amountOwedAfter, const Money(300000));
    expect(statement.hasMore, isTrue);
    final totals = await reads.fetchSalesTotals();
    expect(totals.sales, const Money(600000));
    expect(totals.collected, const Money(100000));
    expect(totals.grossProfit, const Money(200000));
    expect(
      (await db.select(db.journalLines).get()).fold(
        0,
        (sum, row) => sum + row.debitMinor,
      ),
      (await db.select(db.journalLines).get()).fold(
        0,
        (sum, row) => sum + row.creditMinor,
      ),
    );
    expect(saleResult.documentId, isNot(collection.documentId));
  });

  test(
    'supports tier conversion, discount, override, preview and retry safety',
    () async {
      await receiveStock(quantity: 20);
      final preview = await sales.previewSale(
        sale(
          operationId: 'sale-preview',
          effectiveAtEpoch: 2,
          customer: customerId,
          paid: const Money(100000),
          quantity: Quantity.fromWhole(2),
          discount: const SaleDiscount.fixed(Money(10000)),
          overridePrice: const Money(70000),
        ),
      );
      expect(preview.total, const Money(130000));
      final result = await sales.postSale(
        sale(
          operationId: 'sale-preview',
          effectiveAtEpoch: 2,
          customer: customerId,
          paid: const Money(100000),
          quantity: Quantity.fromWhole(2),
          discount: const SaleDiscount.fixed(Money(10000)),
          overridePrice: const Money(70000),
          previewToken: preview.token,
        ),
      );
      expect(result.total, const Money(130000));
      final retry = await sales.postSale(
        sale(
          operationId: 'sale-preview',
          effectiveAtEpoch: 2,
          customer: customerId,
          paid: const Money(100000),
          quantity: Quantity.fromWhole(2),
          discount: const SaleDiscount.fixed(Money(10000)),
          overridePrice: const Money(70000),
          previewToken: preview.token,
        ),
      );
      expect(retry.wasExisting, isTrue);
      expect(await db.select(db.financialDocuments).get(), hasLength(2));
    },
  );

  test('rejects stale preview, missing price, oversell and anonymous credit atomically', () async {
    await receiveStock();
    final missingPriceProduct = await masters.createProduct(
      code: 'SKU-NO-PRICE',
      name: 'No price product',
      baseUnitCode: 'piece',
    );
    await expectLater(
      () => sales.postSale(
        SalePostingCommand(
          operationId: 'missing-price',
          priceListId: priceListId,
          lines: [
            SaleLineInput(
              sourceLineId: 'missing-price-line',
              productId: missingPriceProduct,
              unitCode: 'piece',
              quantity: Quantity.one,
            ),
          ],
          paidAmount: const Money(100000),
          businessDate: 20261207,
          effectiveAtEpoch: 2,
          postedAtEpoch: 2,
        ),
      ),
      throwsA(
        isA<ValidationFailure>().having(
          (failure) => failure.code,
          'code',
          'sale_price_missing',
        ),
      ),
    );
    final preview = await sales.previewSale(
      sale(
        operationId: 'stale',
        effectiveAtEpoch: 2,
        paid: const Money(600000),
        quantity: Quantity.fromWhole(10),
      ),
    );
    await sales.postSale(
      sale(
        operationId: 'other',
        effectiveAtEpoch: 2,
        paid: const Money(600000),
        quantity: Quantity.fromWhole(10),
      ),
    );
    await expectLater(
      () => sales.postSale(
        sale(
          operationId: 'stale',
          effectiveAtEpoch: 3,
          paid: const Money(600000),
          quantity: Quantity.fromWhole(10),
          previewToken: preview.token,
        ),
      ),
      throwsA(isA<StaleSalePreviewFailure>()),
    );
    await expectLater(
      () => sales.postSale(
        sale(
          operationId: 'over',
          effectiveAtEpoch: 4,
          paid: const Money(7000000),
          quantity: Quantity.fromWhole(100),
        ),
      ),
      throwsA(isA<InsufficientStockFailure>()),
    );
    await expectLater(
      () => sales.postSale(
        sale(
          operationId: 'anonymous-credit',
          effectiveAtEpoch: 4,
          paid: const Money(100000),
          quantity: Quantity.fromWhole(1),
        ),
      ),
      throwsA(isA<ValidationFailure>()),
    );
    expect(await db.select(db.saleLines).get(), hasLength(1));
  });

  test('customer collection overpayment is a credit, not revenue', () async {
    await receiveStock();
    await sales.postSale(
      sale(
        operationId: 'sale-debt',
        effectiveAtEpoch: 2,
        customer: customerId,
        paid: Money.zero,
        quantity: Quantity.fromWhole(1),
      ),
    );
    final result = await sales.postCustomerCollection(
      CustomerCollectionCommand(
        operationId: 'collection-over',
        customerId: customerId,
        amount: const Money(1000000),
        businessDate: 20261207,
        effectiveAtEpoch: 3,
        postedAtEpoch: 3,
      ),
    );
    expect(result.amountApplied, const Money(60000));
    expect(result.customerCredit, const Money(940000));
    final account = await reads.fetchCustomerAccount(customerId);
    expect(account!.amountOwed, Money.zero);
    expect(account.credit, const Money(940000));
    expect(
      (await db.select(db.saleLines).get()).single.costOfGoodsSoldMinor,
      40000,
    );
  });

  test('explicit customer credit usage reduces credit without a second cash receipt', () async {
    await receiveStock();
    await sales.postSale(
      sale(
        operationId: 'sale-first-credit',
        effectiveAtEpoch: 2,
        customer: customerId,
        paid: Money.zero,
        quantity: Quantity.fromWhole(1),
      ),
    );
    await sales.postCustomerCollection(
      CustomerCollectionCommand(
        operationId: 'collection-credit',
        customerId: customerId,
        amount: const Money(100000),
        businessDate: 20261207,
        effectiveAtEpoch: 3,
        postedAtEpoch: 3,
      ),
    );
    final before = await reads.fetchCurrentCash();
    final result = await sales.postSale(
      SalePostingCommand(
        operationId: 'sale-use-credit',
        customerId: customerId,
        priceListId: priceListId,
        customerCreditApplied: const Money(40000),
        lines: [
          SaleLineInput(
            sourceLineId: 'sale-use-credit-line',
            productId: productId,
            unitCode: 'piece',
            quantity: Quantity.fromWhole(1),
          ),
        ],
        paidAmount: const Money(20000),
        businessDate: 20261207,
        effectiveAtEpoch: 4,
        postedAtEpoch: 4,
      ),
    );
    expect(result.amountDue, Money.zero);
    expect(
      (await reads.fetchCurrentCash()).balance,
      before.balance + const Money(20000),
    );
    final account = await reads.fetchCustomerAccount(customerId);
    expect(account!.credit, Money.zero);
  });

  test(
    'customer statement and sale picker use bounded indexed access paths',
    () async {
      final statementPlan = await db
          .customSelect(
            '''EXPLAIN QUERY PLAN
             SELECT id FROM customer_entries
             WHERE party_id = ?
               AND (effective_at_epoch, posting_sequence, id) < (?, ?, ?)
             ORDER BY effective_at_epoch DESC, posting_sequence DESC, id DESC
             LIMIT 20''',
            variables: [
              Variable.withInt(customerId),
              Variable.withInt(999),
              Variable.withInt(999),
              Variable.withInt(999),
            ],
            readsFrom: {db.customerEntries},
          )
          .get();
      final pickerPlan = await db
          .customSelect(
            '''EXPLAIN QUERY PLAN
             SELECT p.id
             FROM catalog_products p
             JOIN product_units u ON u.product_id = p.id AND u.active = 1
             JOIN price_list_entries e
               ON e.product_id = p.id AND e.unit_code = u.unit_code
              AND e.price_list_id = ? AND e.active = 1
             LEFT JOIN stock_balances s
               ON s.product_id = p.id AND s.location_id = ?
             WHERE p.active = 1
             LIMIT 20''',
            variables: [
              Variable.withInt(priceListId),
              Variable.withInt(locationId),
            ],
            readsFrom: {
              db.catalogProducts,
              db.productUnits,
              db.priceListEntries,
              db.stockBalances,
            },
          )
          .get();
      final statementDetails = statementPlan
          .map((row) => row.data.toString())
          .join(' ');
      final pickerDetails = pickerPlan
          .map((row) => row.data.toString())
          .join(' ');
      expect(statementDetails, contains('idx_customer_entries_party_history'));
      expect(pickerDetails, isNot(contains('SCAN catalog_products')));
    },
  );

  test(
    'concurrent sale attempts cannot oversell the shared stock projection',
    () async {
      await receiveStock(quantity: 1);
      final commands = [
        sale(
          operationId: 'concurrent-a',
          effectiveAtEpoch: 2,
          paid: const Money(60000),
          quantity: Quantity.one,
        ),
        sale(
          operationId: 'concurrent-b',
          effectiveAtEpoch: 2,
          paid: const Money(60000),
          quantity: Quantity.one,
        ),
      ];
      final results = await Future.wait(
        commands.map((command) async {
          try {
            await sales.postSale(command);
            return 'posted';
          } on InsufficientStockFailure {
            return 'rejected';
          }
        }),
      );
      expect(results.where((result) => result == 'posted'), hasLength(1));
      expect(results.where((result) => result == 'rejected'), hasLength(1));
      expect(await db.select(db.saleLines).get(), hasLength(1));
    },
  );
}
