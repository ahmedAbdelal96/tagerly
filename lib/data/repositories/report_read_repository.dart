import 'package:drift/drift.dart';

import '../../core/errors/app_error.dart';
import '../../core/formatting/search_key.dart';
import '../../core/money/money.dart';
import '../database/app_database.dart';
import 'report_contracts.dart';

/// Bounded, presentation-facing report reads. Reports never recompute profit
/// from current prices or scan the movement ledger on the presentation path.
final class ReportReadRepository {
  ReportReadRepository(this.db);

  final AppDatabase db;

  Future<ProfitReport> fetchProfitReport(ReportPeriod period) async {
    _validatePeriod(period);
    final row = await _dailyTotals(period);
    final gross = _money(row['gross_sales_minor']);
    final discounts = _money(row['sales_discount_minor']);
    final returns = _money(row['sales_return_minor']);
    final netSales = gross - discounts - returns;
    final netCogs =
        _money(row['net_cogs_minor']) - _money(row['cogs_reversed_minor']);
    final grossProfit = netSales - netCogs;
    final expenses = _money(row['business_expense_minor']);
    final stockShortages = _money(row['stock_shortage_minor']);
    final stockSurpluses = _money(row['stock_surplus_minor']);
    final cashShortages = _money(row['cash_shortage_minor']);
    final cashSurpluses = _money(row['cash_surplus_minor']);
    final otherGains = stockSurpluses + cashSurpluses;
    final otherLosses = stockShortages + cashShortages;
    return ProfitReport(
      period: period,
      grossSales: gross,
      salesDiscounts: discounts,
      salesReturns: returns,
      netSales: netSales,
      netCogs: netCogs,
      grossProfit: grossProfit,
      businessExpenses: expenses,
      stockShortages: stockShortages,
      stockSurpluses: stockSurpluses,
      cashShortages: cashShortages,
      cashSurpluses: cashSurpluses,
      otherGains: otherGains,
      otherLosses: otherLosses,
      netProfit: grossProfit - expenses + otherGains - otherLosses,
    );
  }

  Future<DashboardReport> fetchDashboard(ReportPeriod period) async {
    final profit = await fetchProfitReport(period);
    final row = await _dailyTotals(period);
    final cash = await db
        .customSelect(
          'SELECT COALESCE(SUM(balance_minor), 0) AS total FROM cash_balances',
          readsFrom: {db.cashBalances},
        )
        .getSingle();
    final parties = await db
        .customSelect(
          'SELECT COALESCE(SUM(receivable_minor), 0) AS receivable, '
          'COALESCE(SUM(payable_minor), 0) AS payable FROM party_balances',
          readsFrom: {db.partyBalances},
        )
        .getSingle();
    final inventory = await db
        .customSelect(
          'SELECT COALESCE(SUM(carrying_cost_minor), 0) AS total FROM stock_balances',
          readsFrom: {db.stockBalances},
        )
        .getSingle();
    return DashboardReport(
      period: period,
      netSales: profit.netSales,
      customerCollections: _money(row['customer_collection_minor']),
      businessExpenses: profit.businessExpenses,
      netProfit: profit.netProfit,
      cashOnHand: _money(cash.data['total']),
      customerAmountsDue: _money(parties.data['receivable']),
      supplierAmountsOwed: _money(parties.data['payable']),
      inventoryValue: _money(inventory.data['total']),
    );
  }

  Future<OperationalTotalsReport> fetchOperationalTotals(
    ReportPeriod period,
  ) async {
    _validatePeriod(period);
    final row = await _dailyTotals(period);
    final gross = _money(row['gross_sales_minor']);
    final discounts = _money(row['sales_discount_minor']);
    return OperationalTotalsReport(
      period: period,
      salesGross: gross,
      salesDiscounts: discounts,
      salesNet: gross - discounts - _money(row['sales_return_minor']),
      salesReturns: _money(row['sales_return_minor']),
      purchasesNet: _money(row['purchase_net_minor']),
      purchaseReturns: _money(row['purchase_return_settlement_minor']),
    );
  }

