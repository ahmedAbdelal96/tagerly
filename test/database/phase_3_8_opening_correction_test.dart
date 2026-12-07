import 'package:flutter_test/flutter_test.dart';
import 'package:tagerly/core/errors/app_error.dart';
import 'package:tagerly/core/money/money.dart';
import 'package:tagerly/data/database/app_database.dart';
import 'package:tagerly/data/repositories/backend_read_repository.dart';
import 'package:tagerly/data/repositories/correction_contracts.dart';
import 'package:tagerly/data/repositories/correction_repository.dart';
import 'package:tagerly/data/repositories/opening_balance_contracts.dart';
import 'package:tagerly/data/repositories/opening_balance_repository.dart';
import 'package:tagerly/data/repositories/purchase_posting_contracts.dart';
import 'package:tagerly/data/repositories/purchase_posting_repository.dart';
import 'package:tagerly/data/repositories/report_projection_repository.dart';
import 'package:tagerly/data/repositories/report_contracts.dart';
import 'package:tagerly/data/repositories/report_read_repository.dart';
import 'package:tagerly/data/repositories/sale_posting_contracts.dart';
import 'package:tagerly/data/repositories/sale_posting_repository.dart';

void main() {
  late AppDatabase db;
  late BackendReadRepository masters;
  late OpeningBalanceRepository openings;
  late CorrectionRepository corrections;
  late PurchasePostingRepository purchases;
  late SalePostingRepository sales;
  late ReportReadRepository reports;
  late int productId;
  late int customerId;
  late int supplierId;
  late int priceListId;

  setUp(() async {
    db = AppDatabase.inMemory();
    masters = BackendReadRepository(db);
    openings = OpeningBalanceRepository(db);
    corrections = CorrectionRepository(db);
    purchases = PurchasePostingRepository(db);
    sales = SalePostingRepository(db);
    reports = ReportReadRepository(db);
    productId = await masters.createProduct(
      code: 'OPEN-1',
      name: 'Opening product',
      baseUnitCode: 'piece',
    );
    customerId = await masters.createParty(
      code: 'OPEN-C',
      name: 'Opening customer',
      kind: 'customer',
    );
    supplierId = await masters.createParty(
      code: 'OPEN-S',
      name: 'Opening supplier',
      kind: 'supplier',
    );
    await masters.createStockLocation(
      code: 'OPEN-VAN',
      name: 'Opening van',
      isDefault: true,
    );
    priceListId = await masters.createPriceList(
      code: 'OPEN-RETAIL',
      name: 'Opening retail',
      kind: 'retail',
      currencyCode: 'EGP',
    );
    await masters.setPriceListEntry(
      priceListId: priceListId,
      productId: productId,
      unitCode: 'piece',
      priceMinor: 60,
    );
  });

  tearDown(() => db.close());

  test(
    'posts simple opening balances without creating trading activity',
    () async {
      final cash = await openings.postCash(
        const OpeningCashCommand(
          operationId: 'opening-cash',
          amount: Money(10000),
          businessDate: 20261201,
          effectiveAtEpoch: 1,
          postedAtEpoch: 1,
        ),
      );
      final stock = await openings.postStock(
        OpeningStockCommand(
          operationId: 'opening-stock',
          lines: [
            OpeningStockLineInput(
              sourceLineId: 'opening-stock-line',
              productId: productId,
              unitCode: 'piece',
              quantity: Quantity.fromWhole(100),
              unitCost: const Money(40),
            ),
          ],
          businessDate: 20261201,
          effectiveAtEpoch: 2,
          postedAtEpoch: 2,
        ),
      );
      await openings.postParty(
        OpeningPartyCommand(
          operationId: 'opening-customer',
          partyId: customerId,
          direction: OpeningPartyDirection.customerReceivable,
          amount: Money(1500),
          businessDate: 20261201,
          effectiveAtEpoch: 3,
          postedAtEpoch: 3,
        ),
      );
      await openings.postParty(
        OpeningPartyCommand(
          operationId: 'opening-supplier',
          partyId: supplierId,
          direction: OpeningPartyDirection.supplierPayable,
          amount: const Money(800),
          businessDate: 20261201,
          effectiveAtEpoch: 4,
          postedAtEpoch: 4,
        ),
      );

      expect(cash.documentId, isNotNull);
      expect(stock.documentId, isNotNull);
      final cashBalance = await (db.select(
        db.cashBalances,
      )..where((t) => t.cashboxCode.equals('main'))).getSingle();
      expect(cashBalance.balanceMinor, 10000);
      final stockBalance = await (db.select(
        db.stockBalances,
      )..where((t) => t.productId.equals(productId))).getSingle();
      expect(stockBalance.quantityMilli, 100000);
      expect(stockBalance.carryingCostMinor, 4000);
      expect(await db.select(db.purchasePriceEvents).get(), isEmpty);
      final daily = await reports.fetchProfitReport(
        const ReportPeriod(
          startBusinessDate: 20261201,
          endBusinessDateExclusive: 20261202,
        ),
      );
      expect(daily.grossSales, Money.zero);
      expect(daily.netCogs, Money.zero);
      expect(daily.netProfit, Money.zero);
    },
  );

  test('replaces a sale atomically and preserves original history', () async {
    await purchases.postCashFunding(
      const CashFundingCommand(
        operationId: 'funding',
        amount: Money(10000),
        source: CashFundingSource.ownerCapital,
        businessDate: 20261201,
        effectiveAtEpoch: 1,
        postedAtEpoch: 1,
      ),
    );
    await purchases.postPurchase(
      PurchasePostingCommand(
        operationId: 'purchase',
        supplierId: supplierId,
        lines: [
          PurchaseLineInput(
            sourceLineId: 'purchase-line',
            productId: productId,
            unitCode: 'piece',
            quantity: Quantity.fromWhole(100),
            unitPrice: const Money(40),
          ),
        ],
        paidAmount: const Money(4000),
        businessDate: 20261201,
        effectiveAtEpoch: 2,
        postedAtEpoch: 2,
      ),
    );
    final original = await sales.postSale(
      SalePostingCommand(
        operationId: 'sale-original',
        priceListId: priceListId,
        lines: [
          SaleLineInput(
            sourceLineId: 'sale-original-line',
            productId: productId,
            unitCode: 'piece',
            quantity: Quantity.fromWhole(20),
          ),
        ],
        paidAmount: const Money(1200),
        businessDate: 20261201,
        effectiveAtEpoch: 3,
        postedAtEpoch: 3,
      ),
    );
    final result = await corrections.replaceSale(
      SaleReplacementCommand(
        CorrectionCommand(
          operationId: 'sale-correction',
          originalDocumentId: original.documentId,
          businessDate: 20261201,
          effectiveAtEpoch: 4,
          postedAtEpoch: 4,
          reason: 'wrong quantity',
        ),
        SalePostingCommand(
          operationId: 'sale-replacement',
          priceListId: priceListId,
          lines: [
            SaleLineInput(
              sourceLineId: 'sale-replacement-line',
              productId: productId,
              unitCode: 'piece',
              quantity: Quantity.fromWhole(10),
            ),
          ],
          paidAmount: const Money(600),
          businessDate: 20261201,
          effectiveAtEpoch: 4,
          postedAtEpoch: 4,
        ),
      ),
    );

    expect(result.replacementDocumentId, isNotNull);
    expect(
      await (db.select(
        db.saleLines,
      )..where((t) => t.documentId.equals(original.documentId))).get(),
      hasLength(1),
    );
    final cash = await (db.select(
      db.cashBalances,
    )..where((t) => t.cashboxCode.equals('main'))).getSingle();
    expect(cash.balanceMinor, 6600);
    final stock = await (db.select(
      db.stockBalances,
    )..where((t) => t.productId.equals(productId))).getSingle();
    expect(stock.quantityMilli, 90000);
    expect(stock.carryingCostMinor, 3600);
    final report = await reports.fetchProfitReport(
      const ReportPeriod(
        startBusinessDate: 20261201,
        endBusinessDateExclusive: 20261202,
      ),
    );
    expect(report.grossSales, const Money(600));
    expect(report.netCogs, const Money(400));
    expect(report.netProfit, const Money(200));
    await ReportProjectionRepository(db).rebuild();
    final rebuilt = await reports.fetchProfitReport(
      const ReportPeriod(
        startBusinessDate: 20261201,
        endBusinessDateExclusive: 20261202,
      ),
    );
    expect(rebuilt.netProfit, const Money(200));
  });

  test('blocks purchase cancellation after later stock activity', () async {
    await purchases.postCashFunding(
      const CashFundingCommand(
        operationId: 'block-funding',
        amount: Money(10000),
        source: CashFundingSource.ownerCapital,
        businessDate: 20261201,
        effectiveAtEpoch: 1,
        postedAtEpoch: 1,
      ),
    );
    final purchase = await purchases.postPurchase(
      PurchasePostingCommand(
        operationId: 'block-purchase',
        supplierId: supplierId,
        lines: [
          PurchaseLineInput(
            sourceLineId: 'block-purchase-line',
            productId: productId,
            unitCode: 'piece',
            quantity: Quantity.fromWhole(100),
            unitPrice: const Money(40),
          ),
        ],
        paidAmount: const Money(4000),
        businessDate: 20261201,
        effectiveAtEpoch: 2,
        postedAtEpoch: 2,
      ),
    );
    await sales.postSale(
      SalePostingCommand(
        operationId: 'block-sale',
        priceListId: priceListId,
        lines: [
          SaleLineInput(
            sourceLineId: 'block-sale-line',
            productId: productId,
            unitCode: 'piece',
            quantity: Quantity.fromWhole(1),
          ),
        ],
        paidAmount: const Money(60),
        businessDate: 20261201,
        effectiveAtEpoch: 3,
        postedAtEpoch: 3,
      ),
    );
    await expectLater(
      () => corrections.cancel(
        CorrectionCommand(
          operationId: 'blocked-purchase-correction',
          originalDocumentId: purchase.documentId,
          businessDate: 20261201,
          effectiveAtEpoch: 4,
          postedAtEpoch: 4,
          reason: 'test dependency',
        ),
      ),
      throwsA(isA<CorrectionBlockedFailure>()),
    );
    expect(await db.select(db.correctionRecords).get(), isEmpty);
  });

  test(
    'cancels an untouched purchase and reverses its latest price source',
    () async {
      await purchases.postCashFunding(
        const CashFundingCommand(
          operationId: 'purchase-cancel-funding',
          amount: Money(10000),
          source: CashFundingSource.ownerCapital,
          businessDate: 20261201,
          effectiveAtEpoch: 1,
          postedAtEpoch: 1,
        ),
      );
      final purchase = await purchases.postPurchase(
        PurchasePostingCommand(
          operationId: 'purchase-to-cancel',
          supplierId: supplierId,
          lines: [
            PurchaseLineInput(
              sourceLineId: 'purchase-to-cancel-line',
              productId: productId,
              unitCode: 'piece',
              quantity: Quantity.fromWhole(100),
              unitPrice: const Money(40),
            ),
          ],
          paidAmount: const Money(4000),
          businessDate: 20261201,
          effectiveAtEpoch: 2,
          postedAtEpoch: 2,
        ),
      );
      final result = await corrections.cancel(
        CorrectionCommand(
          operationId: 'purchase-cancel-correction',
          originalDocumentId: purchase.documentId,
          businessDate: 20261201,
          effectiveAtEpoch: 3,
          postedAtEpoch: 3,
          reason: 'duplicate purchase',
        ),
      );
      expect(result.reversalDocumentId, greaterThan(purchase.documentId));
      final stock = await (db.select(
        db.stockBalances,
      )..where((t) => t.productId.equals(productId))).getSingle();
      expect(stock.quantityMilli, 0);
      expect(stock.carryingCostMinor, 0);
      final supplier = await (db.select(
        db.partyBalances,
      )..where((t) => t.partyId.equals(supplierId))).getSingle();
      expect(supplier.payableMinor, 0);
      expect(
        (await masters.fetchProductPriceSnapshot(productId))!
            .latestActualPurchasePrice,
        isNull,
      );
    },
  );
}
