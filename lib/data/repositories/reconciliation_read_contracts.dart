import '../../core/money/money.dart';

final class ReconciliationProductOption {
  const ReconciliationProductOption({
    required this.productId,
    required this.name,
    required this.code,
    required this.unitCode,
    required this.expectedQuantity,
    required this.isExistingPositiveStock,
  });

  final int productId;
  final String name;
  final String code;
  final String unitCode;
  final Quantity expectedQuantity;
  final bool isExistingPositiveStock;
}

final class ReconciliationProductPage {
  const ReconciliationProductPage({required this.items, required this.hasMore});
  final List<ReconciliationProductOption> items;
  final bool hasMore;
}

final class CashReconciliationExpected {
  const CashReconciliationExpected({
    required this.cashboxCode,
    required this.expectedBalance,
    required this.sourceSequence,
  });

  final String cashboxCode;
  final Money expectedBalance;
  final int sourceSequence;
}

final class LatestCashReconciliation {
  const LatestCashReconciliation({
    required this.businessDate,
    required this.expectedBalance,
    required this.actualBalance,
    required this.variance,
    required this.status,
  });

  final int businessDate;
  final Money expectedBalance;
  final Money actualBalance;
  final Money variance;
  final String status;
}
