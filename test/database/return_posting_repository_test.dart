import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:flutter_test/flutter_test.dart';
import 'package:tagerly/core/errors/app_error.dart';
import 'package:tagerly/core/money/money.dart';
import 'package:tagerly/data/database/app_database.dart';
import 'package:tagerly/data/repositories/backend_read_repository.dart';
import 'package:tagerly/data/repositories/purchase_posting_contracts.dart';
import 'package:tagerly/data/repositories/purchase_posting_repository.dart';
import 'package:tagerly/data/repositories/return_posting_contracts.dart';
import 'package:tagerly/data/repositories/return_posting_repository.dart';
import 'package:tagerly/data/repositories/sale_posting_contracts.dart';
import 'package:tagerly/data/repositories/sale_posting_repository.dart';
import 'package:tagerly/data/repositories/sales_read_repository.dart';
import 'package:tagerly/data/repositories/returns_read_repository.dart';

void main() {
  late AppDatabase db;
  late BackendReadRepository masters;
  late PurchasePostingRepository purchases;
  late SalePostingRepository sales;
  late ReturnPostingRepository returns;
  late ReturnsReadRepository returnReads;
  late int productId;
  late int supplierId;
  late int customerId;
  late int priceListId;

  setUp(() async {
    db = AppDatabase.inMemory();
    masters = BackendReadRepository(db);
    purchases = PurchasePostingRepository(db);
    sales = SalePostingRepository(db);
    returns = ReturnPostingRepository(db);
    returnReads = ReturnsReadRepository(db);
    productId = await masters.createProduct(
      code: 'RETURN-SKU',
      name: 'Return product',
      baseUnitCode: 'piece',
    );
    await masters.addProductUnit(
      productId: productId,
      unitCode: 'carton',
      conversionNumerator: 12,
      conversionDenominator: 1,
    );
    supplierId = await masters.createParty(
      code: 'RETURN-SUP',
      name: 'Return supplier',
      kind: 'supplier',
    );
    customerId = await masters.createParty(
      code: 'RETURN-CUS',
      name: 'Return customer',
      kind: 'customer',
    );
    await masters.createStockLocation(
      code: 'RETURN-VAN',
      name: 'Return van',
      isDefault: true,
    );
    priceListId = await masters.createPriceList(
      code: 'return-retail',
      name: 'Return retail',
      kind: 'retail',
      currencyCode: 'EGP',
    );
    await masters.setPriceListEntry(
      priceListId: priceListId,
      productId: productId,
      unitCode: 'piece',
      priceMinor: 200,
    );
  });

  tearDown(() => db.close());

  test(
    'posts multi-line purchase returns with original facts and partial history',
    () async {
      final purchase = await purchases.postPurchase(
        PurchasePostingCommand(
          operationId: 'return-purchase',
          supplierId: supplierId,
          lines: [
            PurchaseLineInput(
              sourceLineId: 'return-purchase-line-a',
              productId: productId,
              unitCode: 'piece',
              quantity: Quantity.fromWhole(10),
              unitPrice: const Money(100),
            ),
            PurchaseLineInput(
              sourceLineId: 'return-purchase-line-b',
              productId: productId,
              unitCode: 'piece',
              quantity: Quantity.fromWhole(5),
              unitPrice: const Money(100),
            ),
          ],
          paidAmount: Money.zero,
          businessDate: 20261207,
          effectiveAtEpoch: 1,
          postedAtEpoch: 1,
        ),
      );
      final sourceLines =
          await (db.select(db.purchaseLines)
                ..where((t) => t.documentId.equals(purchase.documentId))
                ..orderBy([(t) => OrderingTerm.asc(t.lineNumber)]))
              .get();
      final preview = await returns.previewPurchaseReturn(
        PurchaseReturnCommand(
          operationId: 'return-purchase-partial',
          supplierId: supplierId,
          lines: [
            PurchaseReturnLineInput(
              returnLineId: 'return-line-a',
              sourcePurchaseLineId: sourceLines[0].sourceLineId,
              quantity: Quantity.fromWhole(2),
            ),
            PurchaseReturnLineInput(
              returnLineId: 'return-line-b',
              sourcePurchaseLineId: sourceLines[1].sourceLineId,
              quantity: Quantity.fromWhole(1),
            ),
          ],
          settlement: SupplierReturnSettlement.supplierCredit,
          businessDate: 20261207,
          effectiveAtEpoch: 2,
          postedAtEpoch: 2,
        ),
      );
      expect(preview.total, const Money(300));
      final result = await returns.postPurchaseReturn(
        PurchaseReturnCommand(
          operationId: 'return-purchase-partial',
          supplierId: supplierId,
          lines: [
            PurchaseReturnLineInput(
              returnLineId: 'return-line-a',
              sourcePurchaseLineId: sourceLines[0].sourceLineId,
              quantity: Quantity.fromWhole(2),
            ),
            PurchaseReturnLineInput(
              returnLineId: 'return-line-b',
              sourcePurchaseLineId: sourceLines[1].sourceLineId,
              quantity: Quantity.fromWhole(1),
            ),
          ],
          settlement: SupplierReturnSettlement.supplierCredit,
          businessDate: 20261207,
          effectiveAtEpoch: 2,
          postedAtEpoch: 2,
          previewToken: preview.token,
        ),
      );
      expect(result.total, const Money(300));
      expect(await db.select(db.purchaseReturnLines).get(), hasLength(2));
      expect(
        (await db.select(db.stockBalances).getSingle()).quantityMilli,
        12000,
      );
      expect(
        (await db.select(db.partyBalances).getSingle()).payableMinor,
        1200,
      );
      expect(
        (await db.select(db.journalLines).get()).fold<int>(
          0,
          (sum, row) => sum + row.debitMinor,
        ),
        equals(
          (await db.select(db.journalLines).get()).fold<int>(
            0,
            (sum, row) => sum + row.creditMinor,
          ),
        ),
      );
      final retry = await returns.postPurchaseReturn(
        PurchaseReturnCommand(
          operationId: 'return-purchase-partial',
          supplierId: supplierId,
          lines: [
            PurchaseReturnLineInput(
              returnLineId: 'return-line-a',
              sourcePurchaseLineId: sourceLines[0].sourceLineId,
              quantity: Quantity.fromWhole(2),
            ),
            PurchaseReturnLineInput(
              returnLineId: 'return-line-b',
              sourcePurchaseLineId: sourceLines[1].sourceLineId,
              quantity: Quantity.fromWhole(1),
            ),
          ],
          settlement: SupplierReturnSettlement.supplierCredit,
          businessDate: 20261207,
          effectiveAtEpoch: 2,
          postedAtEpoch: 2,
          previewToken: preview.token,
        ),
      );
      expect(retry.wasExisting, isTrue);
      expect(await db.select(db.financialDocuments).get(), hasLength(2));
      expect(
        (await masters.fetchProductPriceSnapshot(productId))!
            .latestActualPurchasePrice!
            .actualUnitPriceMinor,
        100,
      );

      await expectLater(
        () => returns.postPurchaseReturn(
          PurchaseReturnCommand(
            operationId: 'return-purchase-over',
            supplierId: supplierId,
            lines: [
              PurchaseReturnLineInput(
                returnLineId: 'return-over',
                sourcePurchaseLineId: sourceLines[0].sourceLineId,
                quantity: Quantity.fromWhole(9),
              ),
            ],
            settlement: SupplierReturnSettlement.supplierCredit,
            businessDate: 20261207,
            effectiveAtEpoch: 3,
            postedAtEpoch: 3,
          ),
        ),
        throwsA(isA<ValidationFailure>()),
      );
    },
  );

  test(
    'posts multi-line sales return using source price and historical COGS',
    () async {
      await purchases.postPurchase(
        PurchasePostingCommand(
          operationId: 'sale-return-stock',
          supplierId: supplierId,
          lines: [
            PurchaseLineInput(
              sourceLineId: 'sale-return-stock-line',
              productId: productId,
              unitCode: 'piece',
              quantity: Quantity.fromWhole(20),
              unitPrice: const Money(100),
            ),
          ],
          paidAmount: Money.zero,
          businessDate: 20261207,
          effectiveAtEpoch: 1,
          postedAtEpoch: 1,
        ),
      );
      final sale = await sales.postSale(
        SalePostingCommand(
          operationId: 'sale-with-lines',
          customerId: customerId,
          priceListId: priceListId,
          lines: [
            SaleLineInput(
              sourceLineId: 'sale-return-line-a',
              productId: 1,
              unitCode: 'piece',
              quantity: Quantity.fromWhole(2),
            ),
            SaleLineInput(
              sourceLineId: 'sale-return-line-b',
              productId: 1,
              unitCode: 'piece',
              quantity: Quantity.fromWhole(3),
            ),
          ],
          paidAmount: Money.zero,
          businessDate: 20261207,
          effectiveAtEpoch: 2,
          postedAtEpoch: 2,
        ),
      );
      final saleLines =
          await (db.select(db.saleLines)
                ..where((t) => t.documentId.equals(sale.documentId))
                ..orderBy([(t) => OrderingTerm.asc(t.lineNumber)]))
              .get();
      final result = await returns.postCustomerReturn(
        CustomerReturnCommand(
          operationId: 'sale-return-1',
          customerId: customerId,
          lines: [
            SaleReturnLineInput(
              returnLineId: 'sale-return-line-r1',
              sourceSaleLineId: saleLines[0].sourceLineId,
              quantity: Quantity.fromWhole(1),
            ),
            SaleReturnLineInput(
              returnLineId: 'sale-return-line-r2',
              sourceSaleLineId: saleLines[1].sourceLineId,
              quantity: Quantity.fromWhole(2),
            ),
          ],
          settlement: CustomerReturnSettlement.accountCredit,
          businessDate: 20261207,
          effectiveAtEpoch: 3,
          postedAtEpoch: 3,
        ),
      );
      expect(result.total, const Money(600));
      expect(result.carryingValue, const Money(300));
      final returnLines = await db.select(db.saleReturnLines).get();
      expect(returnLines, hasLength(2));
      expect(
        returnLines.every((line) => line.originalUnitPriceMinor == 200),
        isTrue,
      );
      expect(
        returnLines.fold<int>(0, (sum, line) => sum + line.reversedCostMinor),
        300,
      );
      final totals = await SalesReadRepository(db).fetchSalesTotals();
      expect(totals.sales, const Money(400));
      expect(totals.grossProfit, const Money(200));
      final detail = await returnReads.fetchSaleSourceDetail(sale.documentId);
      expect(detail!.lines[0].remainingQuantity, const Quantity(1000));
      expect(
        (await db.select(db.stockBalances).getSingle()).quantityMilli,
        18000,
      );
    },
  );

  test('rejects unsafe corrections without writes', () async {
    await expectLater(
      () => returns.postCorrection(),
      throwsA(isA<CorrectionBlockedFailure>()),
    );
    expect(await db.select(db.financialDocuments).get(), isEmpty);
  });
}
