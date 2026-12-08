import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/bootstrap/app_providers.dart';
import '../../core/errors/app_error.dart';
import '../../core/money/invoice_discount.dart';
import '../../core/money/money.dart';
import '../../data/repositories/backend_read_contracts.dart';
import '../../data/repositories/backend_read_repository.dart';
import '../../data/repositories/purchase_posting_contracts.dart';
import '../../data/repositories/purchase_posting_repository.dart';
import '../../design_system/components/discount_editor.dart';
import '../../design_system/components/payment_mode_control.dart';
import '../home/dashboard_providers.dart';
import '../products/products_providers.dart';
import 'purchase_history_providers.dart';

@immutable
final class PurchaseDraftLine {
  const PurchaseDraftLine({
    required this.sourceLineId,
    required this.product,
    required this.unitCode,
    required this.quantity,
    required this.bonusQuantity,
    required this.unitPrice,
  });

  final String sourceLineId;
  final ProductPriceSnapshot product;
  final String unitCode;
  final Quantity quantity;
  final Quantity bonusQuantity;
  final Money unitPrice;

  /// Pure integer line gross for sticky summary display; authoritative costing
  /// and allocation happen inside [PurchasePostingRepository.postPurchase].
  Money get displayGross {
    final totalMinor =
        (BigInt.from(quantity.milliUnits) *
            BigInt.from(unitPrice.minorUnits)) ~/
        BigInt.from(Quantity.scale);
    return Money(totalMinor.toInt());
  }

  PurchaseDraftLine copyWith({
    Quantity? quantity,
    Quantity? bonusQuantity,
    Money? unitPrice,
  }) {
    return PurchaseDraftLine(
      sourceLineId: sourceLineId,
      product: product,
      unitCode: unitCode,
      quantity: quantity ?? this.quantity,
      bonusQuantity: bonusQuantity ?? this.bonusQuantity,
      unitPrice: unitPrice ?? this.unitPrice,
    );
  }
}

@immutable
final class PurchaseEditorState {
  const PurchaseEditorState({
    this.supplier,
    this.supplierBalance,
    this.lines = const [],
    this.discountMode = DiscountMode.none,
    this.fixedDiscount,
    this.percentBasisPoints,
    this.paymentMode = PaymentMode.cashFull,
    this.partialPaidAmount,
    this.isSubmitting = false,
    this.submitError,
    this.insufficientCash = false,
    this.pendingOperationId,
  });

  final PartySummary? supplier;
  final PartyBalanceSnapshot? supplierBalance;
  final List<PurchaseDraftLine> lines;
  final DiscountMode discountMode;
  final Money? fixedDiscount;
  final int? percentBasisPoints;
  final PaymentMode paymentMode;
  final Money? partialPaidAmount;
  final bool isSubmitting;
  final Object? submitError;
  final bool insufficientCash;
  final String? pendingOperationId;

  Money get displayGross {
    var sum = 0;
    for (final line in lines) {
      sum += line.displayGross.minorUnits;
    }
    return Money(sum);
  }

  Money get displayNet {
    final gross = displayGross.minorUnits;
    if (gross <= 0) return Money.zero;
    final discount = switch (discountMode) {
      DiscountMode.none => 0,
      DiscountMode.fixed => fixedDiscount?.minorUnits ?? 0,
      DiscountMode.percent =>
        percentBasisPoints == null
            ? 0
            : InvoiceDiscountMath.percentage(
                basisPoints: percentBasisPoints!,
                grossMinor: gross,
                invalidCode: 'purchase_discount_invalid',
                overflowCode: 'purchase_total_overflow',
              ),
    };
    final net = gross - discount;
    return Money(net < 0 ? 0 : net);
  }

  Money get effectivePaid {
    return switch (paymentMode) {
      PaymentMode.cashFull => displayNet,
      PaymentMode.creditFull => Money.zero,
      PaymentMode.partial => partialPaidAmount ?? Money.zero,
    };
  }

  Money get displayRemaining {
    final rem = displayNet.minorUnits - effectivePaid.minorUnits;
    return Money(rem < 0 ? 0 : rem);
  }

