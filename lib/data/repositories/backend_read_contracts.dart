/// Backend read models and cursors exposed to future feature controllers.
///
/// These models intentionally do not expose Drift rows, SQL or financial
/// formulas to the UI layer.
final class LatestActualPurchasePrice {
  const LatestActualPurchasePrice({
    required this.sourceLineId,
    required this.unitCode,
    required this.currencyCode,
    required this.conversionNumerator,
    required this.conversionDenominator,
    required this.baseUnitPriceNumeratorMinor,
    required this.baseUnitPriceDenominator,
    required this.actualUnitPriceMinor,
    required this.lineNetAmountMinor,
    required this.receivedQuantityMilli,
    required this.businessDate,
    required this.effectiveAtEpoch,
    required this.postingSequence,
  });

  final String sourceLineId;
  final String unitCode;
  final String currencyCode;
  final int conversionNumerator;
  final int conversionDenominator;
  final int baseUnitPriceNumeratorMinor;
  final int baseUnitPriceDenominator;
  final int actualUnitPriceMinor;
  final int lineNetAmountMinor;
  final int receivedQuantityMilli;
  final int businessDate;
  final int effectiveAtEpoch;
  final int postingSequence;
}

/// Cursor for deterministic product catalog search.
final class ProductSearchCursor {
  const ProductSearchCursor({required this.normalizedName, required this.id});

  final String normalizedName;
  final int id;
}

final class ProductSearchPage {
  const ProductSearchPage({
    required this.items,
    required this.nextCursor,
    required this.hasMore,
  });

  final List<ProductPriceSnapshot> items;
  final ProductSearchCursor? nextCursor;
  final bool hasMore;
}

/// Cursor for deterministic party catalog search.
final class PartySearchCursor {
  const PartySearchCursor({required this.normalizedName, required this.id});

  final String normalizedName;
  final int id;
}

final class PartySummary {
  const PartySummary({
    required this.id,
    required this.code,
    required this.name,
    required this.kind,
    required this.phone,
    required this.active,
  });

  final int id;
  final String code;
  final String name;
  final String kind;
  final String? phone;
  final bool active;
}

final class PartySearchPage {
  const PartySearchPage({
    required this.items,
    required this.nextCursor,
    required this.hasMore,
  });

  final List<PartySummary> items;
  final PartySearchCursor? nextCursor;
  final bool hasMore;
}

final class StockLocationSummary {
  const StockLocationSummary({
    required this.id,
    required this.code,
    required this.name,
    required this.isDefault,
    required this.active,
  });

  final int id;
  final String code;
  final String name;
  final bool isDefault;
  final bool active;
}

final class ProductPriceSnapshot {
  const ProductPriceSnapshot({
    required this.productId,
    required this.code,
    required this.name,
    required this.baseUnitCode,
    required this.defaultPurchasePriceMinor,
    required this.latestActualPurchasePrice,
  });

  final int productId;
  final String code;
  final String name;
  final String baseUnitCode;
  final int? defaultPurchasePriceMinor;
  final LatestActualPurchasePrice? latestActualPurchasePrice;
}

final class StockBalanceSnapshot {
  const StockBalanceSnapshot({
    required this.productId,
    required this.locationId,
    required this.quantityMilli,
    required this.carryingCostMinor,
    required this.sourceSequence,
  });

  final int productId;
  final int locationId;
  final int quantityMilli;
  final int carryingCostMinor;
  final int sourceSequence;
}

final class PartyBalanceSnapshot {
  const PartyBalanceSnapshot({
    required this.partyId,
    required this.receivableMinor,
    required this.payableMinor,
    required this.creditMinor,
    required this.supplierAdvanceMinor,
    required this.sourceSequence,
  });

  final int partyId;
  final int receivableMinor;
  final int payableMinor;
  final int creditMinor;
  final int supplierAdvanceMinor;
  final int sourceSequence;
}

final class DocumentHistoryCursor {
  const DocumentHistoryCursor({
    required this.effectiveAtEpoch,
    required this.postingSequence,
    required this.id,
  });

  final int effectiveAtEpoch;
  final int postingSequence;
  final int id;
}

final class DocumentHistoryEntry {
  const DocumentHistoryEntry({
    required this.id,
    required this.externalId,
    required this.documentType,
    required this.businessDate,
    required this.effectiveAtEpoch,
    required this.postingSequence,
    required this.partyId,
    required this.totalMinor,
    required this.status,
  });

  final int id;
  final String externalId;
  final String documentType;
  final int businessDate;
  final int effectiveAtEpoch;
  final int postingSequence;
  final int? partyId;
  final int totalMinor;
  final String status;
}

final class DocumentHistoryPage {
  const DocumentHistoryPage({
    required this.items,
    required this.nextCursor,
    required this.hasMore,
  });

  final List<DocumentHistoryEntry> items;
  final DocumentHistoryCursor? nextCursor;
  final bool hasMore;
}
