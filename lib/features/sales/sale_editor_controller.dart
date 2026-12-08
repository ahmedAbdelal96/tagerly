import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/bootstrap/app_providers.dart';
import '../../core/errors/app_error.dart';
import '../../core/money/invoice_discount.dart';
import '../../core/money/money.dart';
import '../../data/repositories/backend_read_contracts.dart';
import '../../data/repositories/sale_posting_contracts.dart';
import '../../data/repositories/sale_posting_repository.dart';
import '../../data/repositories/sales_read_contracts.dart';
import '../../data/repositories/sales_read_repository.dart';
import '../../design_system/components/discount_editor.dart';
import '../../design_system/components/payment_mode_control.dart';
import '../home/dashboard_providers.dart';

@immutable
final class SaleDraftLine {
  const SaleDraftLine({
    required this.sourceLineId,
    required this.product,
    required this.quantity,
    required this.unitPrice,
  });

  final String sourceLineId;
  final SaleProductPickerItem product;
  final Quantity quantity;
  final Money unitPrice;

  Money get displayGross {
    final total =
        (BigInt.from(quantity.milliUnits) *
            BigInt.from(unitPrice.minorUnits)) ~/
        BigInt.from(Quantity.scale);
    return Money(total.toInt());
  }

  SaleDraftLine copyWith({Quantity? quantity, Money? unitPrice}) {
    return SaleDraftLine(
      sourceLineId: sourceLineId,
      product: product,
      quantity: quantity ?? this.quantity,
      unitPrice: unitPrice ?? this.unitPrice,
    );
  }
}

@immutable
final class SaleEditorState {
  const SaleEditorState({
    this.priceLists = const [],
    this.selectedPriceList,
    this.customer,
    this.customerAccount,
    this.lines = const [],
    this.discountMode = DiscountMode.none,
    this.fixedDiscount,
    this.percentBasisPoints,
    this.paymentMode = PaymentMode.cashFull,
    this.partialPaidAmount,
    this.isLoadingPriceLists = true,
    this.isSubmitting = false,
    this.error,
    this.pendingOperationId,
  });

  final List<PriceListSummary> priceLists;
  final PriceListSummary? selectedPriceList;
  final PartySummary? customer;
  final CustomerAccountSummary? customerAccount;
  final List<SaleDraftLine> lines;
  final DiscountMode discountMode;
  final Money? fixedDiscount;
  final int? percentBasisPoints;
  final PaymentMode paymentMode;
  final Money? partialPaidAmount;
  final bool isLoadingPriceLists;
  final bool isSubmitting;
  final Object? error;
  final String? pendingOperationId;

  Money get displayGross => Money(
    lines.fold<int>(0, (sum, line) => sum + line.displayGross.minorUnits),
  );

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
                invalidCode: 'sale_discount_invalid',
                overflowCode: 'sale_total_overflow',
              ),
    };
    final net = gross - discount;
    return Money(net < 0 ? 0 : net);
  }

  Money get effectivePaid => switch (paymentMode) {
    PaymentMode.cashFull => displayNet,
    PaymentMode.creditFull => Money.zero,
    PaymentMode.partial => partialPaidAmount ?? Money.zero,
  };

  Money get displayRemaining {
    final remaining = displayNet.minorUnits - effectivePaid.minorUnits;
    return Money(remaining < 0 ? 0 : remaining);
  }

  SaleEditorState copyWith({
    List<PriceListSummary>? priceLists,
    PriceListSummary? selectedPriceList,
    PartySummary? customer,
    bool clearCustomer = false,
    CustomerAccountSummary? customerAccount,
    bool clearCustomerAccount = false,
    List<SaleDraftLine>? lines,
    DiscountMode? discountMode,
    Money? fixedDiscount,
    bool clearFixedDiscount = false,
    int? percentBasisPoints,
    bool clearPercent = false,
    PaymentMode? paymentMode,
    Money? partialPaidAmount,
    bool clearPartialPaid = false,
    bool? isLoadingPriceLists,
    bool? isSubmitting,
    Object? error,
    bool clearError = false,
    String? pendingOperationId,
    bool clearOperationId = false,
  }) {
    return SaleEditorState(
      priceLists: priceLists ?? this.priceLists,
      selectedPriceList: selectedPriceList ?? this.selectedPriceList,
      customer: clearCustomer ? null : (customer ?? this.customer),
      customerAccount: clearCustomerAccount
          ? null
          : (customerAccount ?? this.customerAccount),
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
      isLoadingPriceLists: isLoadingPriceLists ?? this.isLoadingPriceLists,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      error: clearError ? null : (error ?? this.error),
      pendingOperationId: clearOperationId
          ? null
          : (pendingOperationId ?? this.pendingOperationId),
    );
  }
}

final saleEditorProvider =
    NotifierProvider.autoDispose<SaleEditorController, SaleEditorState>(
      SaleEditorController.new,
    );

class SaleEditorController extends Notifier<SaleEditorState> {
  static final _random = Random.secure();
  static int _sequence = 0;

  static String _nextId(String prefix) {
    _sequence++;
    return '$prefix-${DateTime.now().microsecondsSinceEpoch}-$_sequence-${_random.nextInt(1 << 30)}';
  }

  @override
  SaleEditorState build() => const SaleEditorState();