  PurchaseEditorState copyWith({
    PartySummary? supplier,
    PartyBalanceSnapshot? supplierBalance,
    bool clearSupplierBalance = false,
    List<PurchaseDraftLine>? lines,
    DiscountMode? discountMode,
    Money? fixedDiscount,
    bool clearFixedDiscount = false,
    int? percentBasisPoints,
    bool clearPercent = false,
    PaymentMode? paymentMode,
    Money? partialPaidAmount,
    bool clearPartialPaid = false,
    bool? isSubmitting,
    Object? submitError,
    bool clearError = false,
    bool? insufficientCash,
    String? pendingOperationId,
    bool clearOperationId = false,
  }) {
    return PurchaseEditorState(
      supplier: supplier ?? this.supplier,
      supplierBalance: clearSupplierBalance
          ? null
          : (supplierBalance ?? this.supplierBalance),
      lines: lines ?? this.lines,
      discountMode: discountMode ?? this.discountMode,
      fixedDiscount: clearFixedDiscount
          ? null
          : (fixedDiscount ?? this.fixedDiscount),
      percentBasisPoints: clearPercent
          ? null
          : (percentBasisPoints ?? this.percentBasisPoints),
      paymentMode: paymentMode ?? this.paymentMode,
      partialPaidAmount: clearPartialPaid
          ? null
          : (partialPaidAmount ?? this.partialPaidAmount),
      isSubmitting: isSubmitting ?? this.isSubmitting,
      submitError: clearError ? null : (submitError ?? this.submitError),
      insufficientCash: insufficientCash ?? this.insufficientCash,
      pendingOperationId: clearOperationId
          ? null
          : (pendingOperationId ?? this.pendingOperationId),
    );
  }
}

final purchaseEditorProvider =
    NotifierProvider.autoDispose<PurchaseEditorController, PurchaseEditorState>(
      PurchaseEditorController.new,
    );

class PurchaseEditorController extends Notifier<PurchaseEditorState> {
  static final _rng = Random.secure();
  static int _seq = 0;

  static String _nextId(String prefix) {
    _seq++;
    return '$prefix-${DateTime.now().microsecondsSinceEpoch}-$_seq-${_rng.nextInt(1 << 30)}';
  }

  @override
  PurchaseEditorState build() => const PurchaseEditorState();

  Future<void> selectSupplier(PartySummary supplier) async {
    state = state.copyWith(
      supplier: supplier,
      clearSupplierBalance: true,
      clearError: true,
      insufficientCash: false,
      clearOperationId: true,
    );
    try {
      final session = await ref.read(licensedDatabaseSessionProvider.future);
      final balance = await session.read(
        (db) => BackendReadRepository(db).fetchPartyBalance(supplier.id),
      );
      state = state.copyWith(supplierBalance: balance);
    } catch (error) {
      state = state.copyWith(submitError: error);
    }
  }

  void addProductLine(ProductPriceSnapshot product) {
    final unitCode = product.purchasePriceUnitCode.isNotEmpty
        ? product.purchasePriceUnitCode
        : product.baseUnitCode;
    final prefilledPrice = Money(product.purchasePriceMinor ?? 0);
    final nextLine = PurchaseDraftLine(
      sourceLineId: _nextId('line'),
      product: product,
      unitCode: unitCode,
      quantity: Quantity.one,
      bonusQuantity: Quantity.zero,
      unitPrice: prefilledPrice,
    );
    state = state.copyWith(
      lines: [...state.lines, nextLine],
      clearError: true,
      insufficientCash: false,
      clearOperationId: true,
    );
  }

  void updateLine(
    String sourceLineId, {
    Quantity? quantity,
    Quantity? bonusQuantity,
    Money? unitPrice,
  }) {
    state = state.copyWith(
      lines: state.lines.map((line) {
        if (line.sourceLineId != sourceLineId) return line;
        return line.copyWith(
          quantity: quantity,
          bonusQuantity: bonusQuantity,
          unitPrice: unitPrice,
        );
      }).toList(),
      clearError: true,
      insufficientCash: false,
      clearOperationId: true,
    );
  }

  void removeLine(String sourceLineId) {
    state = state.copyWith(
      lines: state.lines
          .where((line) => line.sourceLineId != sourceLineId)
          .toList(),
      clearError: true,
      insufficientCash: false,
      clearOperationId: true,
    );
  }

