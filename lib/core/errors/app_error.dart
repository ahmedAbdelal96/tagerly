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
