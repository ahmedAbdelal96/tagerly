import '../../core/money/money.dart';

/// Practical opening-cash input. The user supplies only the known amount.
final class OpeningCashCommand {
  const OpeningCashCommand({
    required this.operationId,
    required this.amount,
    required this.businessDate,
    required this.effectiveAtEpoch,
    required this.postedAtEpoch,
    this.cashboxCode = 'main',
    this.currencyCode = 'EGP',
  });

  final String operationId;
  final Money amount;
  final String cashboxCode;
  final String currencyCode;
  final int businessDate;
  final int effectiveAtEpoch;
  final int postedAtEpoch;
}

final class OpeningStockLineInput {
  const OpeningStockLineInput({
    required this.sourceLineId,
    required this.productId,
    required this.unitCode,
    required this.quantity,
    required this.unitCost,
  });

  final String sourceLineId;
  final int productId;
  final String unitCode;
  final Quantity quantity;
  final Money unitCost;
}

final class OpeningStockCommand {
  const OpeningStockCommand({
    required this.operationId,
    required this.lines,
    required this.businessDate,
    required this.effectiveAtEpoch,
    required this.postedAtEpoch,
    this.locationId,
    this.currencyCode = 'EGP',
  });

  final String operationId;
  final List<OpeningStockLineInput> lines;
  final int? locationId;
  final String currencyCode;
  final int businessDate;
  final int effectiveAtEpoch;
  final int postedAtEpoch;
}

enum OpeningPartyDirection {
  customerReceivable,
  customerCredit,
  supplierPayable,
  supplierAdvance,
}

final class OpeningPartyCommand {
  const OpeningPartyCommand({
    required this.operationId,
    required this.partyId,
    required this.direction,
    required this.amount,
    required this.businessDate,
    required this.effectiveAtEpoch,
    required this.postedAtEpoch,
    this.currencyCode = 'EGP',
  });

  final String operationId;
  final int partyId;
  final OpeningPartyDirection direction;
  final Money amount;
  final String currencyCode;
  final int businessDate;
  final int effectiveAtEpoch;
  final int postedAtEpoch;
}

final class OpeningBalanceResult {
  const OpeningBalanceResult({
    required this.operationId,
    required this.documentId,
    required this.amount,
    required this.wasExisting,
    this.wasNoOp = false,
  });

  final String operationId;
  final int? documentId;
  final Money amount;
  final bool wasExisting;
  final bool wasNoOp;
}
