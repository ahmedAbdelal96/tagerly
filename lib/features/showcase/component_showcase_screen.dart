import 'package:flutter/material.dart';

import '../../core/formatting/arabic_numbers.dart';
import '../../core/money/money.dart';
import '../../design_system/components/app_buttons.dart';
import '../../design_system/components/app_indicators.dart';
import '../../design_system/components/app_inputs.dart';
import '../../design_system/components/app_paged_list.dart';
import '../../design_system/tokens/app_spacing.dart';
import '../../l10n/app_localizations.dart';

/// Development-only component showcase exercising all foundational states.
class ComponentShowcaseScreen extends StatefulWidget {
  const ComponentShowcaseScreen({super.key});

  @override
  State<ComponentShowcaseScreen> createState() =>
      _ComponentShowcaseScreenState();
}

class _ComponentShowcaseScreenState extends State<ComponentShowcaseScreen> {
  bool _isPending = false;
  String _searchQuery = '';
  int _loadedCount = 3;
  final _textController = TextEditingController();

  static const _allDemoItems = <String>[
    'DOC-101',
    'DOC-102',
    'DOC-103',
    'DOC-104',
    'DOC-105',
  ];

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    final filtered = _allDemoItems
        .take(_loadedCount)
        .where(
          (code) =>
              _searchQuery.isEmpty ||
              code.toLowerCase().contains(_searchQuery.toLowerCase()),
        )
        .toList();

