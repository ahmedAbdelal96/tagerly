import '../../core/money/money.dart';

sealed class SaleDiscount {
  const SaleDiscount();

  const factory SaleDiscount.none() = NoSaleDiscount;
  const factory SaleDiscount.fixed(Money amount) = FixedSaleDiscount;
  const factory SaleDiscount.percent(int basisPoints) = PercentageSaleDiscount;
}

final class NoSaleDiscount extends SaleDiscount {
  const NoSaleDiscount();
}

final class FixedSaleDiscount extends SaleDiscount {
  const FixedSaleDiscount(this.amount);

  final Money amount;
}

final class PercentageSaleDiscount extends SaleDiscount {
  const PercentageSaleDiscount(this.basisPoints);

  final int basisPoints;
}

final class SaleLineInput {
  const SaleLineInput({
    required this.sourceLineId,
    required this.productId,
    required this.unitCode,
    required this.quantity,
    this.priceOverride,
  });

  final String sourceLineId;
  final int productId;
  final String unitCode;
  final Quantity quantity;
  final Money? priceOverride;
}

final class SalePostingCommand {
  const SalePostingCommand({
    required this.operationId,
    required this.priceListId,
    required this.lines,
    required this.paidAmount,
    required this.businessDate,
    required this.effectiveAtEpoch,
    required this.postedAtEpoch,
    this.customerId,
    this.locationId,
    this.currencyCode = 'EGP',
    this.cashboxCode = 'main',
    this.discount = const SaleDiscount.none(),
    this.customerCreditApplied = Money.zero,
    this.previewToken,
  });

  final String operationId;
  final int? customerId;
  final int priceListId;
  final List<SaleLineInput> lines;
  final SaleDiscount discount;
  final Money paidAmount;
  final String currencyCode;
  final int? locationId;
  final String cashboxCode;
  final Money customerCreditApplied;
  final int businessDate;
  final int effectiveAtEpoch;
  final int postedAtEpoch;
  final String? previewToken;
}

final class SalePreview {
  const SalePreview({
    required this.token,
    required this.total,
    required this.paidAmount,
    required this.amountDue,
    required this.customerCredit,
    required this.customerCreditApplied,
    required this.locationId,
  });

  final String token;
  final Money total;
  final Money paidAmount;
  final Money amountDue;
  final Money customerCredit;
  final Money customerCreditApplied;
  final int locationId;
}

final class SalePostingResult {
  const SalePostingResult({
    required this.operationId,
    required this.documentId,
    required this.total,
    required this.costOfGoodsSold,
    required this.grossProfit,
    required this.amountDue,
    required this.customerCredit,
    required this.wasExisting,
  });

  final String operationId;
  final int documentId;
  final Money total;
  final Money costOfGoodsSold;
  final Money grossProfit;
  final Money amountDue;
  final Money customerCredit;
  final bool wasExisting;
}

final class CustomerCollectionCommand {
  const CustomerCollectionCommand({
    required this.operationId,
    required this.customerId,
    required this.amount,
    required this.businessDate,
    required this.effectiveAtEpoch,
    required this.postedAtEpoch,
    this.currencyCode = 'EGP',
    this.cashboxCode = 'main',
    this.note,
  });

  final String operationId;
  final int customerId;
  final Money amount;
  final String currencyCode;
  final String cashboxCode;
  final int businessDate;
  final int effectiveAtEpoch;
  final int postedAtEpoch;
  final String? note;
}

final class CustomerCollectionPreview {
  const CustomerCollectionPreview({
    required this.amount,
    required this.amountOwedBefore,
    required this.amountOwedAfter,
    required this.customerCreditAfter,
  });

  final Money amount;
  final Money amountOwedBefore;
  final Money amountOwedAfter;
  final Money customerCreditAfter;
}

final class CustomerCollectionResult {
  const CustomerCollectionResult({
    required this.operationId,
    required this.documentId,
    required this.amount,
    required this.amountApplied,
    required this.customerCredit,
    required this.wasExisting,
  });

  final String operationId;
  final int documentId;
  final Money amount;
  final Money amountApplied;
  final Money customerCredit;
  final bool wasExisting;
}