  void setDiscountMode(DiscountMode mode) {
    state = state.copyWith(
      discountMode: mode,
      clearFixedDiscount: mode != DiscountMode.fixed,
      clearPercent: mode != DiscountMode.percent,
      clearError: true,
      insufficientCash: false,
      clearOperationId: true,
    );
  }

  void setFixedDiscount(Money? amount) {
    state = state.copyWith(
      fixedDiscount: amount,
      clearFixedDiscount: amount == null,
      clearError: true,
      insufficientCash: false,
      clearOperationId: true,
    );
  }

  void setPercentDiscount(int? basisPoints) {
    state = state.copyWith(
      percentBasisPoints: basisPoints,
      clearPercent: basisPoints == null,
      clearError: true,
      insufficientCash: false,
      clearOperationId: true,
    );
  }

  void setPaymentMode(PaymentMode mode) {
    state = state.copyWith(
      paymentMode: mode,
      clearPartialPaid: mode != PaymentMode.partial,
      clearError: true,
      insufficientCash: false,
      clearOperationId: true,
    );
  }

  void setPartialPaidAmount(Money? amount) {
    state = state.copyWith(
      partialPaidAmount: amount,
      clearPartialPaid: amount == null,
      clearError: true,
      insufficientCash: false,
      clearOperationId: true,
    );
  }

  /// Submits the purchase atomically via [PurchasePostingRepository.postPurchase].
  ///
  /// Preserves [PurchaseEditorState.pendingOperationId] across retries on
  /// recoverable failures so idempotency holds.
  Future<PurchasePostingResult?> submit() async {
    if (state.isSubmitting) return null;
    final supplier = state.supplier;
    if (supplier == null) {
      state = state.copyWith(
        submitError: const ValidationFailure('supplier_unavailable'),
      );
      return null;
    }
    if (state.lines.isEmpty) {
      state = state.copyWith(
        submitError: const ValidationFailure('purchase_net_zero_unsupported'),
      );
      return null;
    }

    final operationId = state.pendingOperationId ?? _nextId('pur');
    state = state.copyWith(
      isSubmitting: true,
      clearError: true,
      insufficientCash: false,
      pendingOperationId: operationId,
    );

    try {
      final now = DateTime.now();
      final businessDate = now.year * 10000 + now.month * 100 + now.day;
      final nowEpoch = now.millisecondsSinceEpoch;

      final discount = switch (state.discountMode) {
        DiscountMode.none => const PurchaseDiscount.none(),
        DiscountMode.fixed => PurchaseDiscount.fixed(
          state.fixedDiscount ?? Money.zero,
        ),
        DiscountMode.percent => PurchaseDiscount.percent(
          state.percentBasisPoints ?? 0,
        ),
      };

      final command = PurchasePostingCommand(
        operationId: operationId,
        supplierId: supplier.id,
        lines: state.lines
            .map(
              (l) => PurchaseLineInput(
                sourceLineId: l.sourceLineId,
                productId: l.product.productId,
                unitCode: l.unitCode,
                quantity: l.quantity,
                bonusQuantity: l.bonusQuantity,
                unitPrice: l.unitPrice,
              ),
            )
            .toList(),
        discount: discount,
        paidAmount: state.effectivePaid,
        businessDate: businessDate,
        effectiveAtEpoch: nowEpoch,
        postedAtEpoch: nowEpoch,
      );

      final session = await ref.read(licensedDatabaseSessionProvider.future);
      final result = await session.write((db) async {
        final readRepo = BackendReadRepository(db);
        final defaultLocation = await readRepo.fetchDefaultStockLocation();
        if (defaultLocation == null) {
          await readRepo.createStockLocation(
            code: 'MAIN',
            name: 'المخزن الرئيسي',
            isDefault: true,
          );
        }
        return PurchasePostingRepository(db).postPurchase(command);
      }, operationCode: 'purchase.post');

      ref.invalidate(dashboardReportProvider);
      ref.invalidate(productsListProvider);
      ref.invalidate(purchaseHistoryProvider);
      state = state.copyWith(isSubmitting: false, clearOperationId: true);
      return result;
    } on InsufficientCashFailure catch (e) {
      state = state.copyWith(
        isSubmitting: false,
        submitError: e,
        insufficientCash: true,
      );
      return null;
    } catch (e) {
      state = state.copyWith(isSubmitting: false, submitError: e);
      return null;
    }
  }
}
