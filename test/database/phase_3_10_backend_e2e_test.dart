import 'dart:io';

import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:tagerly/core/money/money.dart';
import 'package:tagerly/data/database/app_database.dart';
import 'package:tagerly/data/repositories/backend_read_repository.dart';
import 'package:tagerly/data/repositories/correction_contracts.dart';
import 'package:tagerly/data/repositories/correction_repository.dart';
import 'package:tagerly/data/repositories/expense_posting_contracts.dart';
import 'package:tagerly/data/repositories/expense_posting_repository.dart';
import 'package:tagerly/data/repositories/opening_balance_contracts.dart';
import 'package:tagerly/data/repositories/opening_balance_repository.dart';
import 'package:tagerly/data/repositories/purchase_posting_contracts.dart';
import 'package:tagerly/data/repositories/purchase_posting_repository.dart';
import 'package:tagerly/data/repositories/reconciliation_contracts.dart';
import 'package:tagerly/data/repositories/reconciliation_posting_repository.dart';
import 'package:tagerly/data/repositories/reconciliation_read_repository.dart';
import 'package:tagerly/data/repositories/report_contracts.dart';
import 'package:tagerly/data/repositories/report_read_repository.dart';
import 'package:tagerly/data/repositories/return_posting_contracts.dart';
import 'package:tagerly/data/repositories/return_posting_repository.dart';
import 'package:tagerly/data/repositories/sale_posting_contracts.dart';
import 'package:tagerly/data/repositories/sale_posting_repository.dart';
import 'package:tagerly/services/backup/encrypted_backup_service.dart';
import 'package:tagerly/services/security/security_contracts.dart';

