import '../../core/money/money.dart';

sealed class PurchaseDiscount {
  const PurchaseDiscount();

  const factory PurchaseDiscount.none() = NoPurchaseDiscount;
  const factory PurchaseDiscount.fixed(Money amount) = FixedPurchaseDiscount;
  const factory PurchaseDiscount.percent(int basisPoints) =
      PercentagePurchaseDiscount;
}

final class NoPurchaseDiscount extends PurchaseDiscount {
  const NoPurchaseDiscount();
}

final class FixedPurchaseDiscount extends PurchaseDiscount {
  const FixedPurchaseDiscount(this.amount);

  final Money amount;
}

final class PercentagePurchaseDiscount extends PurchaseDiscount {
  const PercentagePurchaseDiscount(this.basisPoints);

  final int basisPoints;
}

/// Facts needed to record one received purchase line.
///
/// The caller supplies only entered commercial facts. Base quantities, line
/// totals, discount allocation and carrying value are calculated internally.
final class PurchaseLineInput {
  const PurchaseLineInput({
    required this.sourceLineId,
    required this.productId,
    required this.unitCode,
    required this.quantity,
    required this.unitPrice,
    this.bonusQuantity = Quantity.zero,
  });

  final String sourceLineId;
  final int productId;
  final String unitCode;
  final Quantity quantity;
  final Quantity bonusQuantity;
  final Money unitPrice;
}

final class PurchasePostingCommand {
  const PurchasePostingCommand({
    required this.operationId,
    required this.supplierId,
    required this.lines,
    required this.paidAmount,
    required this.businessDate,
    required this.effectiveAtEpoch,
    required this.postedAtEpoch,
    this.currencyCode = 'EGP',
    this.locationId,
    this.cashboxCode = 'main',
    this.discount = const PurchaseDiscount.none(),
  });

  final String operationId;
  final int supplierId;
  final List<PurchaseLineInput> lines;
  final PurchaseDiscount discount;
  final Money paidAmount;
  final String currencyCode;
  final int? locationId;
  final String cashboxCode;
  final int businessDate;
  final int effectiveAtEpoch;
  final int postedAtEpoch;
}

/// Deliberately small result for future presentation callers.
final class PurchasePostingResult {
  const PurchasePostingResult({
    required this.operationId,
    required this.documentId,
    required this.total,
    required this.wasExisting,
  });

  final String operationId;
  final int documentId;
  final Money total;
  final bool wasExisting;
}

final class SupplierPaymentCommand {
  const SupplierPaymentCommand({
    required this.operationId,
    required this.supplierId,
    required this.amount,
    required this.businessDate,
    required this.effectiveAtEpoch,
    required this.postedAtEpoch,
    this.currencyCode = 'EGP',
    this.cashboxCode = 'main',
  });

  final String operationId;
  final int supplierId;
  final Money amount;
  final String currencyCode;
  final String cashboxCode;
  final int businessDate;
  final int effectiveAtEpoch;
  final int postedAtEpoch;
}

final class SupplierPaymentResult {
  const SupplierPaymentResult({
    required this.operationId,
    required this.documentId,
    required this.amount,
    required this.wasExisting,
  });

  final String operationId;
  final int documentId;
  final Money amount;
  final bool wasExisting;
}

enum CashFundingSource { ownerCapital, borrowing }

final class CashFundingCommand {
  const CashFundingCommand({
    required this.operationId,
    required this.amount,
    required this.source,
    required this.businessDate,
    required this.effectiveAtEpoch,
    required this.postedAtEpoch,
    this.currencyCode = 'EGP',
    this.cashboxCode = 'main',
  });

  final String operationId;
  final Money amount;
  final CashFundingSource source;
  final String currencyCode;
  final String cashboxCode;
  final int businessDate;
  final int effectiveAtEpoch;
  final int postedAtEpoch;
}

final class CashFundingResult {
  const CashFundingResult({
    required this.operationId,
    required this.documentId,
    required this.amount,
    required this.wasExisting,
  });

  final String operationId;
  final int documentId;
  final Money amount;
  final bool wasExisting;
}
