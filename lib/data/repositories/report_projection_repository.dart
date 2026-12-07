import 'package:drift/drift.dart';

import '../../core/errors/app_error.dart';
import '../../core/money/money.dart';
import '../database/app_database.dart';

/// Maintains the exact, rebuildable daily facts used by reports.
///
/// The projection is deliberately a reporting cache, not a second accounting
/// ledger. Canonical documents, lines, cash entries and journal lines remain
/// the source of truth and this projection can be rebuilt in one set-based SQL
/// operation after an interrupted migration or a repair request.
final class ReportProjectionRepository {
  ReportProjectionRepository(this.db);

  final AppDatabase db;

  static Future<void> applyDocument(AppDatabase db, int documentId) async {
    final document = await (db.select(
      db.financialDocuments,
    )..where((t) => t.id.equals(documentId))).getSingleOrNull();
    if (document == null) {
      throw const DatabaseFailure('report_document_missing');
    }

    var delta = _DailyDelta.zero(document.businessDate);
    switch (document.documentType) {
      case 'sale':
        final cogs = await _sum(
          db,
          'SELECT COALESCE(SUM(cost_of_goods_sold_minor), 0) AS total '
          'FROM sale_lines WHERE document_id = ?',
          documentId,
        );
        delta = delta.copyWith(
          grossSales: document.grossTotalMinor,
          salesDiscount: document.discountTotalMinor,
          netCogs: cogs,
        );
      case 'purchase':
        delta = delta.copyWith(purchaseNet: document.netTotalMinor);
      case 'purchase_return':
        final settlement = await _sum(
          db,
          'SELECT COALESCE(SUM(settlement_minor), 0) AS total '
          'FROM purchase_return_lines WHERE document_id = ?',
          documentId,
        );
        delta = delta.copyWith(purchaseReturnSettlement: settlement);
      case 'sale_return':
        final values = await db
            .customSelect(
              'SELECT COALESCE(SUM(settlement_minor), 0) AS settlement, '
              'COALESCE(SUM(reversed_cost_minor), 0) AS reversed_cost '
              'FROM sale_return_lines WHERE document_id = ?',
              variables: [Variable.withInt(documentId)],
            )
            .getSingle();
        delta = delta.copyWith(
          salesReturn: _readInt(values.data['settlement']),
          cogsReversed: _readInt(values.data['reversed_cost']),
        );
      case 'expense':
        final amount = await _sum(
          db,
          'SELECT amount_minor AS total FROM expense_entries '
          'WHERE document_id = ?',
          documentId,
        );
        delta = delta.copyWith(businessExpense: amount);
      case 'owner_withdrawal':
        final amount = await _sum(
          db,
          'SELECT amount_minor AS total FROM owner_withdrawals '
          'WHERE document_id = ?',
          documentId,
        );
        delta = delta.copyWith(ownerWithdrawal: amount);
    }

    final cashRows = await db
        .customSelect(
          'SELECT entry_kind, delta_minor FROM cash_entries WHERE document_id = ?',
          variables: [Variable.withInt(documentId)],
        )
        .get();
    for (final row in cashRows) {
      final kind = row.read<String>('entry_kind');
      final amount = row.read<int>('delta_minor');
      final positive = amount > 0 ? amount : 0;
      final negative = amount < 0 ? -amount : 0;
      switch (kind) {
        case 'sale_receipt':
          delta = delta.copyWith(
            salesCashInflow: _checkedAdd(delta.salesCashInflow, positive),
          );
        case 'customer_collection':
          delta = delta.copyWith(
            customerCollection: _checkedAdd(delta.customerCollection, positive),
          );
        case 'purchase_payment':
          delta = delta.copyWith(
            purchaseCashOutflow: _checkedAdd(
              delta.purchaseCashOutflow,
              negative,
            ),
          );
        case 'supplier_payment':
          delta = delta.copyWith(
            supplierPayment: _checkedAdd(delta.supplierPayment, negative),
          );
        case 'customer_return_cash_refund':
          delta = delta.copyWith(
            saleReturnCashRefund: _checkedAdd(
              delta.saleReturnCashRefund,
              negative,
            ),
          );
        case 'supplier_return_cash_refund':
          delta = delta.copyWith(
            purchaseReturnCashRefund: _checkedAdd(
              delta.purchaseReturnCashRefund,
              negative,
            ),
          );
        case 'cash_funding':
          delta = delta.copyWith(
            cashFunding: _checkedAdd(delta.cashFunding, positive),
          );
      }
    }

    final journalRows = await db
        .customSelect(
          'SELECT account_role, debit_minor, credit_minor '
          'FROM journal_lines WHERE journal_entry_id IN '
          '(SELECT id FROM journal_entries WHERE document_id = ?)',
          variables: [Variable.withInt(documentId)],
        )
        .get();
    for (final row in journalRows) {
      final amount = row.read<int>('debit_minor') > 0
          ? row.read<int>('debit_minor')
          : row.read<int>('credit_minor');
      switch (row.read<String>('account_role')) {
        case 'stock_shortage_expense':
          delta = delta.copyWith(
            stockShortage: _checkedAdd(delta.stockShortage, amount),
          );
        case 'stock_surplus_adjustment':
          delta = delta.copyWith(
            stockSurplus: _checkedAdd(delta.stockSurplus, amount),
          );
        case 'cash_shortage_variance':
          delta = delta.copyWith(
            cashShortage: _checkedAdd(delta.cashShortage, amount),
          );
        case 'cash_surplus_variance':
          delta = delta.copyWith(
            cashSurplus: _checkedAdd(delta.cashSurplus, amount),
          );
      }
    }

    await _applyDelta(db, delta);
  }