  Future<ProductProfitPage> fetchProductProfitPage(
    ReportPeriod period, {
    ProductProfitCursor? cursor,
    String? query,
    int limit = 20,
  }) async {
    _validatePeriod(period);
    if (limit <= 0 || limit > 100) {
      throw const ValidationFailure('report_page_limit_invalid');
    }
    final normalizedQuery = SearchKey.normalize(query ?? '');
    final filter = normalizedQuery.isEmpty
        ? ''
        : 'AND (p.normalized_name LIKE ? OR p.normalized_code LIKE ?)';
    final cursorFilter = cursor == null
        ? ''
        : 'AND (p.name > ? OR (p.name = ? AND p.id > ?))';
    final variables = <Variable<Object>>[
      Variable.withInt(period.startBusinessDate),
      Variable.withInt(period.endBusinessDateExclusive),
    ];
    if (normalizedQuery.isNotEmpty) {
      final pattern = '$normalizedQuery%';
      variables
        ..add(Variable.withString(pattern))
        ..add(Variable.withString(pattern));
    }
    if (cursor != null) {
      variables
        ..add(Variable.withString(cursor.name))
        ..add(Variable.withString(cursor.name))
        ..add(Variable.withInt(cursor.productId));
    }
    variables.add(Variable.withInt(limit + 1));
    final pageRows = await db
        .customSelect(
          '''WITH product_totals AS (
        SELECT sl.product_id, SUM(sl.base_quantity_milli) AS quantity,
          SUM(sl.net_amount_minor) AS net_sales,
          SUM(sl.cost_of_goods_sold_minor) AS net_cogs
        FROM sale_lines sl JOIN financial_documents d ON d.id = sl.document_id
        WHERE d.document_type = 'sale' AND d.business_date >= ? AND d.business_date < ?
        GROUP BY sl.product_id
        UNION ALL
        SELECT rl.product_id, -SUM(rl.base_quantity_milli),
          -SUM(rl.settlement_minor), -SUM(rl.reversed_cost_minor)
        FROM sale_return_lines rl JOIN financial_documents d ON d.id = rl.document_id
        WHERE d.document_type = 'sale_return' AND d.business_date >= ? AND d.business_date < ?
        GROUP BY rl.product_id
      ), grouped AS (
        SELECT product_id, SUM(quantity) AS quantity, SUM(net_sales) AS net_sales,
          SUM(net_cogs) AS net_cogs FROM product_totals GROUP BY product_id
      )
      SELECT p.id, p.code, p.name, g.quantity, g.net_sales, g.net_cogs
      FROM grouped g JOIN catalog_products p ON p.id = g.product_id
      WHERE (g.quantity != 0 OR g.net_sales != 0 OR g.net_cogs != 0)
        $filter $cursorFilter
      ORDER BY p.name ASC, p.id ASC LIMIT ?''',
          variables: [
            ...variables.sublist(0, 2),
            Variable.withInt(period.startBusinessDate),
            Variable.withInt(period.endBusinessDateExclusive),
            ...variables.sublist(2),
          ],
          readsFrom: {
            db.saleLines,
            db.saleReturnLines,
            db.financialDocuments,
            db.catalogProducts,
          },
        )
        .get();
    final hasMore = pageRows.length > limit;
    final visibleRows = hasMore ? pageRows.sublist(0, limit) : pageRows;
    final items = visibleRows
        .map(
          (row) => ProductProfitRow(
            productId: row.read<int>('id'),
            code: row.read<String>('code'),
            name: row.read<String>('name'),
            netSoldQuantity: row.read<int>('quantity'),
            netSales: _money(row.data['net_sales']),
            netCogs: _money(row.data['net_cogs']),
            grossProfit:
                _money(row.data['net_sales']) - _money(row.data['net_cogs']),
          ),
        )
        .toList(growable: false);
    final totals = await db
        .customSelect(
          '''WITH product_totals AS (
        SELECT sl.product_id, SUM(sl.net_amount_minor) AS net_sales,
          SUM(sl.cost_of_goods_sold_minor) AS net_cogs
        FROM sale_lines sl JOIN financial_documents d ON d.id = sl.document_id
        WHERE d.document_type = 'sale' AND d.business_date >= ? AND d.business_date < ?
        GROUP BY sl.product_id
        UNION ALL
        SELECT rl.product_id, -SUM(rl.settlement_minor), -SUM(rl.reversed_cost_minor)
        FROM sale_return_lines rl JOIN financial_documents d ON d.id = rl.document_id
        WHERE d.document_type = 'sale_return' AND d.business_date >= ? AND d.business_date < ?
        GROUP BY rl.product_id
      ) SELECT COALESCE(SUM(net_sales), 0) AS net_sales,
        COALESCE(SUM(net_cogs), 0) AS net_cogs FROM product_totals''',
          variables: [
            Variable.withInt(period.startBusinessDate),
            Variable.withInt(period.endBusinessDateExclusive),
            Variable.withInt(period.startBusinessDate),
            Variable.withInt(period.endBusinessDateExclusive),
          ],
          readsFrom: {db.saleLines, db.saleReturnLines, db.financialDocuments},
        )
        .getSingle();
    final last = items.isEmpty ? null : items.last;
    final nextCursor = hasMore && last != null
        ? ProductProfitCursor(name: last.name, productId: last.productId)
        : null;
    final totalSales = _money(totals.data['net_sales']);
    final totalCogs = _money(totals.data['net_cogs']);
    return ProductProfitPage(
      period: period,
      items: items,
      nextCursor: nextCursor,
      hasMore: hasMore,
      totalNetSales: totalSales,
      totalNetCogs: totalCogs,
      totalGrossProfit: totalSales - totalCogs,
    );
  }

