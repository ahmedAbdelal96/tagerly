import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/bootstrap/app_providers.dart';
import '../../core/money/money.dart';
import '../../data/repositories/purchase_posting_contracts.dart';
import '../../data/repositories/purchase_posting_repository.dart';
import '../../design_system/components/app_buttons.dart';
import '../../design_system/components/app_indicators.dart';
import '../../design_system/components/app_inputs.dart';
import '../../design_system/tokens/app_spacing.dart';
import '../../l10n/app_localizations.dart';
import '../home/dashboard_providers.dart';
import '../shared/app_failure_localizer.dart';

/// Opens a compact sheet to add cash funding (`ownerCapital` or `borrowing`)
/// through [PurchasePostingRepository.postCashFunding].
Future<bool> showCashFundingSheet(BuildContext context, WidgetRef ref) async {
  final result = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => const _CashFundingSheet(),
  );
  return result ?? false;
}

class _CashFundingSheet extends ConsumerStatefulWidget {
  const _CashFundingSheet();

  @override
  ConsumerState<_CashFundingSheet> createState() => _CashFundingSheetState();
}

class _CashFundingSheetState extends ConsumerState<_CashFundingSheet> {
  CashFundingSource _source = CashFundingSource.ownerCapital;
  Money? _amount;
  String? _error;
  bool _isSaving = false;
  final String _operationId = _nextOperationId();

  static String _nextOperationId() {
    final rng = Random.secure();
    return 'cash-${DateTime.now().microsecondsSinceEpoch}-${rng.nextInt(1 << 30)}';
  }

  Future<void> _submit() async {
    if (_isSaving) return;
    final l10n = AppLocalizations.of(context);
    final amount = _amount;
    if (amount == null || !amount.isPositive) {
      setState(() => _error = l10n.errorInvalidNumber);
      return;
    }

    setState(() {
      _isSaving = true;
      _error = null;
    });

    try {
      final now = DateTime.now();
      final businessDate = now.year * 10000 + now.month * 100 + now.day;
      final nowEpoch = now.millisecondsSinceEpoch;
      final session = await ref.read(licensedDatabaseSessionProvider.future);
      await session.write(
        (db) => PurchasePostingRepository(db).postCashFunding(
          CashFundingCommand(
            operationId: _operationId,
            amount: amount,
            source: _source,
            businessDate: businessDate,
            effectiveAtEpoch: nowEpoch,
            postedAtEpoch: nowEpoch,
          ),
        ),
      );
      ref.invalidate(dashboardReportProvider);
      if (mounted) {
        AppFeedback.show(context, l10n.cashFundingSuccess);
        Navigator.of(context).pop(true);
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isSaving = false;
          _error = AppFailureLocalizer.message(l10n, e);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(
        AppSpacing.gutter,
        AppSpacing.s16,
        AppSpacing.gutter,
        AppSpacing.gutter + bottomInset,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.cashFundingTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: AppSpacing.s12),
            if (_error != null) ...[
              ErrorBanner(title: l10n.errorBannerTitle, body: _error!),
              const SizedBox(height: AppSpacing.s12),
            ],
            Wrap(
              spacing: AppSpacing.s8,
              runSpacing: AppSpacing.s8,
              children: [
                ChoiceChip(
                  label: Text(l10n.cashFundingSourceOwner),
                  selected: _source == CashFundingSource.ownerCapital,
                  materialTapTargetSize: MaterialTapTargetSize.padded,
                  onSelected: _isSaving
                      ? null
                      : (_) => setState(
                          () => _source = CashFundingSource.ownerCapital,
                        ),
                ),
                ChoiceChip(
                  label: Text(l10n.cashFundingSourceBorrowing),
                  selected: _source == CashFundingSource.borrowing,
                  materialTapTargetSize: MaterialTapTargetSize.padded,
                  onSelected: _isSaving
                      ? null
                      : (_) => setState(
                          () => _source = CashFundingSource.borrowing,
                        ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.s12),
            MoneyInput(
              label: l10n.cashFundingAmountLabel,
              enabled: !_isSaving,
              onChanged: (value) => _amount = value,
            ),
            const SizedBox(height: AppSpacing.s16),
            PrimaryButton(
              label: l10n.cashFundingSaveAction,
              pendingLabel: l10n.actionPrimaryPending,
              isPending: _isSaving,
              icon: Icons.add_circle_outline,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}
