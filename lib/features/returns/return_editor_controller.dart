import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/bootstrap/app_providers.dart';
import '../../core/errors/app_error.dart';
import '../../core/money/money.dart';
import '../../data/repositories/backend_read_repository.dart';
import '../../data/repositories/return_posting_contracts.dart';
import '../../data/repositories/return_posting_repository.dart';
import '../../data/repositories/returns_read_contracts.dart';
import '../../data/repositories/returns_read_repository.dart';

enum ReturnKind { supplier, customer }

@immutable
final class ReturnEditorState {
  const ReturnEditorState({
    this.kind = ReturnKind.supplier,
    this.source,
    this.partyName,
    this.productNames = const {},
    this.quantities = const {},
    this.cashRefund = false,
    this.isLoadingSource = false,
    this.isSubmitting = false,
    this.error,
    this.pendingOperationId,
  });

  final ReturnKind kind;
  final ReturnSourceDetail? source;
  final String? partyName;
  final Map<int, String> productNames;
  final Map<String, Quantity> quantities;
  final bool cashRefund;
  final bool isLoadingSource;
  final bool isSubmitting;
  final Object? error;
  final String? pendingOperationId;

  List<ReturnSourceLine> get selectedLines => [
    for (final line in source?.lines ?? const <ReturnSourceLine>[])
      if ((quantities[line.sourceLineId] ?? Quantity.zero).isPositive) line,
  ];

  Money get displayTotal {
    var total = 0;
    for (final line in selectedLines) {
      final quantity = quantities[line.sourceLineId] ?? Quantity.zero;
      total +=
          ((BigInt.from(quantity.milliUnits) *
                      BigInt.from(line.originalUnitPrice.minorUnits)) ~/
                  BigInt.from(Quantity.scale))
              .toInt();
    }
    return Money(total);
  }

  ReturnEditorState copyWith({
    ReturnKind? kind,
    ReturnSourceDetail? source,
    bool clearSource = false,
    String? partyName,
    bool clearPartyName = false,
    Map<int, String>? productNames,
    Map<String, Quantity>? quantities,
    bool? cashRefund,
    bool? isLoadingSource,
    bool? isSubmitting,
    Object? error,
    bool clearError = false,
    String? pendingOperationId,
    bool clearOperationId = false,
  }) {
    return ReturnEditorState(
      kind: kind ?? this.kind,
      source: clearSource ? null : (source ?? this.source),
      partyName: clearPartyName ? null : (partyName ?? this.partyName),
      productNames: productNames ?? this.productNames,
      quantities: quantities ?? this.quantities,
      cashRefund: cashRefund ?? this.cashRefund,
      isLoadingSource: isLoadingSource ?? this.isLoadingSource,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      error: clearError ? null : (error ?? this.error),
      pendingOperationId: clearOperationId
          ? null
          : (pendingOperationId ?? this.pendingOperationId),
    );
  }
}

final returnEditorProvider =
    NotifierProvider.autoDispose<ReturnEditorController, ReturnEditorState>(
      ReturnEditorController.new,
    );

class ReturnEditorController extends Notifier<ReturnEditorState> {
  static final _random = Random.secure();
  static int _sequence = 0;

  static String _nextId(String prefix) {
    _sequence++;
    return '$prefix-${DateTime.now().microsecondsSinceEpoch}-$_sequence-${_random.nextInt(1 << 30)}';
  }

  @override
  ReturnEditorState build() => const ReturnEditorState();

  void setKind(ReturnKind kind) {
    state = state.copyWith(
      kind: kind,
      clearSource: true,
      clearPartyName: true,
      quantities: const {},
      clearError: true,
    );
  }

