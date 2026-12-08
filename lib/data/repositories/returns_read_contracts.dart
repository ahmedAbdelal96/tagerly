import '../../core/money/money.dart';

final class ReturnSourceCursor {
  const ReturnSourceCursor(
    this.effectiveAtEpoch,
    this.postingSequence,
    this.id,
  );
  final int effectiveAtEpoch;
  final int postingSequence;
  final int id;
}

final class ReturnSourceSummary {
  const ReturnSourceSummary({
    required this.id,
    required this.externalId,
    required this.documentType,
    required this.businessDate,
    required this.partyId,
    required this.total,
  });
  final int id;
  final String externalId;
  final String documentType;
  final int businessDate;
  final int? partyId;
  final Money total;
}

final class ReturnSourcePage {
  const ReturnSourcePage({required this.items, required this.nextCursor});
  final List<ReturnSourceSummary> items;
  final ReturnSourceCursor? nextCursor;
}

final class ReturnSourceLine {
  const ReturnSourceLine({
    required this.sourceLineId,
    required this.productId,
    required this.unitCode,
    required this.originalUnitPrice,
    required this.originalDiscount,
    required this.originalNet,
    required this.sourceQuantity,
    required this.remainingQuantity,
    required this.remainingBonus,
    required this.sourceDocumentId,
  });
  final String sourceLineId;
  final int productId;
  final String unitCode;
  final Money originalUnitPrice;
  final Money originalDiscount;
  final Money originalNet;
  final Quantity sourceQuantity;
  final Quantity remainingQuantity;
  final Quantity remainingBonus;
  final int sourceDocumentId;
}

final class ReturnSourceDetail {
  const ReturnSourceDetail({
    required this.document,
    required this.lines,
    this.partyName,
  });
  final ReturnSourceSummary document;
  final List<ReturnSourceLine> lines;
  final String? partyName;
}

final class ReturnAllCandidate {
  const ReturnAllCandidate({
    required this.sourceLineId,
    required this.productId,
    required this.unitCode,
    required this.originalUnitPrice,
    required this.remainingQuantity,
    required this.remainingBonus,
    required this.proposedQuantity,
    required this.proposedBonus,
    required this.requiresSourceSelection,
  });
  final String sourceLineId;
  final int productId;
  final String unitCode;
  final Money originalUnitPrice;
  final Quantity remainingQuantity;
  final Quantity remainingBonus;
  final Quantity proposedQuantity;
  final Quantity proposedBonus;
  final bool requiresSourceSelection;
}

final class ReturnAllPage {
  const ReturnAllPage({required this.items, required this.hasMore});
  final List<ReturnAllCandidate> items;
  final bool hasMore;
}