  Future<void> loadPriceLists() async {
    if (!state.isLoadingPriceLists && state.priceLists.isNotEmpty) return;
    try {
      final session = await ref.read(licensedDatabaseSessionProvider.future);
      final lists = await session.read(
        (db) => SalesReadRepository(db).fetchActivePriceLists(),
      );
      state = state.copyWith(
        priceLists: lists,
        selectedPriceList: lists.isEmpty ? null : lists.first,
        isLoadingPriceLists: false,
        clearError: true,
      );
    } catch (error) {
      state = state.copyWith(isLoadingPriceLists: false, error: error);
    }
  }

  void selectPriceList(PriceListSummary value) {
    state = state.copyWith(
      selectedPriceList: value,
      lines: const [],
      clearError: true,
      clearOperationId: true,
    );
  }

  Future<void> selectCustomer(PartySummary? value) async {
    if (value == null) {
      state = state.copyWith(
        clearCustomer: true,
        clearCustomerAccount: true,
        clearError: true,
      );
      return;
    }
    state = state.copyWith(
      customer: value,
      clearCustomerAccount: true,
      clearError: true,
    );
    try {
      final session = await ref.read(licensedDatabaseSessionProvider.future);
      final account = await session.read(
        (db) => SalesReadRepository(db).fetchCustomerAccount(value.id),
      );
      state = state.copyWith(customerAccount: account);
    } catch (error) {
      state = state.copyWith(error: error);
    }
  }

  void addProductLine(SaleProductPickerItem product) {
    state = state.copyWith(
      lines: [
        ...state.lines,
        SaleDraftLine(
          sourceLineId: _nextId('sale-line'),
          product: product,
          quantity: Quantity.one,
          unitPrice: product.price,
        ),
      ],
      clearError: true,
      clearOperationId: true,
    );
  }

  void updateLine(String id, {Quantity? quantity, Money? unitPrice}) {
    state = state.copyWith(
      lines: [
        for (final line in state.lines)
          if (line.sourceLineId == id)
            line.copyWith(quantity: quantity, unitPrice: unitPrice)
          else
            line,
      ],
      clearError: true,
      clearOperationId: true,
    );
  }

  void removeLine(String id) {
    state = state.copyWith(
      lines: state.lines.where((line) => line.sourceLineId != id).toList(),
      clearError: true,
      clearOperationId: true,
    );
  }

  void setDiscountMode(DiscountMode mode) => state = state.copyWith(
    discountMode: mode,
    clearFixedDiscount: mode != DiscountMode.fixed,
    clearPercent: mode != DiscountMode.percent,
    clearError: true,
  );

  void setFixedDiscount(Money? value) => state = state.copyWith(
    fixedDiscount: value,
    clearFixedDiscount: value == null,
  );

  void setPercentDiscount(int? value) => state = state.copyWith(
    percentBasisPoints: value,
    clearPercent: value == null,
  );

  void setPaymentMode(PaymentMode mode) => state = state.copyWith(
    paymentMode: mode,
    clearPartialPaid: mode != PaymentMode.partial,
  );

  void setPartialPaidAmount(Money? value) => state = state.copyWith(
    partialPaidAmount: value,
    clearPartialPaid: value == null,
  );

  Future<SalePostingResult?> submit() async {
    if (state.isSubmitting) return null;
    final priceList = state.selectedPriceList;
    if (priceList == null) {
      state = state.copyWith(
        error: const ValidationFailure('price_list_unavailable'),
      );
      return null;
    }
    if (state.lines.isEmpty) {
      state = state.copyWith(
        error: const ValidationFailure('sale_net_zero_unsupported'),
      );
      return null;
    }
    final operationId = state.pendingOperationId ?? _nextId('sale');
    state = state.copyWith(
      isSubmitting: true,
      clearError: true,
      pendingOperationId: operationId,
    );
    try {
      final now = DateTime.now();
      final command = SalePostingCommand(
        operationId: operationId,
        customerId: state.customer?.id,
        priceListId: priceList.id,
        lines: [
          for (final line in state.lines)
            SaleLineInput(
              sourceLineId: line.sourceLineId,
              productId: line.product.productId,
              unitCode: line.product.unitCode,
              quantity: line.quantity,
              priceOverride: line.unitPrice,
            ),
        ],
        discount: switch (state.discountMode) {
          DiscountMode.none => const SaleDiscount.none(),
          DiscountMode.fixed => SaleDiscount.fixed(
            state.fixedDiscount ?? Money.zero,
          ),
          DiscountMode.percent => SaleDiscount.percent(
            state.percentBasisPoints ?? 0,
          ),
        },
        paidAmount: state.effectivePaid,
        businessDate: now.year * 10000 + now.month * 100 + now.day,
        effectiveAtEpoch: now.millisecondsSinceEpoch,
        postedAtEpoch: now.millisecondsSinceEpoch,
      );
      final session = await ref.read(licensedDatabaseSessionProvider.future);
      final result = await session.write(
        (db) => SalePostingRepository(db).postSale(command),
        operationCode: 'sale.post',
      );
      ref.invalidate(dashboardReportProvider);
      state = state.copyWith(isSubmitting: false, clearOperationId: true);
      return result;
    } catch (error) {
      state = state.copyWith(isSubmitting: false, error: error);
      return null;
    }
  }
}
