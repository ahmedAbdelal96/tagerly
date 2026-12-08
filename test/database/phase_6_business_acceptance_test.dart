import 'dart:io';
import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:tagerly/core/money/money.dart';
import 'package:tagerly/data/database/app_database.dart';
import 'package:tagerly/data/repositories/backend_read_repository.dart';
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
  test('accepts the Phase 6 financial scenario on encrypted SQLite', () async {
    final root = await Directory.systemTemp.createTemp('tagerly_phase_6_');
    addTearDown(() => root.delete(recursive: true));
    final sourceFile = File(p.join(root.path, 'source.db'));
    final db = AppDatabase.encryptedFile(
      file: sourceFile,
      passphrase: 'phase-6-source-key',
      runInBackground: false,
    );
    addTearDown(db.close);

    final masters = BackendReadRepository(db);
    final openings = OpeningBalanceRepository(db);
    final purchases = PurchasePostingRepository(db);
    final sales = SalePostingRepository(db);
    final returns = ReturnPostingRepository(db);
    final expenses = ExpensePostingRepository(db);
    final reports = ReportReadRepository(db);

    final productId = await masters.createProduct(
      code: 'P6-RICE',
      name: 'أرز تجريبي',
      baseUnitCode: 'piece',
    );
    final supplierId = await masters.createParty(
      code: 'P6-SUPPLIER',
      name: 'مورد النيل',
      kind: 'supplier',
    );
    final customerId = await masters.createParty(
      code: 'P6-CUSTOMER',
      name: 'عميل الحي',
      kind: 'customer',
    );
    final locationId = await masters.createStockLocation(
      code: 'P6-VAN',
      name: 'عربية التوزيع',
      isDefault: true,
    );
    final priceListId = await masters.createPriceList(
      code: 'P6-RETAIL',
      name: 'تجزئة',
      kind: 'retail',
      currencyCode: 'EGP',
    );
    await masters.setPriceListEntry(
      priceListId: priceListId,
      productId: productId,
      unitCode: 'piece',
      priceMinor: 15,
    );

    const date = 20261208;
    await openings.postCash(
      const OpeningCashCommand(
        operationId: 'p6-opening-cash',
        amount: Money(2000),
        businessDate: date,
        effectiveAtEpoch: 1,
        postedAtEpoch: 1,
      ),
    );

    final purchase = await purchases.postPurchase(
      PurchasePostingCommand(
        operationId: 'p6-purchase',
        supplierId: supplierId,
        locationId: locationId,
        lines: [
          PurchaseLineInput(
            sourceLineId: 'p6-purchase-line',
            productId: productId,
            unitCode: 'piece',
            quantity: Quantity.fromWhole(100),
            unitPrice: const Money(10),
          ),
        ],
        paidAmount: const Money(400),
        businessDate: date,
        effectiveAtEpoch: 2,
        postedAtEpoch: 2,
      ),
    );

    final cashSale = await sales.postSale(
      SalePostingCommand(
        operationId: 'p6-cash-sale',
        priceListId: priceListId,
        locationId: locationId,
        lines: [
          SaleLineInput(
            sourceLineId: 'p6-cash-sale-line',
            productId: productId,
            unitCode: 'piece',
            quantity: Quantity.fromWhole(10),
          ),
        ],
        paidAmount: const Money(150),
        businessDate: date,
        effectiveAtEpoch: 3,
        postedAtEpoch: 3,
      ),
    );
    final creditSale = await sales.postSale(
      SalePostingCommand(
        operationId: 'p6-credit-sale',
        customerId: customerId,
        priceListId: priceListId,
        locationId: locationId,
        lines: [
          SaleLineInput(
            sourceLineId: 'p6-credit-sale-line',
            productId: productId,
            unitCode: 'piece',
            quantity: Quantity.fromWhole(20),
          ),
        ],
        paidAmount: Money.zero,
        businessDate: date,
        effectiveAtEpoch: 4,
        postedAtEpoch: 4,
      ),
    );
    await sales.postSale(
      SalePostingCommand(
        operationId: 'p6-partial-sale',
        customerId: customerId,
        priceListId: priceListId,
        locationId: locationId,
        lines: [
          SaleLineInput(
            sourceLineId: 'p6-partial-sale-line',
            productId: productId,
            unitCode: 'piece',
            quantity: Quantity.fromWhole(10),
          ),
        ],
        paidAmount: const Money(50),
        businessDate: date,
        effectiveAtEpoch: 5,
        postedAtEpoch: 5,
      ),
    );
    await sales.postCustomerCollection(
      CustomerCollectionCommand(
        operationId: 'p6-collection',
        customerId: customerId,
        amount: const Money(200),
        businessDate: date,
        effectiveAtEpoch: 6,
        postedAtEpoch: 6,
      ),
    );
    await purchases.postSupplierPayment(
      SupplierPaymentCommand(
        operationId: 'p6-supplier-payment',
        supplierId: supplierId,
        amount: const Money(100),
        businessDate: date,
        effectiveAtEpoch: 7,
        postedAtEpoch: 7,
      ),
    );
    final category = (await expenses.listExpenseCategories()).firstWhere(
      (item) => item.code == 'other',
    );
    await expenses.postExpense(
      ExpensePostingCommand(
        operationId: 'p6-expense',
        categoryId: category.id,
        amount: const Money(50),
        businessDate: date,
        effectiveAtEpoch: 8,
        postedAtEpoch: 8,
      ),
    );

    final purchaseLine = await (db.select(
      db.purchaseLines,
    )..where((row) => row.documentId.equals(purchase.documentId))).getSingle();
    await returns.postPurchaseReturn(
      PurchaseReturnCommand(
        operationId: 'p6-supplier-return',
        supplierId: supplierId,
        locationId: locationId,
        lines: [
          PurchaseReturnLineInput(
            returnLineId: 'p6-supplier-return-line',
            sourcePurchaseLineId: purchaseLine.sourceLineId,
            quantity: Quantity.fromWhole(5),
          ),
        ],
        settlement: SupplierReturnSettlement.supplierCredit,
        businessDate: date,
        effectiveAtEpoch: 9,
        postedAtEpoch: 9,
      ),
    );
    final creditSaleLine =
        await (db.select(db.saleLines)
              ..where((row) => row.documentId.equals(creditSale.documentId)))
            .getSingle();
    final customerReturn = await returns.postCustomerReturn(
      CustomerReturnCommand(
        operationId: 'p6-customer-return',
        customerId: customerId,
        locationId: locationId,
        lines: [
          SaleReturnLineInput(
            returnLineId: 'p6-customer-return-line',
            sourceSaleLineId: creditSaleLine.sourceLineId,
            quantity: Quantity.fromWhole(2),
          ),
        ],
        settlement: CustomerReturnSettlement.accountCredit,
        businessDate: date,
        effectiveAtEpoch: 10,
        postedAtEpoch: 10,
      ),
    );

    final cashBefore = await (db.select(
      db.cashBalances,
    )..where((row) => row.cashboxCode.equals('main'))).getSingle();
    final stockBefore =
        await (db.select(db.stockBalances)..where(
              (row) =>
                  row.productId.equals(productId) &
                  row.locationId.equals(locationId),
            ))
            .getSingle();
    final customerBefore = await (db.select(
      db.partyBalances,
    )..where((row) => row.partyId.equals(customerId))).getSingle();
    final supplierBefore = await (db.select(
      db.partyBalances,
    )..where((row) => row.partyId.equals(supplierId))).getSingle();
    expect(cashBefore.balanceMinor, 1850);
    expect(stockBefore.quantityMilli, 57000);
    expect(stockBefore.carryingCostMinor, 570);
    expect(customerBefore.receivableMinor, 170);
    expect(supplierBefore.payableMinor, 450);

    final report = await reports.fetchProfitReport(
      const ReportPeriod(
        startBusinessDate: date,
        endBusinessDateExclusive: 20261209,
      ),
    );
    expect(report.netSales, const Money(570));
    expect(report.netCogs, const Money(380));
    expect(report.grossProfit, const Money(190));
    expect(report.businessExpenses, const Money(50));
    expect(report.salesReturns, customerReturn.total);

    // A new repository instance must observe the same encrypted durable facts.
    await db.close();
    final reopened = AppDatabase.encryptedFile(
      file: sourceFile,
      passphrase: 'phase-6-source-key',
      runInBackground: false,
    );
    addTearDown(reopened.close);
    final reopenedCash = await (reopened.select(
      reopened.cashBalances,
    )..where((row) => row.cashboxCode.equals('main'))).getSingle();
    expect(reopenedCash.balanceMinor, 1850);

    final reopenedReads = ReconciliationReadRepository(reopened);
    final reopenedPosting = ReconciliationPostingRepository(reopened);
    final expected = await reopenedReads.fetchPositiveStockProducts(
      locationId: locationId,
    );
    final expectedLine = expected.items.singleWhere(
      (item) => item.productId == productId,
    );
    final stockReview = await reopenedPosting.saveStockReconciliation(
      StockReconciliationCommand(
        operationId: 'p6-stock-reconciliation',
        locationId: locationId,
        lines: [
          StockReconciliationLineInput(
            productId: productId,
            actualQuantity: expectedLine.expectedQuantity - Quantity.one,
          ),
        ],
        businessDate: date,
        effectiveAtEpoch: 11,
        postedAtEpoch: 11,
      ),
    );
    expect(stockReview.lines.single.varianceQuantity, Quantity(-1000));
    expect(stockReview.canConfirm, isTrue);
    final confirmedStock = await reopenedPosting.confirmStockReconciliation(
      StockReconciliationConfirmation(
        operationId: 'p6-stock-reconciliation-confirm',
        documentId: stockReview.documentId,
        postedAtEpoch: 12,
      ),
    );
    expect(confirmedStock.status, 'adjusted');
    final stockAfter =
        await (reopened.select(reopened.stockBalances)..where(
              (row) =>
                  row.productId.equals(productId) &
                  row.locationId.equals(locationId),
            ))
            .getSingle();
    expect(stockAfter.quantityMilli, 56000);
    expect(stockAfter.carryingCostMinor, 560);

    final expectedCash = await reopenedReads.fetchCashExpected();
    final cashReview = await reopenedPosting.saveCashReconciliation(
      CashReconciliationCommand(
        operationId: 'p6-cash-reconciliation',
        cashboxCode: 'main',
        actualBalance: expectedCash.expectedBalance - const Money(10),
        businessDate: date,
        effectiveAtEpoch: 13,
        postedAtEpoch: 13,
      ),
    );
    expect(cashReview.variance, const Money(-10));
    await reopenedPosting.confirmCashReconciliation(
      CashReconciliationConfirmation(
        operationId: 'p6-cash-reconciliation-confirm',
        documentId: cashReview.documentId,
        postedAtEpoch: 14,
      ),
    );
    final cashAfter = await (reopened.select(
      reopened.cashBalances,
    )..where((row) => row.cashboxCode.equals('main'))).getSingle();
    expect(cashAfter.balanceMinor, 1840);
    final customerAfter = await (reopened.select(
      reopened.partyBalances,
    )..where((row) => row.partyId.equals(customerId))).getSingle();
    expect(customerAfter.receivableMinor, 170);
    final canonicalDigestBeforeRestore = await _canonicalDatabaseDigest(
      reopened,
    );

    final backup = EncryptedBackupService(
      database: reopened,
      storage: MemorySecureStorage(),
      privateDirectory: Directory(p.join(root.path, 'backups')),
      now: () => DateTime(2026, 12, 8, 8, 30),
    );
    await backup.configureRecoverySecret('phase-6-recovery-secret');
    final manual = await backup.createManual();
    expect(
      (await backup.preview(
        backup: manual.file,
        recoverySecret: 'phase-6-recovery-secret',
      )).valid,
      isTrue,
    );
    final restoredFile = File(p.join(root.path, 'restored.db'));
    final restored = await backup.restore(
      backup: manual.file,
      recoverySecret: 'phase-6-recovery-secret',
      destination: restoredFile,
      destinationKey: 'phase-6-restored-key',
      confirmed: true,
    );
    expect(restored.replaced, isTrue);
    final restoredDb = AppDatabase.encryptedFile(
      file: restoredFile,
      passphrase: 'phase-6-restored-key',
      runInBackground: false,
    );
    addTearDown(restoredDb.close);
    final restoredCash = await (restoredDb.select(
      restoredDb.cashBalances,
    )..where((row) => row.cashboxCode.equals('main'))).getSingle();
    final restoredStock =
        await (restoredDb.select(restoredDb.stockBalances)..where(
              (row) =>
                  row.productId.equals(productId) &
                  row.locationId.equals(locationId),
            ))
            .getSingle();
    expect(restoredCash.balanceMinor, 1840);
    expect(restoredStock.quantityMilli, 56000);
    expect(
      (await restoredDb.customSelect('PRAGMA foreign_key_check').get()),
      isEmpty,
    );
    expect(
      (await restoredDb.select(restoredDb.financialDocuments).get()).length,
      greaterThanOrEqualTo(10),
    );
    expect(
      await _canonicalDatabaseDigest(restoredDb),
      canonicalDigestBeforeRestore,
    );

    // Retrying a posted sale must return the same document and not double-post.
    final retry = await SalePostingRepository(reopened).postSale(
      SalePostingCommand(
        operationId: 'p6-cash-sale',
        priceListId: priceListId,
        locationId: locationId,
        lines: [
          SaleLineInput(
            sourceLineId: 'p6-cash-sale-line',
            productId: productId,
            unitCode: 'piece',
            quantity: Quantity.fromWhole(10),
          ),
        ],
        paidAmount: const Money(150),
        businessDate: date,
        effectiveAtEpoch: 3,
        postedAtEpoch: 3,
      ),
    );
    expect(retry.wasExisting, isTrue);
    expect(retry.documentId, cashSale.documentId);
  });
}

Future<String> _canonicalDatabaseDigest(AppDatabase database) async {
  final tables = await database.customSelect('''
    SELECT name
    FROM sqlite_master
    WHERE type = 'table' AND name NOT LIKE 'sqlite_%'
    ORDER BY name
  ''').get();
  final canonical = StringBuffer();
  for (final table in tables) {
    final name = table.read<String>('name');
    final quoted = '"${name.replaceAll('"', '""')}"';
    final rows = await database
        .customSelect('SELECT * FROM $quoted ORDER BY rowid')
        .get();
    canonical
      ..write(name)
      ..write('|')
      ..writeln(rows.length);
    for (final row in rows) {
      for (final entry in row.data.entries) {
        canonical
          ..write(entry.key)
          ..write('=')
          ..write(entry.value ?? '<null>')
          ..write('\u001f');
      }
      canonical.write('\n');
    }
  }
  return sha256.convert(utf8.encode(canonical.toString())).toString();
}
