/// Backend read models and cursors exposed to future feature controllers.
///
/// These models intentionally do not expose Drift rows, SQL or financial
/// formulas to the UI layer.
final class LatestActualPurchasePrice {
  const LatestActualPurchasePrice({
    required this.sourceLineId,
    required this.unitCode,
    required this.currencyCode,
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
  final int actualUnitPriceMinor;
  final int lineNetAmountMinor;
  final int receivedQuantityMilli;
  final int businessDate;
  final int effectiveAtEpoch;
  final int postingSequence;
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
    required this.sourceSequence,
  });

  final int partyId;
  final int receivableMinor;
  final int payableMinor;
  final int creditMinor;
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

