import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:go_router/go_router.dart';

import '../../app/bootstrap/app_providers.dart';
import '../../core/errors/app_error.dart';
import '../../core/formatting/arabic_numbers.dart';
import '../../core/money/money.dart';
import '../../data/repositories/backend_read_contracts.dart';
import '../../data/repositories/backend_read_repository.dart';
import '../../data/repositories/purchase_posting_contracts.dart';
import '../../data/repositories/purchase_posting_repository.dart';
import '../../data/repositories/sale_posting_contracts.dart';
import '../../data/repositories/sale_posting_repository.dart';
import '../../design_system/components/app_indicators.dart';
import '../../design_system/components/app_inputs.dart';
import '../../design_system/components/sticky_save_summary.dart';
import '../../design_system/layouts/app_shell_scaffold.dart';
import '../../design_system/theme/tagerly_theme.dart';
import '../../design_system/tokens/app_spacing.dart';
import '../../l10n/app_localizations.dart';
import '../home/dashboard_providers.dart';
import '../purchases/supplier_picker_sheet.dart';
import '../sales/customer_picker_sheet.dart';
import '../shared/app_failure_localizer.dart';

enum QuickMoneyKind { customerCollection, supplierPayment }

final quickMoneyEditorProvider = StateNotifierProvider.autoDispose
    .family<QuickMoneyEditorController, QuickMoneyEditorState, QuickMoneyKind>(
      (ref, kind) => QuickMoneyEditorController(ref, kind),
    );

@immutable
final class QuickMoneyEditorState {
  const QuickMoneyEditorState({
    required this.kind,
    this.party,
    this.balance,
    this.amount,
    this.isSubmitting = false,
    this.error,
  });

  final QuickMoneyKind kind;
  final PartySummary? party;
  final PartyBalanceSnapshot? balance;
  final Money? amount;
  final bool isSubmitting;
  final Object? error;

