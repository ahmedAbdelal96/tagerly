import '../../core/money/money.dart';

enum SupplierReturnSettlement { supplierCredit, cashRefund }

enum CustomerReturnSettlement { accountCredit, cashRefund }

/// Return inputs contain only the source line and quantity. Prices and
/// discounts are always resolved from the immutable source document.
final class PurchaseReturnLineInput {
  const PurchaseReturnLineInput({
    required this.returnLineId,
    required this.sourcePurchaseLineId,
    required this.quantity,
    this.bonusQuantity = Quantity.zero,
    this.unitCode,
  });

  final String returnLineId;
  final String sourcePurchaseLineId;
  final Quantity quantity;
  final Quantity bonusQuantity;
  final String? unitCode;
}

final class SaleReturnLineInput {
  const SaleReturnLineInput({
    required this.returnLineId,
    required this.sourceSaleLineId,
    required this.quantity,
    this.unitCode,
  });

  final String returnLineId;
  final String sourceSaleLineId;
  final Quantity quantity;
  final String? unitCode;
}

final class PurchaseReturnCommand {
  const PurchaseReturnCommand({
    required this.operationId,
    required this.supplierId,
    required this.lines,
    required this.settlement,
    required this.businessDate,
    required this.effectiveAtEpoch,
    required this.postedAtEpoch,
    this.currencyCode = 'EGP',
    this.locationId,
    this.cashboxCode = 'main',
    this.previewToken,
  });

  final String operationId;
  final int supplierId;
  final List<PurchaseReturnLineInput> lines;
  final SupplierReturnSettlement settlement;
  final String currencyCode;
  final int? locationId;
  final String cashboxCode;
  final int businessDate;
  final int effectiveAtEpoch;
  final int postedAtEpoch;
  final String? previewToken;
}

final class CustomerReturnCommand {
  const CustomerReturnCommand({
    required this.operationId,
    required this.lines,
    required this.settlement,
    required this.businessDate,
    required this.effectiveAtEpoch,
    required this.postedAtEpoch,
    this.customerId,
    this.currencyCode = 'EGP',
    this.locationId,
    this.cashboxCode = 'main',
    this.previewToken,
  });

  final String operationId;
  final int? customerId;
  final List<SaleReturnLineInput> lines;
  final CustomerReturnSettlement settlement;
  final String currencyCode;
  final int? locationId;
  final String cashboxCode;
  final int businessDate;
  final int effectiveAtEpoch;
  final int postedAtEpoch;
  final String? previewToken;
}

final class ReturnPreview {
  const ReturnPreview({
    required this.token,
    required this.total,
    required this.carryingValue,
    required this.locationId,
    required this.lineCount,
  });

  final String token;
  final Money total;
  final Money carryingValue;
  final int locationId;
  final int lineCount;
}

final class ReturnPostingResult {
  const ReturnPostingResult({
    required this.operationId,
    required this.documentId,
    required this.total,
    required this.carryingValue,
    required this.wasExisting,
  });

  final String operationId;
  final int documentId;
  final Money total;
  final Money carryingValue;
  final bool wasExisting;
}