  Future<ExpenseReport> fetchExpenseReport(ReportPeriod period) async {
    _validatePeriod(period);
    final rows = await db
        .customSelect(
          '''SELECT category_id, category_code_snapshot, category_name_snapshot,
        SUM(amount_minor) AS amount
      FROM expense_entries
      WHERE business_date >= ? AND business_date < ?
      GROUP BY category_id, category_code_snapshot, category_name_snapshot
      ORDER BY category_name_snapshot, category_id''',
          variables: [
            Variable.withInt(period.startBusinessDate),
            Variable.withInt(period.endBusinessDateExclusive),
          ],
          readsFrom: {db.expenseEntries},
        )
        .get();
    final items = rows
        .map(
          (row) => ExpenseCategoryTotal(
            categoryId: row.read<int>('category_id'),
            categoryCode: row.read<String>('category_code_snapshot'),
            categoryName: row.read<String>('category_name_snapshot'),
            amount: _money(row.data['amount']),
          ),
        )
        .toList(growable: false);
    return ExpenseReport(
      period: period,
      total: items.fold(Money.zero, (sum, item) => sum + item.amount),
      byCategory: items,
    );
  }

  Future<ExpenseHistoryPage> fetchExpenseHistory({
    required ReportPeriod period,
    ExpenseHistoryCursor? cursor,
    int? categoryId,
    int limit = 20,
  }) async {
    _validatePeriod(period);
    if (limit <= 0 || limit > 100) {
      throw const ValidationFailure('report_page_limit_invalid');
    }
    final categoryFilter = categoryId == null ? '' : 'AND category_id = ?';
    final cursorFilter = cursor == null
        ? ''
        : 'AND (business_date < ? OR (business_date = ? AND id < ?))';
    final variables = <Variable<Object>>[
      Variable.withInt(period.startBusinessDate),
      Variable.withInt(period.endBusinessDateExclusive),
    ];
    if (categoryId != null) variables.add(Variable.withInt(categoryId));
    if (cursor != null) {
      variables
        ..add(Variable.withInt(cursor.businessDate))
        ..add(Variable.withInt(cursor.businessDate))
        ..add(Variable.withInt(cursor.id));
    }
    variables.add(Variable.withInt(limit + 1));
    final rows = await db
        .customSelect(
          '''SELECT id, document_id, category_code_snapshot, category_name_snapshot,
        amount_minor, business_date, note
      FROM expense_entries
      WHERE business_date >= ? AND business_date < ?
        $categoryFilter $cursorFilter
      ORDER BY business_date DESC, id DESC LIMIT ?''',
          variables: variables,
          readsFrom: {db.expenseEntries},
        )
        .get();
    final hasMore = rows.length > limit;
    final visible = hasMore ? rows.sublist(0, limit) : rows;
    final items = visible
        .map(
          (row) => ExpenseHistoryRow(
            id: row.read<int>('id'),
            documentId: row.read<int>('document_id'),
            categoryCode: row.read<String>('category_code_snapshot'),
            categoryName: row.read<String>('category_name_snapshot'),
            amount: _money(row.data['amount_minor']),
            businessDate: row.read<int>('business_date'),
            note: row.read<String>('note'),
          ),
        )
        .toList(growable: false);
    final last = items.isEmpty ? null : items.last;
    return ExpenseHistoryPage(
      items: items,
      hasMore: hasMore,
      nextCursor: hasMore && last != null
          ? ExpenseHistoryCursor(businessDate: last.businessDate, id: last.id)
          : null,
    );
  }