void main() {
  test(
    'runs the production financial slice end to end on encrypted SQLite',
    () async {
      final root = await Directory.systemTemp.createTemp('tagerly_phase_3_10_');
      addTearDown(() => root.delete(recursive: true));
      final sourceFile = File(p.join(root.path, 'source.db'));
      final db = AppDatabase.encryptedFile(
        file: sourceFile,
        passphrase: 'phase-3-10-source-key',
        runInBackground: false,
      );
      addTearDown(db.close);

      final masters = BackendReadRepository(db);
      final openings = OpeningBalanceRepository(db);
      final purchases = PurchasePostingRepository(db);
      final sales = SalePostingRepository(db);
      final returns = ReturnPostingRepository(db);
      final reconciliations = ReconciliationPostingRepository(db);
      final reconciliationReads = ReconciliationReadRepository(db);
      final expenses = ExpensePostingRepository(db);
      final reports = ReportReadRepository(db);
      final corrections = CorrectionRepository(db);

      final productA = await masters.createProduct(
        code: 'E2E-A',
        name: 'E2E product A',
        baseUnitCode: 'piece',
      );
      final productB = await masters.createProduct(
        code: 'E2E-B',
        name: 'E2E product B',
        baseUnitCode: 'piece',
      );
      final productC = await masters.createProduct(
        code: 'E2E-C',
        name: 'E2E return product C',
        baseUnitCode: 'piece',
      );
      final productD = await masters.createProduct(
        code: 'E2E-D',
        name: 'E2E return product D',
        baseUnitCode: 'piece',
      );
      final supplierId = await masters.createParty(
        code: 'E2E-S',
        name: 'E2E supplier',
        kind: 'supplier',
      );
      final customerId = await masters.createParty(
        code: 'E2E-C',
        name: 'E2E customer',
        kind: 'customer',
      );
      final locationId = await masters.createStockLocation(
        code: 'E2E-VAN',
        name: 'E2E van',
        isDefault: true,
      );
      final priceListId = await masters.createPriceList(
        code: 'E2E-RETAIL',
        name: 'E2E retail',
        kind: 'retail',
        currencyCode: 'EGP',
      );
      await masters.setPriceListEntry(
        priceListId: priceListId,
        productId: productA,
        unitCode: 'piece',
        priceMinor: 120,
      );
      await masters.setPriceListEntry(
        priceListId: priceListId,
        productId: productB,
        unitCode: 'piece',
        priceMinor: 200,
      );

      await openings.postCash(
        const OpeningCashCommand(
          operationId: 'e2e-opening-cash',
          amount: Money(10000),
          businessDate: 20261207,
          effectiveAtEpoch: 1,
          postedAtEpoch: 1,
        ),
      );
      await openings.postStock(
        OpeningStockCommand(
          operationId: 'e2e-opening-stock',
          locationId: locationId,
          lines: [
            OpeningStockLineInput(
              sourceLineId: 'e2e-opening-a',
              productId: productA,
              unitCode: 'piece',
              quantity: Quantity.fromWhole(10),
              unitCost: const Money(50),
            ),
            OpeningStockLineInput(
              sourceLineId: 'e2e-opening-b',
              productId: productB,
              unitCode: 'piece',
              quantity: Quantity.fromWhole(5),
              unitCost: const Money(80),
            ),
          ],
          businessDate: 20261207,
          effectiveAtEpoch: 2,
          postedAtEpoch: 2,
        ),
      );
      await openings.postParty(
        OpeningPartyCommand(
          operationId: 'e2e-opening-customer',
          partyId: customerId,
          direction: OpeningPartyDirection.customerReceivable,
          amount: const Money(300),
          businessDate: 20261207,
          effectiveAtEpoch: 3,
          postedAtEpoch: 3,
        ),
      );
      await openings.postParty(
        OpeningPartyCommand(
          operationId: 'e2e-opening-supplier',
          partyId: supplierId,
          direction: OpeningPartyDirection.supplierPayable,
          amount: const Money(200),
          businessDate: 20261207,
          effectiveAtEpoch: 4,
          postedAtEpoch: 4,
        ),
      );

      await purchases.postPurchase(
        PurchasePostingCommand(
          operationId: 'e2e-purchase',
          supplierId: supplierId,
          locationId: locationId,
          lines: [
            PurchaseLineInput(
              sourceLineId: 'e2e-purchase-a',
              productId: productA,
              unitCode: 'piece',
              quantity: Quantity.fromWhole(20),
              bonusQuantity: Quantity.fromWhole(5),
              unitPrice: const Money(60),
            ),
            PurchaseLineInput(
              sourceLineId: 'e2e-purchase-b',
              productId: productB,
              unitCode: 'piece',
              quantity: Quantity.fromWhole(2),
              unitPrice: const Money(100),
            ),
          ],
          discount: const PurchaseDiscount.fixed(Money(100)),
          paidAmount: const Money(500),
          businessDate: 20261207,
          effectiveAtEpoch: 5,
          postedAtEpoch: 5,
        ),
      );
      await purchases.postPurchase(
        PurchasePostingCommand(
          operationId: 'e2e-return-purchase',
          supplierId: supplierId,
          locationId: locationId,
          lines: [
            PurchaseLineInput(
              sourceLineId: 'e2e-return-purchase-c',
              productId: productC,
              unitCode: 'piece',
              quantity: Quantity.one,
              unitPrice: const Money(70),
            ),
            PurchaseLineInput(
              sourceLineId: 'e2e-return-purchase-d',
              productId: productD,
              unitCode: 'piece',
              quantity: Quantity.one,
              unitPrice: const Money(90),
            ),
          ],
          paidAmount: Money.zero,
          businessDate: 20261207,
          effectiveAtEpoch: 6,
          postedAtEpoch: 6,
        ),
      );

      final correctedSale = await sales.postSale(
        SalePostingCommand(
          operationId: 'e2e-correction-sale-original',
          customerId: customerId,
          priceListId: priceListId,
          locationId: locationId,
          lines: [
            SaleLineInput(
              sourceLineId: 'e2e-correction-sale-line',
              productId: productA,
              unitCode: 'piece',
              quantity: Quantity.one,
            ),
          ],
          paidAmount: const Money(120),
          businessDate: 20261207,
          effectiveAtEpoch: 7,
          postedAtEpoch: 7,
        ),
      );
      await corrections.replaceSale(
        SaleReplacementCommand(
          CorrectionCommand(
            operationId: 'e2e-correction',
            originalDocumentId: correctedSale.documentId,
            businessDate: 20261207,
            effectiveAtEpoch: 8,
            postedAtEpoch: 8,
            reason: 'e2e correction',
          ),
          SalePostingCommand(
            operationId: 'e2e-correction-sale-replacement',
            customerId: customerId,
            priceListId: priceListId,
            locationId: locationId,
            lines: [
              SaleLineInput(
                sourceLineId: 'e2e-correction-sale-replacement-line',
                productId: productA,
                unitCode: 'piece',
                quantity: Quantity.fromWhole(2),
              ),
            ],
            paidAmount: const Money(240),
            businessDate: 20261207,
            effectiveAtEpoch: 8,
            postedAtEpoch: 8,
          ),
        ),
      );

      final sale = await sales.postSale(
        SalePostingCommand(
          operationId: 'e2e-sale',
          customerId: customerId,
          priceListId: priceListId,
          locationId: locationId,
          lines: [
            SaleLineInput(
              sourceLineId: 'e2e-sale-a',
              productId: productA,
              unitCode: 'piece',
              quantity: Quantity.fromWhole(5),
            ),
            SaleLineInput(
              sourceLineId: 'e2e-sale-b',
              productId: productB,
              unitCode: 'piece',
              quantity: Quantity.one,
            ),
          ],
          discount: const SaleDiscount.fixed(Money(50)),
          paidAmount: const Money(300),
          businessDate: 20261207,
          effectiveAtEpoch: 9,
          postedAtEpoch: 9,
        ),
      );
      final saleLines = await (db.select(
        db.saleLines,
      )..where((line) => line.documentId.equals(sale.documentId))).get();
      final saleLineA = saleLines.singleWhere(
        (line) => line.productId == productA,
      );
      final saleLineB = saleLines.singleWhere(
        (line) => line.productId == productB,
      );
      await sales.postCustomerCollection(
        CustomerCollectionCommand(
          operationId: 'e2e-collection',
          customerId: customerId,
          amount: Money(200),
          businessDate: 20261207,
          effectiveAtEpoch: 10,
          postedAtEpoch: 10,
        ),
      );

      final purchaseLines = await db.select(db.purchaseLines).get();
      final purchaseLineC = purchaseLines.singleWhere(
        (line) =>
            line.productId == productC &&
            line.sourceLineId == 'e2e-return-purchase-c',
      );
      final purchaseLineD = purchaseLines.singleWhere(
        (line) =>
            line.productId == productD &&
            line.sourceLineId == 'e2e-return-purchase-d',
      );
      await returns.postPurchaseReturn(
        PurchaseReturnCommand(
          operationId: 'e2e-purchase-return',
          supplierId: supplierId,
          locationId: locationId,
          lines: [
            PurchaseReturnLineInput(
              returnLineId: 'e2e-purchase-return-a',
              sourcePurchaseLineId: purchaseLineC.sourceLineId,
              quantity: Quantity.one,
            ),
            PurchaseReturnLineInput(
              returnLineId: 'e2e-purchase-return-b',
              sourcePurchaseLineId: purchaseLineD.sourceLineId,
              quantity: Quantity.one,
            ),
          ],
          settlement: SupplierReturnSettlement.supplierCredit,
          businessDate: 20261207,
          effectiveAtEpoch: 11,
          postedAtEpoch: 11,
        ),
      );
      final customerReturn = await returns.postCustomerReturn(
        CustomerReturnCommand(
          operationId: 'e2e-sale-return',
          customerId: customerId,
          locationId: locationId,
          lines: [
            SaleReturnLineInput(
              returnLineId: 'e2e-sale-return-a',
              sourceSaleLineId: saleLineA.sourceLineId,
              quantity: Quantity.one,
            ),
            SaleReturnLineInput(
              returnLineId: 'e2e-sale-return-b',
              sourceSaleLineId: saleLineB.sourceLineId,
              quantity: Quantity.one,
            ),
          ],
          settlement: CustomerReturnSettlement.accountCredit,
          businessDate: 20261207,
          effectiveAtEpoch: 12,
          postedAtEpoch: 12,
        ),
      );
      await purchases.postSupplierPayment(
        SupplierPaymentCommand(
          operationId: 'e2e-supplier-payment',
          supplierId: supplierId,
          amount: Money(100),
          businessDate: 20261207,
          effectiveAtEpoch: 13,
          postedAtEpoch: 13,
        ),
      );

      final category = (await expenses.listExpenseCategories()).firstWhere(
        (item) => item.code == 'other',
      );
      await expenses.postExpense(
        ExpensePostingCommand(
          operationId: 'e2e-expense',
          categoryId: category.id,
          amount: const Money(100),
          businessDate: 20261207,
          effectiveAtEpoch: 14,
          postedAtEpoch: 14,
        ),
      );
      await expenses.postOwnerWithdrawal(
        const OwnerWithdrawalCommand(
          operationId: 'e2e-withdrawal',
          amount: Money(50),
          businessDate: 20261207,
          effectiveAtEpoch: 15,
          postedAtEpoch: 15,
        ),
      );

      final positive = await reconciliationReads.fetchPositiveStockProducts(
        locationId: locationId,
        limit: 20,
      );
      expect(
        positive.items.map((item) => item.productId),
        containsAll(<int>[productA, productB]),
      );
      final expectedA = positive.items
          .singleWhere((item) => item.productId == productA)
          .expectedQuantity;
      final expectedB = positive.items
          .singleWhere((item) => item.productId == productB)
          .expectedQuantity;
      final stockReview = await reconciliations.saveStockReconciliation(
        StockReconciliationCommand(
          operationId: 'e2e-stock-count',
          locationId: locationId,
          lines: [
            StockReconciliationLineInput(
              productId: productA,
              actualQuantity: expectedA - Quantity.one,
            ),
            StockReconciliationLineInput(
              productId: productB,
              actualQuantity: expectedB + Quantity.one,
            ),
          ],
          businessDate: 20261207,
          effectiveAtEpoch: 16,
          postedAtEpoch: 16,
        ),
      );
      expect(stockReview.canConfirm, isTrue);
      await reconciliations.confirmStockReconciliation(
        StockReconciliationConfirmation(
          operationId: 'e2e-stock-count-confirm',
          documentId: stockReview.documentId,
          postedAtEpoch: 17,
        ),
      );
      final expectedCash = await reconciliationReads.fetchCashExpected(
        cashboxCode: 'main',
      );
      final cashReview = await reconciliations.saveCashReconciliation(
        CashReconciliationCommand(
          operationId: 'e2e-cash-count',
          cashboxCode: 'main',
          actualBalance: expectedCash.expectedBalance - const Money(50),
          businessDate: 20261207,
          effectiveAtEpoch: 18,
          postedAtEpoch: 18,
        ),
      );
      expect(cashReview.variance, const Money(-50));
      await reconciliations.confirmCashReconciliation(
        CashReconciliationConfirmation(
          operationId: 'e2e-cash-count-confirm',
          documentId: cashReview.documentId,
          postedAtEpoch: 19,
        ),
      );

      final stockA =
          await (db.select(db.stockBalances)..where(
                (row) =>
                    row.productId.equals(productA) &
                    row.locationId.equals(locationId),
              ))
              .getSingle();
      final stockB =
          await (db.select(db.stockBalances)..where(
                (row) =>
                    row.productId.equals(productB) &
                    row.locationId.equals(locationId),
              ))
              .getSingle();
      expect(stockA.quantityMilli, 28000);
      expect(stockB.quantityMilli, 8000);
      final cash = await (db.select(
        db.cashBalances,
      )..where((row) => row.cashboxCode.equals('main'))).getSingle();
      expect(cash.balanceMinor, 9940);

      final report = await reports.fetchProfitReport(
        const ReportPeriod(
          startBusinessDate: 20261207,
          endBusinessDateExclusive: 20261208,
        ),
      );
      expect(report.salesReturns, customerReturn.total);
      expect(
        report.netSales,
        const Money(240) + sale.total - customerReturn.total,
      );
      expect(report.businessExpenses, const Money(100));
      expect(report.cashShortages, const Money(50));
      expect(report.stockShortages.isPositive, isTrue);
      expect(report.stockSurpluses.isPositive, isTrue);
      expect(
        report.netProfit,
        report.grossProfit -
            report.businessExpenses +
            report.otherGains -
            report.otherLosses,
      );
      expect((await db.select(db.journalEntries).get()).isNotEmpty, isTrue);

      final storage = MemorySecureStorage();
      final backup = EncryptedBackupService(
        database: db,
        storage: storage,
        privateDirectory: Directory(p.join(root.path, 'backups')),
        now: () => DateTime(2026, 12, 7, 2, 5),
      );
      await backup.configureRecoverySecret('e2e-recovery-secret');
      final manual = await backup.createManual();
      expect(
        (await backup.preview(
          backup: manual.file,
          recoverySecret: 'e2e-recovery-secret',
        )).valid,
        isTrue,
      );
      await db.close();
      final destination = File(p.join(root.path, 'restored.db'));
      final restored = await backup.restore(
        backup: manual.file,
        recoverySecret: 'e2e-recovery-secret',
        destination: destination,
        destinationKey: 'phase-3-10-restored-key',
        confirmed: true,
      );
      expect(restored.replaced, isTrue);
      final reopened = AppDatabase.encryptedFile(
        file: destination,
        passphrase: 'phase-3-10-restored-key',
        runInBackground: false,
      );
      addTearDown(reopened.close);
      final restoredCash = await (reopened.select(
        reopened.cashBalances,
      )..where((row) => row.cashboxCode.equals('main'))).getSingle();
      final restoredStock =
          await (reopened.select(reopened.stockBalances)..where(
                (row) =>
                    row.productId.equals(productA) &
                    row.locationId.equals(locationId),
              ))
              .getSingle();
      expect(restoredCash.balanceMinor, 9940);
      expect(restoredStock.quantityMilli, 28000);
      expect(
        (await reopened.customSelect('PRAGMA foreign_key_check').get()),
        isEmpty,
      );
    },
  );
}
