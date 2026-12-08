import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:flutter_test/flutter_test.dart';
import 'package:tagerly/data/database/app_database.dart';
import 'package:tagerly/data/repositories/backend_read_repository.dart';

void main() {
  late AppDatabase db;
  late BackendReadRepository repository;

  setUp(() {
    db = AppDatabase.inMemory();
    repository = BackendReadRepository(db);
  });

  tearDown(() => db.close());

  test(
    'keeps immutable purchase facts and refreshes latest actual price',
    () async {
      final productId = await repository.createProduct(
        code: 'SKU-001',
        name: 'Widget',
        baseUnitCode: 'piece',
        defaultPurchasePriceMinor: 30000,
      );

      expect(
        (await repository.fetchProductPriceSnapshot(productId))!
            .purchasePriceMinor,
        30000,
      );

      await repository.recordPostedPurchasePrice(
        productId: productId,
        sourceOperationId: 'purchase-1',
        sourceLineId: 'purchase-1-line-1',
        unitCode: 'piece',
        currencyCode: 'EGP',
        actualUnitPriceMinor: 40000,
        lineNetAmountMinor: 4000000,
        receivedQuantityMilli: 100000,
        businessDate: 20261201,
        effectiveAtEpoch: 100,
        postingSequence: 1,
        postedAtEpoch: 101,
      );
      await repository.recordPostedPurchasePrice(
        productId: productId,
        sourceOperationId: 'purchase-2',
        sourceLineId: 'purchase-2-line-1',
        unitCode: 'piece',
        currencyCode: 'EGP',
        actualUnitPriceMinor: 50000,
        lineNetAmountMinor: 5000000,
        receivedQuantityMilli: 100000,
        businessDate: 20261202,
        effectiveAtEpoch: 200,
        postingSequence: 1,
        postedAtEpoch: 201,
      );

      var snapshot = (await repository.fetchProductPriceSnapshot(productId))!;
      expect(snapshot.purchasePriceMinor, 50000);
      expect(snapshot.purchasePriceUnitCode, 'piece');

      // A later insert cannot be made the latest merely by insertion order.
      await repository.recordPostedPurchasePrice(
        productId: productId,
        sourceOperationId: 'purchase-backdated',
        sourceLineId: 'purchase-backdated-line-1',
        unitCode: 'piece',
        currencyCode: 'EGP',
        actualUnitPriceMinor: 35000,
        lineNetAmountMinor: 3500000,
        receivedQuantityMilli: 100000,
        businessDate: 20261130,
        effectiveAtEpoch: 150,
        postingSequence: 99,
        postedAtEpoch: 202,
      );
      snapshot = (await repository.fetchProductPriceSnapshot(productId))!;
      expect(snapshot.purchasePriceMinor, 50000);

      final facts = await db.select(db.purchasePriceEvents).get();
      expect(facts, hasLength(3));

      await repository.reversePostedPurchasePrice('purchase-2-line-1', 300);
      snapshot = (await repository.fetchProductPriceSnapshot(productId))!;
      expect(snapshot.purchasePriceMinor, 35000);

      await repository.reversePostedPurchasePrice(
        'purchase-backdated-line-1',
        301,
      );
      await repository.reversePostedPurchasePrice('purchase-1-line-1', 302);
      snapshot = (await repository.fetchProductPriceSnapshot(productId))!;
      expect(snapshot.purchasePriceMinor, 30000);
      expect(await db.select(db.purchasePriceEvents).get(), hasLength(3));
    },
  );

  test('search, balances and history expose backend read models', () async {
    final firstProduct = await repository.createProduct(
      code: 'APL-001',
      name: 'Apple Box',
      baseUnitCode: 'box',
    );
    await repository.createProduct(
      code: 'BAN-001',
      name: 'Banana Box',
      baseUnitCode: 'box',
    );
    await repository.recordPostedPurchasePrice(
      productId: firstProduct,
      sourceOperationId: 'search-price-1',
      sourceLineId: 'search-price-line-1',
      unitCode: 'box',
      currencyCode: 'EGP',
      actualUnitPriceMinor: 125000,
      lineNetAmountMinor: 125000,
      receivedQuantityMilli: 1000,
      businessDate: 20261201,
      effectiveAtEpoch: 100,
      postingSequence: 1,
      postedAtEpoch: 100,
    );

    final products = await repository.searchProducts(query: 'app');
    expect(products, hasLength(1));
    expect(products.single.purchasePriceMinor, 125000);

    final locationId = await db
        .into(db.catalogStockLocations)
        .insert(
          CatalogStockLocationsCompanion.insert(
            code: 'vehicle-1',
            name: 'Vehicle',
          ),
        );
    await db
        .into(db.stockBalances)
        .insert(
          StockBalancesCompanion.insert(
            productId: firstProduct,
            locationId: locationId,
            quantityMilli: 2500,
            carryingCostMinor: 300000,
            sourceSequence: 7,
          ),
        );
    final stock = await repository.fetchStockBalance(
      productId: firstProduct,
      locationId: locationId,
    );
    expect(stock!.quantityMilli, 2500);
    expect(stock.carryingCostMinor, 300000);

    final partyId = await db
        .into(db.catalogParties)
        .insert(
          CatalogPartiesCompanion.insert(
            code: 'customer-1',
            name: 'Customer',
            normalizedName: 'customer',
            kind: 'customer',
            createdAtEpoch: 1,
          ),
        );
    await db
        .into(db.partyBalances)
        .insert(
          PartyBalancesCompanion.insert(
            partyId: Value(partyId),
            receivableMinor: const Value(800000),
            payableMinor: const Value(0),
            creditMinor: const Value(0),
            sourceSequence: 9,
          ),
        );
    expect(
      (await repository.fetchPartyBalance(partyId))!.receivableMinor,
      800000,
    );
    expect(
      (await repository.searchPartiesPage(
        kind: 'customer',
        balanceFilter: 'outstanding',
      )).items.map((party) => party.id),
      contains(partyId),
    );

    for (var i = 1; i <= 5; i++) {
      await db
          .into(db.documentSummaries)
          .insert(
            DocumentSummariesCompanion.insert(
              externalId: 'doc-$i',
              documentType: 'sale',
              businessDate: 20261201,
              effectiveAtEpoch: 100,
              postingSequence: i,
              partyId: Value(partyId),
              totalMinor: i * 100,
              status: 'posted',
            ),
          );
    }
    final page1 = await repository.fetchDocumentHistory(limit: 2);
    final page2 = await repository.fetchDocumentHistory(
      cursor: page1.nextCursor,
      limit: 2,
    );
    final page3 = await repository.fetchDocumentHistory(
      cursor: page2.nextCursor,
      limit: 2,
    );
    expect(page1.items.map((e) => e.postingSequence), [5, 4]);
    expect(page2.items.map((e) => e.postingSequence), [3, 2]);
    expect(page3.items.map((e) => e.postingSequence), [1]);
    expect(page3.hasMore, isFalse);
    expect(
      (await repository.fetchDocumentHistory(query: 'doc-3'))
          .items
          .single
          .externalId,
      'doc-3',
    );
    expect(
      (await repository.fetchDocumentHistory(
        fromBusinessDate: 20261202,
        toBusinessDateInclusive: 20261202,
      )).items,
      isEmpty,
    );
  });

  test('query plans use the intended relational indexes', () async {
    final productId = await repository.createProduct(
      code: 'PLAN-001',
      name: 'Plan Product',
      baseUnitCode: 'piece',
    );
    final searchPlan = await db
        .customSelect(
          'EXPLAIN QUERY PLAN SELECT id FROM catalog_products '
          'WHERE active = 1 AND normalized_name >= ? AND normalized_name < ? '
          'ORDER BY normalized_name ASC, id ASC LIMIT 20',
          variables: [
            Variable.withString('plan'),
            Variable.withString('plan\uFFFF'),
          ],
        )
        .get();
    final pricePlan = await db
        .customSelect(
          'EXPLAIN QUERY PLAN SELECT id FROM purchase_price_events '
          'WHERE product_id = ? AND reversed_at_epoch IS NULL '
          'ORDER BY effective_at_epoch DESC, posting_sequence DESC, id DESC LIMIT 1',
          variables: [Variable.withInt(productId)],
        )
        .get();
    final historyPlan = await db
        .customSelect(
          'EXPLAIN QUERY PLAN SELECT id FROM document_summaries '
          'ORDER BY effective_at_epoch DESC, posting_sequence DESC, id DESC LIMIT 20',
        )
        .get();

    final planText = [
      ...searchPlan,
      ...pricePlan,
      ...historyPlan,
    ].map((row) => row.data.values.join(' ')).join('\n');
    expect(planText, contains('idx_catalog_products_search'));
    expect(planText, contains('idx_purchase_price_product_order'));
    expect(planText, contains('idx_document_history_order'));
  });

  test('database CHECK constraints reject invalid purchase facts', () async {
    final productId = await repository.createProduct(
      code: 'CHECK-001',
      name: 'Checked Product',
      baseUnitCode: 'piece',
    );

    expect(
      () => db
          .into(db.purchasePriceEvents)
          .insert(
            PurchasePriceEventsCompanion.insert(
              productId: productId,
              sourceOperationId: 'check-operation',
              sourceLineId: 'check-line',
              unitCode: 'piece',
              currencyCode: 'EGP',
              actualUnitPriceMinor: -1,
              lineNetAmountMinor: 0,
              receivedQuantityMilli: 1000,
              businessDate: 20261201,
              effectiveAtEpoch: 1,
              postingSequence: 1,
              postedAtEpoch: 1,
            ),
          ),
      throwsA(isA<Exception>()),
    );
  });
}
