import 'package:flutter/foundation.dart';

/// Typed domain/infrastructure failures without localized UI strings.
@immutable
sealed class AppFailure {
  const AppFailure(this.code, [this.debugDetail]);

  final String code;
  final String? debugDetail;
}

final class ValidationFailure extends AppFailure {
  const ValidationFailure(super.code, [super.debugDetail]);
}

final class IdempotencyConflictFailure extends AppFailure {
  const IdempotencyConflictFailure(this.operationId, [String? detail])
    : super('idempotency_conflict', detail);

  final String operationId;
}

final class DatabaseFailure extends AppFailure {
  const DatabaseFailure(super.code, [super.debugDetail]);
}

final class InsufficientCashFailure extends AppFailure {
  const InsufficientCashFailure([String? detail])
    : super('insufficient_cash', detail);
}

final class InsufficientStockFailure extends AppFailure {
  const InsufficientStockFailure([String? detail])
    : super('insufficient_stock', detail);
}

final class StaleSalePreviewFailure extends AppFailure {
  const StaleSalePreviewFailure() : super('sale_preview_stale');
}

/// A return/correction depends on a policy or dependency graph that is not
/// safe to infer from the posted facts. It must fail closed without writes.
final class ReturnPolicyFailure extends AppFailure {
  const ReturnPolicyFailure(super.code, [super.debugDetail]);
}

final class CorrectionBlockedFailure extends AppFailure {
  const CorrectionBlockedFailure([String? detail])
    : super('correction_unsafe', detail);
}

final class OpeningBalanceAlreadyRecordedFailure extends AppFailure {
  const OpeningBalanceAlreadyRecordedFailure([String? detail])
    : super('opening_already_recorded', detail);
}

final class ReconciliationStaleFailure extends AppFailure {
  const ReconciliationStaleFailure([String? detail])
    : super('reconciliation_stale', detail);
}

final class ReconciliationPolicyFailure extends AppFailure {
  const ReconciliationPolicyFailure(super.code, [super.debugDetail]);
}