  /// Rebuilds all rows from canonical facts in a single bounded database job.
  Future<void> rebuild() async {
    await db.transaction(() async {
      await db.customStatement('DELETE FROM financial_daily_summaries');
      await db.customStatement(_rebuildSql);
    });
  }

  static Future<void> _applyDelta(AppDatabase db, _DailyDelta delta) async {
    if (delta.isZero) return;
    final existing =
        await (db.select(db.financialDailySummaries)
              ..where((t) => t.businessDate.equals(delta.businessDate)))
            .getSingleOrNull();
    if (existing != null) {
      for (final pair in [
        (existing.grossSalesMinor, delta.grossSales),
        (existing.salesDiscountMinor, delta.salesDiscount),
        (existing.salesReturnMinor, delta.salesReturn),
        (existing.netCogsMinor, delta.netCogs),
        (existing.cogsReversedMinor, delta.cogsReversed),
        (existing.purchaseNetMinor, delta.purchaseNet),
        (
          existing.purchaseReturnSettlementMinor,
          delta.purchaseReturnSettlement,
        ),
        (existing.salesCashInflowMinor, delta.salesCashInflow),
        (existing.customerCollectionMinor, delta.customerCollection),
        (existing.purchaseCashOutflowMinor, delta.purchaseCashOutflow),
        (existing.supplierPaymentMinor, delta.supplierPayment),
        (existing.saleReturnCashRefundMinor, delta.saleReturnCashRefund),
        (
          existing.purchaseReturnCashRefundMinor,
          delta.purchaseReturnCashRefund,
        ),
        (existing.cashFundingMinor, delta.cashFunding),
        (existing.businessExpenseMinor, delta.businessExpense),
        (existing.ownerWithdrawalMinor, delta.ownerWithdrawal),
        (existing.stockShortageMinor, delta.stockShortage),
        (existing.stockSurplusMinor, delta.stockSurplus),
        (existing.cashShortageMinor, delta.cashShortage),
        (existing.cashSurplusMinor, delta.cashSurplus),
      ]) {
        _checkedAdd(pair.$1, pair.$2);
      }
    }
    await db.customStatement(
      '''INSERT INTO financial_daily_summaries (
        business_date, gross_sales_minor, sales_discount_minor,
        sales_return_minor, net_cogs_minor, cogs_reversed_minor,
        purchase_net_minor, purchase_return_settlement_minor,
        sales_cash_inflow_minor, customer_collection_minor,
        purchase_cash_outflow_minor, supplier_payment_minor,
        sale_return_cash_refund_minor, purchase_return_cash_refund_minor,
        cash_funding_minor, business_expense_minor, owner_withdrawal_minor,
        stock_shortage_minor, stock_surplus_minor, cash_shortage_minor,
        cash_surplus_minor, updated_at_epoch
      ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
      ON CONFLICT(business_date) DO UPDATE SET
        gross_sales_minor = gross_sales_minor + excluded.gross_sales_minor,
        sales_discount_minor = sales_discount_minor + excluded.sales_discount_minor,
        sales_return_minor = sales_return_minor + excluded.sales_return_minor,
        net_cogs_minor = net_cogs_minor + excluded.net_cogs_minor,
        cogs_reversed_minor = cogs_reversed_minor + excluded.cogs_reversed_minor,
        purchase_net_minor = purchase_net_minor + excluded.purchase_net_minor,
        purchase_return_settlement_minor = purchase_return_settlement_minor + excluded.purchase_return_settlement_minor,
        sales_cash_inflow_minor = sales_cash_inflow_minor + excluded.sales_cash_inflow_minor,
        customer_collection_minor = customer_collection_minor + excluded.customer_collection_minor,
        purchase_cash_outflow_minor = purchase_cash_outflow_minor + excluded.purchase_cash_outflow_minor,
        supplier_payment_minor = supplier_payment_minor + excluded.supplier_payment_minor,
        sale_return_cash_refund_minor = sale_return_cash_refund_minor + excluded.sale_return_cash_refund_minor,
        purchase_return_cash_refund_minor = purchase_return_cash_refund_minor + excluded.purchase_return_cash_refund_minor,
        cash_funding_minor = cash_funding_minor + excluded.cash_funding_minor,
        business_expense_minor = business_expense_minor + excluded.business_expense_minor,
        owner_withdrawal_minor = owner_withdrawal_minor + excluded.owner_withdrawal_minor,
        stock_shortage_minor = stock_shortage_minor + excluded.stock_shortage_minor,
        stock_surplus_minor = stock_surplus_minor + excluded.stock_surplus_minor,
        cash_shortage_minor = cash_shortage_minor + excluded.cash_shortage_minor,
        cash_surplus_minor = cash_surplus_minor + excluded.cash_surplus_minor,
        updated_at_epoch = excluded.updated_at_epoch''',
      [
        delta.businessDate,
        ...delta.values,
        DateTime.now().millisecondsSinceEpoch,
      ],
    );
  }

