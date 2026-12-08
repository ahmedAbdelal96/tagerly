import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/formatting/arabic_numbers.dart';
import '../../core/money/money.dart';
import '../../data/repositories/backend_read_contracts.dart';
import '../../design_system/components/app_buttons.dart';
import '../../design_system/components/app_paged_list.dart';
import '../../design_system/tokens/app_colors.dart';
import '../../design_system/tokens/app_spacing.dart';
import '../../l10n/app_localizations.dart';
import '../shared/app_failure_localizer.dart';
import 'purchase_history_providers.dart';

/// Purchase history list screen (also hosts the Phase 4.1 Operations tab).
class PurchaseHistoryScreen extends ConsumerWidget {
  const PurchaseHistoryScreen({super.key, this.showOperationsNotice = false});

  final bool showOperationsNotice;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final state = ref.watch(purchaseHistoryProvider);
    final notifier = ref.read(purchaseHistoryProvider.notifier);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(
            AppSpacing.narrowGutter,
            AppSpacing.s8,
            AppSpacing.gutter,
            AppSpacing.s8,
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  l10n.purchasesHistoryTitle,
                  style: theme.textTheme.titleLarge,
                ),
              ),
              PrimaryButton(
                label: l10n.quickActionNewPurchase,
                icon: Icons.add_shopping_cart_outlined,
                expand: false,
                onPressed: () => context.push('/purchases/new'),
              ),
            ],
          ),
        ),
        if (showOperationsNotice)
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(
              AppSpacing.gutter,
              AppSpacing.s4,
              AppSpacing.gutter,
              AppSpacing.s8,
            ),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsetsDirectional.all(AppSpacing.s12),
              decoration: BoxDecoration(
                color: AppColors.primaryContainer,
                borderRadius: BorderRadius.circular(AppSpacing.radiusMedium),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.info_outline,
                    color: AppColors.primary,
                    size: 18,
                  ),
                  const SizedBox(width: AppSpacing.s8),
                  Expanded(
                    child: Text(
                      '${l10n.dashboardComingSoonBadge}: ${l10n.operationsPlaceholderBody}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        Expanded(
          child: PagedList<DocumentHistoryEntry>(
            items: state.items,
            itemKey: (entry) => ValueKey(entry.id),
            isLoadingInitial: state.isLoading,
            isLoadingMore: state.isLoadingMore,
            hasMore: state.hasMore,
            onLoadMore: notifier.loadMore,
            errorTitle: state.error == null ? null : l10n.errorBannerTitle,
            errorBody: state.error == null
                ? null
                : AppFailureLocalizer.message(l10n, state.error!),
            onRetry: notifier.refresh,
            emptyTitle: l10n.purchasesEmptyTitle,
            emptyBody: l10n.purchasesEmptyBody,
            emptyActionLabel: l10n.quickActionNewPurchase,
            onEmptyAction: () => context.push('/purchases/new'),
            itemBuilder: (context, entry, _) {
              return _PurchaseHistoryTile(
                entry: entry,
                onTap: () => context.push('/purchases/${entry.id}'),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _PurchaseHistoryTile extends StatelessWidget {
  const _PurchaseHistoryTile({required this.entry, required this.onTap});

  final DocumentHistoryEntry entry;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final dateText = _formatBusinessDate(entry.businessDate);

    return Material(
      color: Theme.of(context).colorScheme.surface,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMedium),
        child: Padding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: AppSpacing.s12,
            vertical: AppSpacing.s8,
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      ArabicNumbers.bidiIsolate(entry.externalId),
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: AppSpacing.s4),
                    Text(
                      dateText,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.s8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    ArabicNumbers.formatMoney(
                      Money(entry.totalMinor),
                      currencyLabel: l10n.currencyEgp,
                    ),
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.s4),
                  const Icon(
                    Icons.chevron_left,
                    color: AppColors.textSecondary,
                    size: 18,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

String _formatBusinessDate(int yyyymmdd) {
  final raw = yyyymmdd.toString().padLeft(8, '0');
  if (raw.length != 8) return raw;
  return ArabicNumbers.bidiIsolate(
    '${raw.substring(0, 4)}-${raw.substring(4, 6)}-${raw.substring(6, 8)}',
  );
}
