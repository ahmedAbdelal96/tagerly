import '../../core/money/money.dart';

/// One screen submits actual quantities only. Null means the row was left
/// blank and is intentionally different from an explicit zero.
final class StockReconciliationLineInput {
  const StockReconciliationLineInput({
    required this.productId,
    this.actualQuantity,
  });

  final int productId;
  final Quantity? actualQuantity;
}

final class StockReconciliationCommand {
  const StockReconciliationCommand({
    required this.operationId,
    required this.locationId,
    required this.lines,
    required this.businessDate,
    required this.effectiveAtEpoch,
    required this.postedAtEpoch,
    this.currencyCode = 'EGP',
  });

  final String operationId;
  final int locationId;
  final List<StockReconciliationLineInput> lines;
  final int businessDate;
  final int effectiveAtEpoch;
  final int postedAtEpoch;
  final String currencyCode;
}

final class CashReconciliationCommand {
  const CashReconciliationCommand({
    required this.operationId,
    required this.cashboxCode,
    required this.actualBalance,
    required this.businessDate,
    required this.effectiveAtEpoch,
    required this.postedAtEpoch,
    this.currencyCode = 'EGP',
  });

  final String operationId;
  final String cashboxCode;
  final Money actualBalance;
  final int businessDate;
  final int effectiveAtEpoch;
  final int postedAtEpoch;
  final String currencyCode;
}

final class StockReconciliationConfirmation {
  const StockReconciliationConfirmation({
    required this.operationId,
    required this.documentId,
    required this.postedAtEpoch,
  });

  final String operationId;
  final int documentId;
  final int postedAtEpoch;
}

final class CashReconciliationConfirmation {
  const CashReconciliationConfirmation({
    required this.operationId,
    required this.documentId,
    required this.postedAtEpoch,
  });

  final String operationId;
  final int documentId;
  final int postedAtEpoch;
}

final class StockReconciliationLine {
  const StockReconciliationLine({
    required this.productId,
    required this.unitCode,
    required this.expectedQuantity,
    required this.actualQuantity,
    required this.varianceQuantity,
    required this.requiresPolicyApproval,
  });

  final int productId;
  final String unitCode;
  final Quantity expectedQuantity;
  final Quantity? actualQuantity;
  final Quantity? varianceQuantity;
  final bool requiresPolicyApproval;
}

final class StockReconciliationResult {
  const StockReconciliationResult({
    required this.operationId,
    required this.documentId,
    required this.status,
    required this.lines,
    required this.wasExisting,
  });

  final String operationId;
  final int documentId;
  final String status;
  final List<StockReconciliationLine> lines;
  final bool wasExisting;
}

final class CashReconciliationResult {
  const CashReconciliationResult({
    required this.operationId,
    required this.documentId,
    required this.expectedBalance,
    required this.actualBalance,
    required this.variance,
    required this.status,
    required this.wasExisting,
  });

  final String operationId;
  final int documentId;
  final Money expectedBalance;
  final Money actualBalance;
  final Money variance;
  final String status;
  final bool wasExisting;
}