  static Future<int> _sum(AppDatabase db, String sql, int documentId) async {
    final row = await db
        .customSelect(sql, variables: [Variable.withInt(documentId)])
        .getSingle();
    return _readInt(row.data['total']);
  }

  static int _readInt(Object? value) =>
      value is int ? value : (value as num?)?.toInt() ?? 0;

  static int _checkedAdd(int left, int right) {
    final result = left + right;
    if (result < 0 || result > Money.maxMinorUnits) {
      throw const DatabaseFailure('report_projection_overflow');
    }
    return result;
  }

  static const _rebuildSql = '''
INSERT INTO financial_daily_summaries (
  business_date, gross_sales_minor, sales_discount_minor, sales_return_minor,
  net_cogs_minor, cogs_reversed_minor, purchase_net_minor,
  purchase_return_settlement_minor, sales_cash_inflow_minor,
  customer_collection_minor, purchase_cash_outflow_minor,
  supplier_payment_minor, sale_return_cash_refund_minor,
  purchase_return_cash_refund_minor, cash_funding_minor,
  business_expense_minor, owner_withdrawal_minor, stock_shortage_minor,
  stock_surplus_minor, cash_shortage_minor, cash_surplus_minor,
  updated_at_epoch
)
SELECT business_date, SUM(gross_sales_minor), SUM(sales_discount_minor),
  SUM(sales_return_minor), SUM(net_cogs_minor), SUM(cogs_reversed_minor),
  SUM(purchase_net_minor), SUM(purchase_return_settlement_minor),
  SUM(sales_cash_inflow_minor), SUM(customer_collection_minor),
  SUM(purchase_cash_outflow_minor), SUM(supplier_payment_minor),
  SUM(sale_return_cash_refund_minor), SUM(purchase_return_cash_refund_minor),
  SUM(cash_funding_minor), SUM(business_expense_minor), SUM(owner_withdrawal_minor),
  SUM(stock_shortage_minor), SUM(stock_surplus_minor), SUM(cash_shortage_minor),
  SUM(cash_surplus_minor), strftime('%s','now') * 1000
FROM (
  SELECT business_date, gross_total_minor AS gross_sales_minor,
    discount_total_minor AS sales_discount_minor, 0 AS sales_return_minor,
    COALESCE((SELECT SUM(cost_of_goods_sold_minor) FROM sale_lines sl WHERE sl.document_id = d.id), 0) AS net_cogs_minor,
    0 AS cogs_reversed_minor, 0 AS purchase_net_minor, 0 AS purchase_return_settlement_minor,
    0 AS sales_cash_inflow_minor, 0 AS customer_collection_minor, 0 AS purchase_cash_outflow_minor,
    0 AS supplier_payment_minor, 0 AS sale_return_cash_refund_minor, 0 AS purchase_return_cash_refund_minor,
    0 AS cash_funding_minor, 0 AS business_expense_minor, 0 AS owner_withdrawal_minor,
    0 AS stock_shortage_minor, 0 AS stock_surplus_minor, 0 AS cash_shortage_minor, 0 AS cash_surplus_minor
  FROM financial_documents d WHERE document_type = 'sale'
  UNION ALL SELECT business_date, 0, 0, 0, 0, 0, net_total_minor, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 FROM financial_documents WHERE document_type = 'purchase'
  UNION ALL SELECT d.business_date, 0, 0, 0, 0, COALESCE(SUM(l.reversed_cost_minor), 0), 0, 0, 0, 0, 0, 0, COALESCE(SUM(l.settlement_minor), 0), 0, 0, 0, 0, 0, 0, 0, 0 FROM financial_documents d JOIN sale_return_lines l ON l.document_id = d.id WHERE d.document_type = 'sale_return' GROUP BY d.id
  UNION ALL SELECT d.business_date, 0, 0, 0, 0, 0, 0, COALESCE(SUM(l.settlement_minor), 0), 0, 0, 0, 0, 0, COALESCE(SUM(l.settlement_minor), 0), 0, 0, 0, 0, 0, 0, 0 FROM financial_documents d JOIN purchase_return_lines l ON l.document_id = d.id WHERE d.document_type = 'purchase_return' GROUP BY d.id
  UNION ALL SELECT d.business_date, 0, 0, 0, 0, 0, 0, 0,
    SUM(CASE WHEN c.entry_kind = 'sale_receipt' AND c.delta_minor > 0 THEN c.delta_minor ELSE 0 END),
    SUM(CASE WHEN c.entry_kind = 'customer_collection' AND c.delta_minor > 0 THEN c.delta_minor ELSE 0 END),
    SUM(CASE WHEN c.entry_kind = 'purchase_payment' AND c.delta_minor < 0 THEN -c.delta_minor ELSE 0 END),
    SUM(CASE WHEN c.entry_kind = 'supplier_payment' AND c.delta_minor < 0 THEN -c.delta_minor ELSE 0 END),
    SUM(CASE WHEN c.entry_kind = 'customer_return_cash_refund' AND c.delta_minor < 0 THEN -c.delta_minor ELSE 0 END),
    SUM(CASE WHEN c.entry_kind = 'supplier_return_cash_refund' AND c.delta_minor < 0 THEN -c.delta_minor ELSE 0 END),
    SUM(CASE WHEN c.entry_kind = 'cash_funding' AND c.delta_minor > 0 THEN c.delta_minor ELSE 0 END),
    0,
    0,
    0, 0, 0, 0
  FROM financial_documents d JOIN cash_entries c ON c.document_id = d.id GROUP BY d.id
  UNION ALL SELECT d.business_date, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0,
    SUM(CASE WHEN jl.account_role = 'stock_shortage_expense' THEN CASE WHEN jl.debit_minor > 0 THEN jl.debit_minor ELSE jl.credit_minor END ELSE 0 END),
    SUM(CASE WHEN jl.account_role = 'stock_surplus_adjustment' THEN CASE WHEN jl.debit_minor > 0 THEN jl.debit_minor ELSE jl.credit_minor END ELSE 0 END),
    SUM(CASE WHEN jl.account_role = 'cash_shortage_variance' THEN CASE WHEN jl.debit_minor > 0 THEN jl.debit_minor ELSE jl.credit_minor END ELSE 0 END),
    SUM(CASE WHEN jl.account_role = 'cash_surplus_variance' THEN CASE WHEN jl.debit_minor > 0 THEN jl.debit_minor ELSE jl.credit_minor END ELSE 0 END)
  FROM financial_documents d JOIN journal_entries je ON je.document_id = d.id JOIN journal_lines jl ON jl.journal_entry_id = je.id
  WHERE jl.account_role IN ('stock_shortage_expense', 'stock_surplus_adjustment', 'cash_shortage_variance', 'cash_surplus_variance')
  GROUP BY d.id
  UNION ALL SELECT d.business_date, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, e.amount_minor, 0, 0, 0, 0, 0 FROM financial_documents d JOIN expense_entries e ON e.document_id = d.id
  UNION ALL SELECT d.business_date, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, w.amount_minor, 0, 0, 0, 0 FROM financial_documents d JOIN owner_withdrawals w ON w.document_id = d.id
)
GROUP BY business_date;
''';
}