  Future<CashFlowReport> fetchCashFlowReport(ReportPeriod period) async {
    _validatePeriod(period);
    final row = await db
        .customSelect(
          '''SELECT COALESCE(SUM(CASE WHEN c.delta_minor > 0 THEN c.delta_minor ELSE 0 END), 0) AS inflows,
        COALESCE(SUM(CASE WHEN c.delta_minor < 0 THEN -c.delta_minor ELSE 0 END), 0) AS outflows
      FROM cash_entries c JOIN financial_documents d ON d.id = c.document_id
      WHERE d.business_date >= ? AND d.business_date < ?''',
          variables: [
            Variable.withInt(period.startBusinessDate),
            Variable.withInt(period.endBusinessDateExclusive),
          ],
          readsFrom: {db.cashEntries, db.financialDocuments},
        )
        .getSingle();
    final inflows = _money(row.data['inflows']);
    final outflows = _money(row.data['outflows']);
    return CashFlowReport(
      period: period,
      inflows: inflows,
      outflows: outflows,
      netMovement: inflows - outflows,
    );
  }

  Future<ReconciliationReport> fetchReconciliationReport(
    ReportPeriod period,
  ) async {
    _validatePeriod(period);
    final row = await _dailyTotals(period);
    return ReconciliationReport(
      period: period,
      stockShortages: _money(row['stock_shortage_minor']),
      stockSurpluses: _money(row['stock_surplus_minor']),
      cashShortages: _money(row['cash_shortage_minor']),
      cashSurpluses: _money(row['cash_surplus_minor']),
    );
  }

  Future<Map<String, Object?>> _dailyTotals(ReportPeriod period) async {
    return (db.customSelect(
      '''SELECT
        COALESCE(SUM(gross_sales_minor), 0) AS gross_sales_minor,
        COALESCE(SUM(sales_discount_minor), 0) AS sales_discount_minor,
        COALESCE(SUM(sales_return_minor), 0) AS sales_return_minor,
        COALESCE(SUM(net_cogs_minor), 0) AS net_cogs_minor,
        COALESCE(SUM(cogs_reversed_minor), 0) AS cogs_reversed_minor,
        COALESCE(SUM(purchase_net_minor), 0) AS purchase_net_minor,
        COALESCE(SUM(purchase_return_settlement_minor), 0) AS purchase_return_settlement_minor,
        COALESCE(SUM(customer_collection_minor), 0) AS customer_collection_minor,
        COALESCE(SUM(business_expense_minor), 0) AS business_expense_minor,
        COALESCE(SUM(stock_shortage_minor), 0) AS stock_shortage_minor,
        COALESCE(SUM(stock_surplus_minor), 0) AS stock_surplus_minor,
        COALESCE(SUM(cash_shortage_minor), 0) AS cash_shortage_minor,
        COALESCE(SUM(cash_surplus_minor), 0) AS cash_surplus_minor
      FROM financial_daily_summaries
      WHERE business_date >= ? AND business_date < ?''',
      variables: [
        Variable.withInt(period.startBusinessDate),
        Variable.withInt(period.endBusinessDateExclusive),
      ],
      readsFrom: {db.financialDailySummaries},
    )).getSingle().then((row) => row.data);
  }

  static Money _money(Object? value) =>
      Money(value is int ? value : (value as num?)?.toInt() ?? 0);

  static void _validatePeriod(ReportPeriod period) {
    if (period.startBusinessDate < 0 ||
        period.endBusinessDateExclusive < period.startBusinessDate) {
      throw const ValidationFailure('report_period_invalid');
    }
  }
}