  Future<void> loadSource(ReturnSourceSummary summary) async {
    state = state.copyWith(
      isLoadingSource: true,
      clearError: true,
      clearPartyName: true,
      quantities: const {},
    );
    try {
      final session = await ref.read(licensedDatabaseSessionProvider.future);
      final detail = await session.read((db) {
        final repository = ReturnsReadRepository(db);
        return state.kind == ReturnKind.supplier
            ? repository.fetchPurchaseSourceDetail(summary.id)
            : repository.fetchSaleSourceDetail(summary.id);
      });
      if (detail == null) {
        state = state.copyWith(
          isLoadingSource: false,
          error: const ValidationFailure('return_source_required'),
        );
        return;
      }
      final names = await session.read((db) async {
        final repository = BackendReadRepository(db);
        final result = <int, String>{};
        for (final line in detail.lines) {
          final product = await repository.fetchProductPriceSnapshot(
            line.productId,
          );
          if (product != null) result[line.productId] = product.name;
        }
        return result;
      });
      state = state.copyWith(
        source: detail,
        partyName: detail.partyName,
        productNames: names,
        quantities: {
          for (final line in detail.lines) line.sourceLineId: Quantity.zero,
        },
        isLoadingSource: false,
      );
    } catch (error) {
      state = state.copyWith(isLoadingSource: false, error: error);
    }
  }

  void setQuantity(String sourceLineId, Quantity quantity) {
    state = state.copyWith(
      quantities: {...state.quantities, sourceLineId: quantity},
      clearError: true,
      clearOperationId: true,
    );
  }

  void selectAll() {
    final source = state.source;
    if (source == null) return;
    state = state.copyWith(
      quantities: {
        for (final line in source.lines)
          line.sourceLineId: line.remainingQuantity,
      },
      clearError: true,
    );
  }

  void setCashRefund(bool value) {
    state = state.copyWith(
      cashRefund: value,
      clearError: true,
      clearOperationId: true,
    );
  }

  Future<ReturnPostingResult?> submit() async {
    if (state.isSubmitting) return null;
    final source = state.source;
    if (source == null) {
      state = state.copyWith(
        error: const ValidationFailure('return_source_required'),
      );
      return null;
    }
    final selected = state.selectedLines;
    if (selected.isEmpty) {
      state = state.copyWith(
        error: const ValidationFailure('return_line_required'),
      );
      return null;
    }
    if (state.kind == ReturnKind.supplier && source.document.partyId == null) {
      state = state.copyWith(
        error: const ValidationFailure('supplier_unavailable'),
      );
      return null;
    }
    final operationId = state.pendingOperationId ?? _nextId('return');
    state = state.copyWith(
      isSubmitting: true,
      clearError: true,
      pendingOperationId: operationId,
    );
    try {
      final now = DateTime.now();
      final date = now.year * 10000 + now.month * 100 + now.day;
      final epoch = now.millisecondsSinceEpoch;
      final session = await ref.read(licensedDatabaseSessionProvider.future);
      final result = await session.write(
        (db) {
          final repository = ReturnPostingRepository(db);
          if (state.kind == ReturnKind.supplier) {
            return repository.postPurchaseReturn(
              PurchaseReturnCommand(
                operationId: operationId,
                supplierId: source.document.partyId!,
                lines: [
                  for (final line in selected)
                    PurchaseReturnLineInput(
                      returnLineId: _nextId('return-line'),
                      sourcePurchaseLineId: line.sourceLineId,
                      quantity: state.quantities[line.sourceLineId]!,
                      unitCode: line.unitCode,
                    ),
                ],
                settlement: state.cashRefund
                    ? SupplierReturnSettlement.cashRefund
                    : SupplierReturnSettlement.supplierCredit,
                businessDate: date,
                effectiveAtEpoch: epoch,
                postedAtEpoch: epoch,
              ),
            );
          }
          return repository.postCustomerReturn(
            CustomerReturnCommand(
              operationId: operationId,
              customerId: source.document.partyId,
              lines: [
                for (final line in selected)
                  SaleReturnLineInput(
                    returnLineId: _nextId('return-line'),
                    sourceSaleLineId: line.sourceLineId,
                    quantity: state.quantities[line.sourceLineId]!,
                    unitCode: line.unitCode,
                  ),
              ],
              settlement: state.cashRefund
                  ? CustomerReturnSettlement.cashRefund
                  : CustomerReturnSettlement.accountCredit,
              businessDate: date,
              effectiveAtEpoch: epoch,
              postedAtEpoch: epoch,
            ),
          );
        },
        operationCode: state.kind == ReturnKind.supplier
            ? 'supplier.return.post'
            : 'customer.return.post',
      );
      state = state.copyWith(isSubmitting: false, clearOperationId: true);
      return result;
    } catch (error) {
      state = state.copyWith(isSubmitting: false, error: error);
      return null;
    }
  }
}
