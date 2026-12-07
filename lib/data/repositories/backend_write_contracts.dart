/// One posted commercial purchase line used by the Phase 3.2 price adapter.
///
/// This is not a purchase command. The future approved purchase command must
/// supply its line facts in the same transaction as the document and effects.
final class PostedPurchasePriceLine {
  const PostedPurchasePriceLine({
    required this.productId,
    required this.sourceLineId,
    required this.unitCode,
    required this.currencyCode,
    required this.actualUnitPriceMinor,
    required this.lineNetAmountMinor,
    required this.receivedQuantityMilli,
    required this.businessDate,
    required this.effectiveAtEpoch,
    required this.postingSequence,
    required this.postedAtEpoch,
    this.isCommercial = true,
  });

  final int productId;
  final String sourceLineId;
  final String unitCode;
  final String currencyCode;
  final int actualUnitPriceMinor;
  final int lineNetAmountMinor;
  final int receivedQuantityMilli;
  final int businessDate;
  final int effectiveAtEpoch;
  final int postingSequence;
  final int postedAtEpoch;
  final bool isCommercial;
}

final class PostedPurchasePriceResult {
  const PostedPurchasePriceResult({
    required this.operationId,
    required this.eventIds,
    required this.wasExisting,
  });

  final String operationId;
  final List<int> eventIds;
  final bool wasExisting;
}

/// Exact base-unit price representation. It deliberately remains rational so
/// a carton price is never silently rounded into a piece price.
final class BaseUnitPrice {
  const BaseUnitPrice({
    required this.numeratorMinor,
    required this.denominator,
  });

  final int numeratorMinor;
  final int denominator;
}