final class _DailyDelta {
  const _DailyDelta({
    required this.businessDate,
    this.grossSales = 0,
    this.salesDiscount = 0,
    this.salesReturn = 0,
    this.netCogs = 0,
    this.cogsReversed = 0,
    this.purchaseNet = 0,
    this.purchaseReturnSettlement = 0,
    this.salesCashInflow = 0,
    this.customerCollection = 0,
    this.purchaseCashOutflow = 0,
    this.supplierPayment = 0,
    this.saleReturnCashRefund = 0,
    this.purchaseReturnCashRefund = 0,
    this.cashFunding = 0,
    this.businessExpense = 0,
    this.ownerWithdrawal = 0,
    this.stockShortage = 0,
    this.stockSurplus = 0,
    this.cashShortage = 0,
    this.cashSurplus = 0,
  });

  const _DailyDelta.zero(int businessDate) : this(businessDate: businessDate);

  final int businessDate;
  final int grossSales;
  final int salesDiscount;
  final int salesReturn;
  final int netCogs;
  final int cogsReversed;
  final int purchaseNet;
  final int purchaseReturnSettlement;
  final int salesCashInflow;
  final int customerCollection;
  final int purchaseCashOutflow;
  final int supplierPayment;
  final int saleReturnCashRefund;
  final int purchaseReturnCashRefund;
  final int cashFunding;
  final int businessExpense;
  final int ownerWithdrawal;
  final int stockShortage;
  final int stockSurplus;
  final int cashShortage;
  final int cashSurplus;

