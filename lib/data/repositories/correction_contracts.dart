import '../../core/money/money.dart';
import 'expense_posting_contracts.dart';
import 'purchase_posting_contracts.dart';
import 'sale_posting_contracts.dart';

final class CorrectionPreview {
  const CorrectionPreview({
    required this.originalDocumentId,
    required this.documentType,
    required this.businessDate,
    required this.total,
    required this.status,
    required this.canCancel,
    required this.canReplace,
    this.blockedReason,
    this.replacementDocumentId,
  });

  final int originalDocumentId;
  final String documentType;
  final int businessDate;
  final Money total;
  final String status;
  final bool canCancel;
  final bool canReplace;
  final String? blockedReason;
  final int? replacementDocumentId;
}

final class CorrectionCommand {
  const CorrectionCommand({
    required this.operationId,
    required this.originalDocumentId,
    required this.businessDate,
    required this.effectiveAtEpoch,
    required this.postedAtEpoch,
    required this.reason,
  });

  final String operationId;
  final int originalDocumentId;
  final int businessDate;
  final int effectiveAtEpoch;
  final int postedAtEpoch;
  final String reason;
}

final class CorrectionResult {
  const CorrectionResult({
    required this.operationId,
    required this.originalDocumentId,
    required this.reversalDocumentId,
    this.replacementDocumentId,
    required this.wasExisting,
  });

  final String operationId;
  final int originalDocumentId;
  final int reversalDocumentId;
  final int? replacementDocumentId;
  final bool wasExisting;
}

/// Explicit replacement wrappers keep the future presentation contract simple
/// while preventing a generic "edit any accounting fact" command.
final class PurchaseReplacementCommand {
  const PurchaseReplacementCommand(this.correction, this.replacement);
  final CorrectionCommand correction;
  final PurchasePostingCommand replacement;
}

final class SaleReplacementCommand {
  const SaleReplacementCommand(this.correction, this.replacement);
  final CorrectionCommand correction;
  final SalePostingCommand replacement;
}

final class CustomerCollectionReplacementCommand {
  const CustomerCollectionReplacementCommand(this.correction, this.replacement);
  final CorrectionCommand correction;
  final CustomerCollectionCommand replacement;
}

final class SupplierPaymentReplacementCommand {
  const SupplierPaymentReplacementCommand(this.correction, this.replacement);
  final CorrectionCommand correction;
  final SupplierPaymentCommand replacement;
}

final class ExpenseReplacementCommand {
  const ExpenseReplacementCommand(this.correction, this.replacement);
  final CorrectionCommand correction;
  final ExpensePostingCommand replacement;
}
