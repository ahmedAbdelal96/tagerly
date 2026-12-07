import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:flutter_test/flutter_test.dart';
import 'package:tagerly/core/errors/app_error.dart';
import 'package:tagerly/core/money/money.dart';
import 'package:tagerly/data/database/app_database.dart';
import 'package:tagerly/data/repositories/backend_read_repository.dart';
import 'package:tagerly/data/repositories/expense_posting_contracts.dart';
import 'package:tagerly/data/repositories/expense_posting_repository.dart';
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
  late PurchasePostingRepository purchases;
  late SalePostingRepository sales;
  late ExpensePostingRepository expenses;
  late ReportReadRepository reports;
  late int productId;
  late int supplierId;
  late int customerId;
  late int priceListId;

  const period = ReportPeriod(
    startBusinessDate: 20261201,
    endBusinessDateExclusive: 20261210,
  );

  setUp(() async {
    db = AppDatabase.inMemory();
    masters = BackendReadRepository(db);
    purchases = PurchasePostingRepository(db);
    sales = SalePostingRepository(db);
    expenses = ExpensePostingRepository(db);
    reports = ReportReadRepository(db);
    productId = await masters.createProduct(
      code: 'SKU-REPORT',
      name: 'Report product',
      baseUnitCode: 'piece',
    );
    supplierId = await masters.createParty(
      code: 'SUP-REPORT',
      name: 'Report supplier',
      kind: 'supplier',
    );
    customerId = await masters.createParty(
      code: 'CUS-REPORT',
      name: 'Report customer',
      kind: 'customer',
    );
    await masters.createStockLocation(
      code: 'VAN-REPORT',
      name: 'Report van',
      isDefault: true,
    );
    priceListId = await masters.createPriceList(
      code: 'report-retail',
      name: 'Report retail',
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

  Future<void> createFinancialFacts() async {
    await purchases.postCashFunding(
      const CashFundingCommand(
        operationId: 'report-funding',
        amount: Money(10000),
        source: CashFundingSource.ownerCapital,
        businessDate: 20261201,
        effectiveAtEpoch: 1,
        postedAtEpoch: 1,
      ),
    );
    await purchases.postPurchase(
      PurchasePostingCommand(
        operationId: 'report-purchase',
        supplierId: supplierId,
        lines: [
          PurchaseLineInput(
            sourceLineId: 'report-purchase-line',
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
        operationId: 'report-sale',
        customerId: customerId,
        priceListId: priceListId,
        lines: [
          SaleLineInput(
            sourceLineId: 'report-sale-line',
            productId: productId,
            unitCode: 'piece',
            quantity: Quantity.fromWhole(60),
          ),
        ],
        paidAmount: const Money(2000),
        businessDate: 20261201,
        effectiveAtEpoch: 3,
        postedAtEpoch: 3,
      ),
    );
    await sales.postCustomerCollection(
      CustomerCollectionCommand(
        operationId: 'report-collection',
        customerId: customerId,
        amount: Money(1000),
        businessDate: 20261202,
        effectiveAtEpoch: 4,
        postedAtEpoch: 4,
      ),
    );
  }

  test(
    'posts expense and withdrawal with simple contracts and exact reports',
    () async {
      await createFinancialFacts();
      final fuel = (await expenses.listExpenseCategories()).singleWhere(
        (category) => category.code == 'fuel',
      );
      await expenses.postExpense(
        ExpensePostingCommand(
          operationId: 'report-expense',
          categoryId: fuel.id,
          amount: const Money(200),
          businessDate: 20261202,
          effectiveAtEpoch: 5,
          postedAtEpoch: 5,
        ),
      );
      await expenses.postOwnerWithdrawal(
        const OwnerWithdrawalCommand(
          operationId: 'report-withdrawal',
          amount: Money(100),
          businessDate: 20261202,
          effectiveAtEpoch: 6,
          postedAtEpoch: 6,
        ),
      );

      final profit = await reports.fetchProfitReport(period);
      expect(profit.grossSales, const Money(3600));
      expect(profit.netSales, const Money(3600));
      expect(profit.netCogs, const Money(2400));
      expect(profit.grossProfit, const Money(1200));
      expect(profit.businessExpenses, const Money(200));
      expect(profit.netProfit, const Money(1000));

      final dashboard = await reports.fetchDashboard(period);
      expect(dashboard.cashOnHand, const Money(8700));
      expect(dashboard.customerAmountsDue, const Money(600));
      expect(dashboard.inventoryValue, const Money(1600));
      expect(dashboard.netProfit, const Money(1000));

      final cash = await reports.fetchCashFlowReport(period);
      expect(cash.inflows, const Money(13000));
      expect(cash.outflows, const Money(4300));
      expect(cash.netMovement, const Money(8700));

      final expenseReport = await reports.fetchExpenseReport(period);
      expect(expenseReport.total, const Money(200));
      expect(expenseReport.byCategory.single.categoryName, 'Fuel');
    },
  );

  test('expense idempotency, category snapshots and safe cash guard', () async {
    await createFinancialFacts();
    final category = await expenses.createCategory(
      const ExpenseCategoryCreateCommand(
        code: 'meals',
        name: 'Field meals',
        createdAtEpoch: 7,
      ),
    );
    final command = ExpensePostingCommand(
      operationId: 'expense-idempotent',
      categoryId: category.id,
      amount: const Money(100),
      businessDate: 20261202,
      effectiveAtEpoch: 8,
      postedAtEpoch: 8,
    );
    final first = await expenses.postExpense(command);
    final retry = await expenses.postExpense(command);
    expect(retry.wasExisting, isTrue);
    expect(retry.documentId, first.documentId);
    expect(await db.select(db.expenseEntries).get(), hasLength(1));

    await expenses.renameCategory(
      ExpenseCategoryRenameCommand(
        categoryId: category.id,
        name: 'Meals renamed',
      ),
    );
    final history = await reports.fetchExpenseReport(period);
    expect(history.byCategory.single.categoryName, 'Field meals');

    await expectLater(
      () => expenses.postOwnerWithdrawal(
        const OwnerWithdrawalCommand(
          operationId: 'too-large-withdrawal',
          amount: Money(100000),
          businessDate: 20261202,
          effectiveAtEpoch: 9,
          postedAtEpoch: 9,
        ),
      ),
      throwsA(isA<InsufficientCashFailure>()),
    );
    expect(await db.select(db.ownerWithdrawals).get(), isEmpty);
  });

  test('rebuild preserves report totals and product keyset totals', () async {
    await createFinancialFacts();
    final before = await reports.fetchProfitReport(period);
    final page = await reports.fetchProductProfitPage(period, limit: 1);
    expect(page.items.single.netSales, const Money(3600));
    expect(page.items.single.netCogs, const Money(2400));
    expect(page.hasMore, isFalse);

    await db.customStatement('DELETE FROM financial_daily_summaries');
    await ReportProjectionRepository(db).rebuild();
    final after = await reports.fetchProfitReport(period);
    expect(after.netProfit, before.netProfit);
    expect(after.netCogs, before.netCogs);

    final plan = await db
        .customSelect(
          'EXPLAIN QUERY PLAN SELECT business_date FROM financial_daily_summaries '
          'WHERE business_date >= ? AND business_date < ?',
          variables: [Variable.withInt(20261201), Variable.withInt(20261210)],
        )
        .get();
    expect(plan, isNotEmpty);
  });
}