  List<int> get values => [
    grossSales,
    salesDiscount,
    salesReturn,
    netCogs,
    cogsReversed,
    purchaseNet,
    purchaseReturnSettlement,
    salesCashInflow,
    customerCollection,
    purchaseCashOutflow,
    supplierPayment,
    saleReturnCashRefund,
    purchaseReturnCashRefund,
    cashFunding,
    businessExpense,
    ownerWithdrawal,
    stockShortage,
    stockSurplus,
    cashShortage,
    cashSurplus,
  ];

  bool get isZero => values.every((value) => value == 0);

  _DailyDelta copyWith({
    int? grossSales,
    int? salesDiscount,
    int? salesReturn,
    int? netCogs,
    int? cogsReversed,
    int? purchaseNet,
    int? purchaseReturnSettlement,
    int? salesCashInflow,
    int? customerCollection,
    int? purchaseCashOutflow,
    int? supplierPayment,
    int? saleReturnCashRefund,
    int? purchaseReturnCashRefund,
    int? cashFunding,
    int? businessExpense,
    int? ownerWithdrawal,
    int? stockShortage,
    int? stockSurplus,
    int? cashShortage,
    int? cashSurplus,
  }) => _DailyDelta(
    businessDate: businessDate,
    grossSales: grossSales ?? this.grossSales,
    salesDiscount: salesDiscount ?? this.salesDiscount,
    salesReturn: salesReturn ?? this.salesReturn,
    netCogs: netCogs ?? this.netCogs,
    cogsReversed: cogsReversed ?? this.cogsReversed,
    purchaseNet: purchaseNet ?? this.purchaseNet,
    purchaseReturnSettlement:
        purchaseReturnSettlement ?? this.purchaseReturnSettlement,
    salesCashInflow: salesCashInflow ?? this.salesCashInflow,
    customerCollection: customerCollection ?? this.customerCollection,
    purchaseCashOutflow: purchaseCashOutflow ?? this.purchaseCashOutflow,
    supplierPayment: supplierPayment ?? this.supplierPayment,
    saleReturnCashRefund: saleReturnCashRefund ?? this.saleReturnCashRefund,
    purchaseReturnCashRefund:
        purchaseReturnCashRefund ?? this.purchaseReturnCashRefund,
    cashFunding: cashFunding ?? this.cashFunding,
    businessExpense: businessExpense ?? this.businessExpense,
    ownerWithdrawal: ownerWithdrawal ?? this.ownerWithdrawal,
    stockShortage: stockShortage ?? this.stockShortage,
    stockSurplus: stockSurplus ?? this.stockSurplus,
    cashShortage: cashShortage ?? this.cashShortage,
    cashSurplus: cashSurplus ?? this.cashSurplus,
  );
}