    return Scaffold(
      appBar: AppBar(title: Text(l10n.showcaseTitle)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsetsDirectional.all(AppSpacing.gutter),
          children: [
            ErrorBanner(title: l10n.showcaseTitle, body: l10n.showcaseNotice),
            const SizedBox(height: AppSpacing.s20),

            Text(
              l10n.showcaseSectionButtons,
              style: theme.textTheme.titleLarge,
            ),
            const SizedBox(height: AppSpacing.s12),
            PrimaryButton(
              label: l10n.actionPrimaryIdle,
              pendingLabel: l10n.actionPrimaryPending,
              isPending: _isPending,
              icon: Icons.check,
              onPressed: () {
                setState(() => _isPending = true);
              },
            ),
            const SizedBox(height: AppSpacing.s8),
            PrimaryButton(label: l10n.actionPrimaryDisabled, onPressed: null),
            const SizedBox(height: AppSpacing.s8),
            Wrap(
              spacing: AppSpacing.s8,
              runSpacing: AppSpacing.s8,
              children: [
                SecondaryButton(
                  label: l10n.actionTogglePending,
                  onPressed: () => setState(() => _isPending = !_isPending),
                ),
                SecondaryButton(
                  label: l10n.actionShowFeedback,
                  onPressed: () => AppFeedback.show(
                    context,
                    l10n.feedbackSavedDemo(ArabicNumbers.bidiIsolate('#125')),
                  ),
                ),
                DestructiveAction(
                  label: l10n.actionDestructive,
                  onPressed: () async {
                    final confirmed = await ConfirmDialog.show(
                      context,
                      title: l10n.confirmReversalTitle,
                      body: l10n.confirmReversalBody,
                      confirmLabel: l10n.confirmActionLabel,
                      cancelLabel: l10n.cancelActionLabel,
                    );
                    if (confirmed && context.mounted) {
                      AppFeedback.show(
                        context,
                        l10n.feedbackSavedDemo('REV-01'),
                      );
                    }
                  },
                ),
              ],
            ),

            const SizedBox(height: AppSpacing.s24),
            Text(l10n.showcaseSectionInputs, style: theme.textTheme.titleLarge),
            const SizedBox(height: AppSpacing.s12),
            AppTextField(
              controller: _textController,
              label: l10n.labelTextField,
              hint: l10n.hintTextField,
            ),
            const SizedBox(height: AppSpacing.s12),
            AppTextField(
              label: l10n.labelTextField,
              errorText: l10n.errorInvalidNumber,
            ),
            const SizedBox(height: AppSpacing.s12),
            MoneyInput(
              label: l10n.labelMoneyInput,
              initialValue: const Money(125050),
            ),
            const SizedBox(height: AppSpacing.s12),
            QuantityInput(
              label: l10n.labelQuantityInput,
              initialValue: const Quantity(2500),
            ),
            const SizedBox(height: AppSpacing.s12),
            AppSearchField(
              label: l10n.labelSearchInput,
              onChanged: (q) => setState(() => _searchQuery = q),
            ),

            const SizedBox(height: AppSpacing.s24),
            Text(
              l10n.showcaseSectionCardsStatus,
              style: theme.textTheme.titleLarge,
            ),
            const SizedBox(height: AppSpacing.s12),
            MoneyCard(
              label: l10n.moneyCardCashLabel,
              amount: const Money(1450000),
              currencyLabel: l10n.currencyEgp,
              status: StatusLabel(
                label: l10n.statusSaved,
                icon: Icons.check_circle_outline,
                tone: StatusTone.success,
              ),
            ),
            const SizedBox(height: AppSpacing.s12),
            Wrap(
              spacing: AppSpacing.s8,
              runSpacing: AppSpacing.s8,
              children: [
                StatusLabel(
                  label: l10n.statusDraft,
                  icon: Icons.edit_outlined,
                  tone: StatusTone.neutral,
                ),
                StatusLabel(
                  label: l10n.statusNeedsReview,
                  icon: Icons.warning_amber_rounded,
                  tone: StatusTone.warning,
                ),
                StatusLabel(
                  label: l10n.statusShortage,
                  icon: Icons.remove_circle_outline,
                  tone: StatusTone.danger,
                ),
                StatusLabel(
                  label: l10n.statusReconciled,
                  icon: Icons.verified_outlined,
                  tone: StatusTone.info,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.s12),
            LayoutBuilder(
              builder: (context, constraints) {
                final isNarrow =
                    constraints.maxWidth < AppSpacing.narrowBreakpoint;
                final tiles = [
                  QuickActionTile(
                    label: l10n.quickActionNewSale,
                    icon: Icons.point_of_sale,
                    onTap: () {},
                  ),
                  QuickActionTile(
                    label: l10n.quickActionCollect,
                    icon: Icons.payments_outlined,
                    onTap: () {},
                  ),
                ];
                if (isNarrow) {
                  return Column(
                    children: [
                      tiles[0],
                      const SizedBox(height: AppSpacing.s8),
                      tiles[1],
                    ],
                  );
                }
                return Row(
                  children: [
                    Expanded(child: tiles[0]),
                    const SizedBox(width: AppSpacing.s8),
                    Expanded(child: tiles[1]),
                  ],
                );
              },
            ),

            const SizedBox(height: AppSpacing.s24),
            Text(l10n.showcaseSectionStates, style: theme.textTheme.titleLarge),
            const SizedBox(height: AppSpacing.s12),
            LoadingState(label: l10n.loadingStateLabel),
            const SizedBox(height: AppSpacing.s8),
            EmptyState(
              title: l10n.emptyStateTitle,
              body: l10n.emptyStateBody,
              actionLabel: l10n.emptyStateAction,
              onAction: () => setState(() => _searchQuery = ''),
            ),

            const SizedBox(height: AppSpacing.s24),
            Text(
              l10n.showcaseSectionPagedList,
              style: theme.textTheme.titleLarge,
            ),
            const SizedBox(height: AppSpacing.s8),
            PagedList<String>(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              items: filtered,
              itemKey: ValueKey.new,
              hasMore: _loadedCount < _allDemoItems.length,
              onLoadMore: () =>
                  setState(() => _loadedCount = _allDemoItems.length),
              onEmptyAction: () => setState(() => _searchQuery = ''),
              emptyActionLabel: l10n.emptyStateAction,
              itemBuilder: (context, code, index) => Card(
                child: ListTile(
                  title: Text(ArabicNumbers.bidiIsolate(code)),
                  subtitle: Text(l10n.statusDraft),
                  trailing: StatusLabel(
                    label: l10n.statusNotCounted,
                    icon: Icons.hourglass_empty,
                    tone: StatusTone.warning,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
