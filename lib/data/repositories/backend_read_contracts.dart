/// Backend read models and cursors exposed to future feature controllers.
///
/// These models intentionally do not expose Drift rows, SQL or financial
/// formulas to the UI layer.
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

final class PartyDetails {
  const PartyDetails({
    required this.party,
    required this.address,
    required this.balance,
  });

  final PartySummary party;
  final String? address;
  final PartyBalanceSnapshot? balance;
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
    required this.purchasePriceMinor,
    required this.purchasePriceUnitCode,
    this.availableQuantityMilli = 0,
  });

  final int productId;
  final String code;
  final String name;
  final String baseUnitCode;

  /// One practical price for purchase entry. It is the latest valid
  /// commercial price, falling back to the configured default when no actual
  /// purchase exists. Internal source facts and carrying cost stay in SQLite.
  final int? purchasePriceMinor;
  final String purchasePriceUnitCode;
  final int availableQuantityMilli;
}

final class ProductUnitSummary {
  const ProductUnitSummary({
    required this.unitCode,
    required this.conversionNumerator,
    required this.conversionDenominator,
    required this.isBase,
    required this.active,
  });

  final String unitCode;
  final int conversionNumerator;
  final int conversionDenominator;
  final bool isBase;
  final bool active;
}

final class ProductPriceTierSummary {
  const ProductPriceTierSummary({
    required this.priceListId,
    required this.priceListName,
    required this.priceListKind,
    required this.unitCode,
    required this.priceMinor,
    required this.active,
  });

  final int priceListId;
  final String priceListName;
  final String priceListKind;
  final String unitCode;
  final int priceMinor;
  final bool active;
}

final class ProductMovementSummary {
  const ProductMovementSummary({
    required this.documentType,
    required this.externalId,
    required this.businessDate,
    required this.quantityDeltaMilli,
    required this.carryingValueDeltaMinor,
  });

  final String documentType;
  final String externalId;
  final int businessDate;
  final int quantityDeltaMilli;
  final int carryingValueDeltaMinor;
}

final class ProductDetails {
  const ProductDetails({
    required this.product,
    required this.active,
    required this.defaultPurchasePriceMinor,
    required this.units,
    required this.priceTiers,
    required this.movements,
  });

  final ProductPriceSnapshot product;
  final bool active;
  final int? defaultPurchasePriceMinor;
  final List<ProductUnitSummary> units;
  final List<ProductPriceTierSummary> priceTiers;
  final List<ProductMovementSummary> movements;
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
