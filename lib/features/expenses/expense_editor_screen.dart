import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/bootstrap/app_providers.dart';
import '../../core/money/money.dart';
import '../../data/repositories/expense_posting_contracts.dart';
import '../../data/repositories/expense_posting_repository.dart';
import '../../design_system/components/app_indicators.dart';
import '../../design_system/components/app_inputs.dart';
import '../../design_system/components/sticky_save_summary.dart';
import '../../design_system/layouts/app_shell_scaffold.dart';
import '../../design_system/tokens/app_spacing.dart';
import '../../l10n/app_localizations.dart';
import '../home/dashboard_providers.dart';
import '../shared/app_failure_localizer.dart';

final expenseCategoriesProvider =
    FutureProvider.autoDispose<List<ExpenseCategory>>((ref) async {
      final session = await ref.watch(licensedDatabaseSessionProvider.future);
      return session.read(
        (db) => ExpensePostingRepository(db).listExpenseCategories(),
      );
    });

class ExpenseEditorScreen extends ConsumerStatefulWidget {
  const ExpenseEditorScreen({super.key});

  @override
  ConsumerState<ExpenseEditorScreen> createState() =>
      _ExpenseEditorScreenState();
}

class _ExpenseEditorScreenState extends ConsumerState<ExpenseEditorScreen> {
  ExpenseCategory? _category;
  Money? _amount;
  final _noteController = TextEditingController();
  bool _pending = false;
  Object? _error;
  static int _sequence = 0;

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final category = _category;
    final amount = _amount;
    if (category == null || amount == null || amount.isZero) return;
    setState(() {
      _pending = true;
      _error = null;
    });
    final now = DateTime.now();
    final operationId = 'expense-${now.microsecondsSinceEpoch}-${++_sequence}';
    try {
      final session = await ref.read(licensedDatabaseSessionProvider.future);
      final id = await session.write((db) async {
        final result = await ExpensePostingRepository(db).postExpense(
          ExpensePostingCommand(
            operationId: operationId,
            categoryId: category.id,
            amount: amount,
            businessDate: now.year * 10000 + now.month * 100 + now.day,
            effectiveAtEpoch: now.millisecondsSinceEpoch,
            postedAtEpoch: now.millisecondsSinceEpoch,
            note: _noteController.text,
          ),
        );
        return result.documentId;
      }, operationCode: 'expense.post');
      ref.invalidate(dashboardReportProvider);
      ref.invalidate(recentDashboardDocumentsProvider);
      if (!mounted) return;
      AppFeedback.show(
        context,
        AppLocalizations.of(context).expenseSavedSuccess('$id'),
      );
      context.go('/operations');
    } catch (error) {
      if (mounted) setState(() => _error = error);
    } finally {
      if (mounted) setState(() => _pending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final categories = ref.watch(expenseCategoriesProvider);
    final amount = _amount ?? Money.zero;
    return EditorScaffold(
      title: l10n.expenseTitle,
      body: ListView(
        padding: const EdgeInsetsDirectional.all(AppSpacing.narrowGutter),
        children: [
          if (_error != null) ...[
            ErrorBanner(
              title: l10n.errorBannerTitle,
              body: AppFailureLocalizer.message(l10n, _error!),
            ),
            const SizedBox(height: AppSpacing.s8),
          ],
          categories.when(
            loading: () => LoadingState(label: l10n.loadingStateLabel),
            error: (error, _) => ErrorBanner(
              title: l10n.errorBannerTitle,
              body: AppFailureLocalizer.message(l10n, error),
            ),
            data: (items) {
              if (items.isEmpty) return Text(l10n.expenseCategoryEmpty);
              _category ??= items.first;
              return DropdownButtonFormField<ExpenseCategory>(
                initialValue: _category,
                decoration: InputDecoration(
                  labelText: l10n.expenseCategoryLabel,
                ),
                items: [
                  for (final item in items)
                    DropdownMenuItem(value: item, child: Text(item.name)),
                ],
                onChanged: _pending
                    ? null
                    : (value) => setState(() => _category = value),
              );
            },
          ),
          const SizedBox(height: AppSpacing.s8),
          MoneyInput(
            label: l10n.expenseAmountLabel,
            compact: true,
            enabled: !_pending,
            onChanged: (value) => setState(() => _amount = value),
          ),
          const SizedBox(height: AppSpacing.s8),
          AppTextField(
            controller: _noteController,
            label: l10n.expenseNoteLabel,
            enabled: !_pending,
            textInputAction: TextInputAction.done,
          ),
        ],
      ),
      bottomBar: StickySaveSummary(
        netTotal: amount,
        paidAmount: amount,
        remainingAmount: Money.zero,
        saveLabel: l10n.expenseSaveAction,
        pendingLabel: l10n.actionPrimaryPending,
        isPending: _pending,
        onSave: _category != null && _amount != null && !_amount!.isZero
            ? _save
            : null,
        netLabel: l10n.expenseAmountLabel,
        paidLabel: l10n.quickMoneySavedLabel,
        remainingLabel: l10n.purchaseRemainingLabel,
        saveIcon: Icons.receipt_long_outlined,
      ),
    );
  }
}
