import '../../core/money/money.dart';

/// Inclusive start and exclusive end business-date range.
final class ReportPeriod {
  const ReportPeriod({
    required this.startBusinessDate,
    required this.endBusinessDateExclusive,
  });

  final int startBusinessDate;
  final int endBusinessDateExclusive;
}

final class ProfitReport {
  const ProfitReport({
    required this.period,
    required this.grossSales,
    required this.salesDiscounts,
    required this.salesReturns,
    required this.netSales,
    required this.netCogs,
    required this.grossProfit,
    required this.businessExpenses,
    required this.stockShortages,
    required this.stockSurpluses,
    required this.cashShortages,
    required this.cashSurpluses,
    required this.otherGains,
    required this.otherLosses,
    required this.netProfit,
  });

  final ReportPeriod period;
  final Money grossSales;
  final Money salesDiscounts;
  final Money salesReturns;
  final Money netSales;
  final Money netCogs;
  final Money grossProfit;
  final Money businessExpenses;
  final Money stockShortages;
  final Money stockSurpluses;
  final Money cashShortages;
  final Money cashSurpluses;
  final Money otherGains;
  final Money otherLosses;
  final Money netProfit;
}

final class DashboardReport {
  const DashboardReport({
    required this.period,
    required this.netSales,
    required this.customerCollections,
    required this.businessExpenses,
    required this.netProfit,
    required this.cashOnHand,
    required this.customerAmountsDue,
    required this.supplierAmountsOwed,
    required this.inventoryValue,
  });

  final ReportPeriod period;
  final Money netSales;
  final Money customerCollections;
  final Money businessExpenses;
  final Money netProfit;
  final Money cashOnHand;
  final Money customerAmountsDue;
  final Money supplierAmountsOwed;
  final Money inventoryValue;
}

final class OperationalTotalsReport {
  const OperationalTotalsReport({
    required this.period,
    required this.salesGross,
    required this.salesDiscounts,
    required this.salesNet,
    required this.salesReturns,
    required this.purchasesNet,
    required this.purchaseReturns,
  });

  final ReportPeriod period;
  final Money salesGross;
  final Money salesDiscounts;
  final Money salesNet;
  final Money salesReturns;
  final Money purchasesNet;
  final Money purchaseReturns;
}

final class ProductProfitCursor {
  const ProductProfitCursor({required this.name, required this.productId});

  final String name;
  final int productId;
}

final class ProductProfitRow {
  const ProductProfitRow({
    required this.productId,
    required this.code,
    required this.name,
    required this.netSoldQuantity,
    required this.netSales,
    required this.netCogs,
    required this.grossProfit,
  });

  final int productId;
  final String code;
  final String name;
  final int netSoldQuantity;
  final Money netSales;
  final Money netCogs;
  final Money grossProfit;
}

final class ProductProfitPage {
  const ProductProfitPage({
    required this.period,
    required this.items,
    required this.nextCursor,
    required this.hasMore,
    required this.totalNetSales,
    required this.totalNetCogs,
    required this.totalGrossProfit,
  });

  final ReportPeriod period;
  final List<ProductProfitRow> items;
  final ProductProfitCursor? nextCursor;
  final bool hasMore;
  final Money totalNetSales;
  final Money totalNetCogs;
  final Money totalGrossProfit;
}

final class ExpenseCategoryTotal {
  const ExpenseCategoryTotal({
    required this.categoryId,
    required this.categoryCode,
    required this.categoryName,
    required this.amount,
  });

  final int categoryId;
  final String categoryCode;
  final String categoryName;
  final Money amount;
}

final class ExpenseReport {
  const ExpenseReport({
    required this.period,
    required this.total,
    required this.byCategory,
  });

  final ReportPeriod period;
  final Money total;
  final List<ExpenseCategoryTotal> byCategory;
}

final class ExpenseHistoryCursor {
  const ExpenseHistoryCursor({required this.businessDate, required this.id});

  final int businessDate;
  final int id;
}

final class ExpenseHistoryRow {
  const ExpenseHistoryRow({
    required this.id,
    required this.documentId,
    required this.categoryCode,
    required this.categoryName,
    required this.amount,
    required this.businessDate,
    required this.note,
  });

  final int id;
  final int documentId;
  final String categoryCode;
  final String categoryName;
  final Money amount;
  final int businessDate;
  final String note;
}

final class ExpenseHistoryPage {
  const ExpenseHistoryPage({
    required this.items,
    required this.nextCursor,
    required this.hasMore,
  });

  final List<ExpenseHistoryRow> items;
  final ExpenseHistoryCursor? nextCursor;
  final bool hasMore;
}

final class CashFlowReport {
  const CashFlowReport({
    required this.period,
    required this.inflows,
    required this.outflows,
    required this.netMovement,
  });

  final ReportPeriod period;
  final Money inflows;
  final Money outflows;
  final Money netMovement;
}

final class ReconciliationReport {
  const ReconciliationReport({
    required this.period,
    required this.stockShortages,
    required this.stockSurpluses,
    required this.cashShortages,
    required this.cashSurpluses,
  });

  final ReportPeriod period;
  final Money stockShortages;
  final Money stockSurpluses;
  final Money cashShortages;
  final Money cashSurpluses;
}