  QuickMoneyEditorState copyWith({
    PartySummary? party,
    bool clearParty = false,
    PartyBalanceSnapshot? balance,
    bool clearBalance = false,
    Money? amount,
    bool clearAmount = false,
    bool? isSubmitting,
    Object? error,
    bool clearError = false,
  }) {
    return QuickMoneyEditorState(
      kind: kind,
      party: clearParty ? null : (party ?? this.party),
      balance: clearBalance ? null : (balance ?? this.balance),
      amount: clearAmount ? null : (amount ?? this.amount),
      isSubmitting: isSubmitting ?? this.isSubmitting,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

class QuickMoneyEditorController extends StateNotifier<QuickMoneyEditorState> {
  static int _sequence = 0;

  QuickMoneyEditorController(this._ref, QuickMoneyKind kind)
    : super(QuickMoneyEditorState(kind: kind));

  final Ref _ref;

  Ref get ref => _ref;

  Future<void> selectParty(PartySummary party) async {
    state = state.copyWith(
      party: party,
      clearBalance: true,
      clearAmount: true,
      clearError: true,
    );
    try {
      final session = await ref.read(licensedDatabaseSessionProvider.future);
      final balance = await session.read(
        (db) => BackendReadRepository(db).fetchPartyBalance(party.id),
      );
      state = state.copyWith(balance: balance);
    } catch (error) {
      state = state.copyWith(error: error);
    }
  }

  void setAmount(Money? amount) {
    state = state.copyWith(
      amount: amount,
      clearAmount: amount == null,
      clearError: true,
    );
  }

  Future<int?> submit() async {
    final party = state.party;
    final amount = state.amount;
    if (party == null || amount == null || amount.isZero) {
      state = state.copyWith(error: const ValidationFailure('amount_required'));
      return null;
    }
    final operationId =
        'quick-money-${DateTime.now().microsecondsSinceEpoch}-${++_sequence}';
    state = state.copyWith(isSubmitting: true, clearError: true);
    try {
      final now = DateTime.now();
      final date = now.year * 10000 + now.month * 100 + now.day;
      final epoch = now.millisecondsSinceEpoch;
      final session = await ref.read(licensedDatabaseSessionProvider.future);
      final documentId = await session.write(
        (db) async {
          if (state.kind == QuickMoneyKind.customerCollection) {
            final result = await SalePostingRepository(db)
                .postCustomerCollection(
                  CustomerCollectionCommand(
                    operationId: operationId,
                    customerId: party.id,
                    amount: amount,
                    businessDate: date,
                    effectiveAtEpoch: epoch,
                    postedAtEpoch: epoch,
                  ),
                );
            return result.documentId;
          }
          final result = await PurchasePostingRepository(db)
              .postSupplierPayment(
                SupplierPaymentCommand(
                  operationId: operationId,
                  supplierId: party.id,
                  amount: amount,
                  businessDate: date,
                  effectiveAtEpoch: epoch,
                  postedAtEpoch: epoch,
                ),
              );
          return result.documentId;
        },
        operationCode: state.kind == QuickMoneyKind.customerCollection
            ? 'customer.collection.post'
            : 'supplier.payment.post',
      );
      ref.invalidate(dashboardReportProvider);
      ref.invalidate(recentDashboardDocumentsProvider);
      state = state.copyWith(isSubmitting: false);
      return documentId;
    } catch (error) {
      state = state.copyWith(isSubmitting: false, error: error);
      return null;
    }
  }
}

class QuickMoneyEditorScreen extends ConsumerWidget {
  const QuickMoneyEditorScreen({required this.kind, super.key});

  final QuickMoneyKind kind;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(quickMoneyEditorProvider(kind));
    final controller = ref.read(quickMoneyEditorProvider(kind).notifier);
    final isCollection = kind == QuickMoneyKind.customerCollection;
    final accent = isCollection
        ? context.semanticColors.collections
        : context.semanticColors.accounts;
    final currentBalance = Money(
      isCollection
          ? (state.balance?.receivableMinor ?? 0)
          : (state.balance?.payableMinor ?? 0),
    );
    final amount = state.amount ?? Money.zero;
    final resultingBalance = Money(
      max(0, currentBalance.minorUnits - amount.minorUnits),
    );
    final title = isCollection
        ? l10n.collectionTitle
        : l10n.supplierPaymentTitle;

    return EditorScaffold(
      title: title,
      body: ListView(
        padding: const EdgeInsetsDirectional.all(AppSpacing.narrowGutter),
        children: [
          if (state.error != null) ...[
            ErrorBanner(
              title: l10n.errorBannerTitle,
              body: AppFailureLocalizer.message(l10n, state.error!),
            ),
            const SizedBox(height: AppSpacing.s8),
          ],
          Card(
            color: accent.container,
            child: ListTile(
              leading: Icon(
                isCollection
                    ? Icons.person_outline
                    : Icons.account_balance_outlined,
                color: accent.onContainer,
              ),
              title: Text(
                state.party?.name ??
                    (isCollection
                        ? l10n.collectionSelectCustomer
                        : l10n.supplierPaymentSelectSupplier),
                style: Theme.of(context).textTheme.titleMedium,
              ),
              subtitle: Text(
                '${isCollection ? l10n.collectionCurrentBalance : l10n.supplierPaymentCurrentBalance}: ${_money(context, currentBalance)}',
              ),
              trailing: TextButton(
                onPressed: state.isSubmitting
                    ? null
                    : () async {
                        final party = isCollection
                            ? await showCustomerPickerSheet(context, ref)
                            : await showSupplierPickerSheet(context, ref);
                        if (party != null) await controller.selectParty(party);
                      },
                child: Text(
                  state.party == null ? l10n.chooseAction : l10n.changeAction,
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.s8),
          MoneyInput(
            label: isCollection
                ? l10n.collectionAmount
                : l10n.supplierPaymentAmount,
            enabled: !state.isSubmitting && state.party != null,
            onChanged: controller.setAmount,
          ),
          const SizedBox(height: AppSpacing.s8),
          Card(
            child: Padding(
              padding: const EdgeInsetsDirectional.all(AppSpacing.s12),
              child: Row(
                children: [
                  const Icon(Icons.trending_down_outlined),
                  const SizedBox(width: AppSpacing.s8),
                  Expanded(child: Text(l10n.quickMoneyResultingBalance)),
                  Text(
                    _money(context, resultingBalance),
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomBar: StickySaveSummary(
        netTotal: amount,
        paidAmount: amount,
        remainingAmount: resultingBalance,
        saveLabel: isCollection
            ? l10n.collectionSaveAction
            : l10n.supplierPaymentSaveAction,
        pendingLabel: l10n.actionPrimaryPending,
        isPending: state.isSubmitting,
        onSave: state.party == null || state.amount == null
            ? null
            : () async {
                final id = await controller.submit();
                if (id != null && context.mounted) {
                  AppFeedback.show(
                    context,
                    isCollection
                        ? l10n.collectionSavedSuccess('$id')
                        : l10n.supplierPaymentSavedSuccess('$id'),
                  );
                  context.go('/accounts');
                }
              },
        netLabel: isCollection
            ? l10n.collectionAmount
            : l10n.supplierPaymentAmount,
        paidLabel: l10n.quickMoneySavedLabel,
        remainingLabel: l10n.quickMoneyResultingBalance,
        saveIcon: isCollection
            ? Icons.payments_outlined
            : Icons.account_balance_outlined,
      ),
    );
  }

  String _money(BuildContext context, Money value) {
    return ArabicNumbers.formatMoney(
      value,
      currencyLabel: AppLocalizations.of(context).currencyEgp,
    );
  }
}
