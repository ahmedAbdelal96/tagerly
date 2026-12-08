import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/bootstrap/app_providers.dart';
import '../../core/formatting/arabic_numbers.dart';
import '../../core/money/money.dart';
import '../../data/repositories/backend_read_contracts.dart';
import '../../data/repositories/reconciliation_read_contracts.dart';
import '../../data/repositories/report_contracts.dart';
import '../../design_system/components/app_buttons.dart';
import '../../design_system/components/app_indicators.dart';
import '../../design_system/theme/tagerly_theme.dart';
import '../../design_system/tokens/app_colors.dart';
import '../../design_system/tokens/app_spacing.dart';
import '../../l10n/app_localizations.dart';
import '../shared/app_failure_localizer.dart';
import 'dashboard_providers.dart';

/// Connected Home Dashboard backed by bounded report and document reads.
class HomeDashboardScreen extends ConsumerWidget {
  const HomeDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final dashboardAsync = ref.watch(dashboardReportProvider);
    final recentAsync = ref.watch(recentDashboardDocumentsProvider);
    final cashCountAsync = ref.watch(latestCashReconciliationProvider);
    final devEnabled = ref.watch(devRoutesEnabledProvider);

    return RefreshIndicator(
      onRefresh: () async {
        ref.invalidate(dashboardReportProvider);
        ref.invalidate(recentDashboardDocumentsProvider);
        await ref.read(dashboardReportProvider.future);
      },
      child: ListView(
        padding: const EdgeInsetsDirectional.fromSTEB(
          AppSpacing.narrowGutter,
          AppSpacing.s8,
          AppSpacing.narrowGutter,
          AppSpacing.s20,
        ),
        children: [
          Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: AppColors.deepNavy,
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusMedium,
                        ),
                      ),
                      child: const Icon(
                        Icons.storefront_outlined,
                        color: AppColors.surface,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.s8),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.appTitle,
                          style: theme.textTheme.headlineSmall,
                        ),
                        Text(
                          l10n.dashboardToday,
                          style: theme.textTheme.labelSmall,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              IconButton.filledTonal(
                tooltip: l10n.dashboardReports,
                onPressed: () => context.push('/reports'),
                icon: const Icon(Icons.bar_chart_outlined, size: 18),
              ),
              IconButton.filledTonal(
                tooltip: l10n.dashboardSettings,
                onPressed: () => context.push('/settings'),
                icon: const Icon(Icons.settings_outlined),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s12),
          dashboardAsync.when(
            loading: () => LoadingState(label: l10n.loadingStateLabel),
            error: (error, _) => ErrorBanner(
              title: l10n.errorBannerTitle,
              body: AppFailureLocalizer.message(l10n, error),
              retryLabel: l10n.retryAction,
              onRetry: () => ref.invalidate(dashboardReportProvider),
            ),
            data: (report) => _DashboardBody(
              report: report,
              recentAsync: recentAsync,
              cashCountAsync: cashCountAsync,
            ),
          ),
          if (devEnabled) ...[
            const SizedBox(height: AppSpacing.s16),
            SecondaryButton(
              label: l10n.openComponentShowcase,
              icon: Icons.widgets_outlined,
              expand: true,
              onPressed: () => context.push('/dev/showcase'),
            ),
          ],
        ],
      ),
    );
  }
}

class _DashboardBody extends StatelessWidget {
  const _DashboardBody({
    required this.report,
    required this.recentAsync,
    required this.cashCountAsync,
  });

  final DashboardReport report;
  final AsyncValue<DocumentHistoryPage> recentAsync;
  final AsyncValue<LatestCashReconciliation?> cashCountAsync;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Column(
      children: [
        _CashSummaryCard(report: report),
        const SizedBox(height: AppSpacing.s8),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: Text(
            l10n.dashboardQuickActions,
            style: theme.textTheme.titleLarge,
          ),
        ),
        const SizedBox(height: AppSpacing.s8),
        const _QuickActions(),
        const SizedBox(height: AppSpacing.s8),
        _LatestCashCountCard(asyncCount: cashCountAsync),
        const SizedBox(height: AppSpacing.s8),
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.dashboardRecentActivity,
                style: theme.textTheme.titleLarge,
              ),
            ),
            TextButton(
              onPressed: () => context.go('/operations'),
              child: Text(l10n.dashboardViewAll),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.s8),
        _RecentDocuments(asyncPage: recentAsync),
      ],
    );
  }
}

class _LatestCashCountCard extends StatelessWidget {
  const _LatestCashCountCard({required this.asyncCount});

  final AsyncValue<LatestCashReconciliation?> asyncCount;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: AppSpacing.s12,
          vertical: AppSpacing.s8,
        ),
        child: Row(
          children: [
            Icon(
              asyncCount.asData?.value?.variance.isZero == true
                  ? Icons.check_circle_outline
                  : Icons.fact_check_outlined,
              color: theme.colorScheme.primary,
            ),
            const SizedBox(width: AppSpacing.s8),
            Expanded(
              child: asyncCount.when(
                loading: () => Text(
                  l10n.dashboardLastCount,
                  style: theme.textTheme.titleMedium,
                ),
                error: (_, _) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.dashboardLastCount,
                      style: theme.textTheme.titleMedium,
                    ),
                    Text(
                      l10n.dashboardCountUnavailable,
                      style: theme.textTheme.labelSmall,
                    ),
                  ],
                ),
                data: (count) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.dashboardLastCount,
                      style: theme.textTheme.titleMedium,
                    ),
                    Text(
                      count == null
                          ? l10n.dashboardCountUnavailable
                          : (count.status == 'confirmed'
                                ? l10n.dashboardCountConfirmed
                                : l10n.dashboardCountReview),
                      style: theme.textTheme.labelSmall,
                    ),
                    if (count != null)
                      Text(
                        l10n.dashboardCountVariance(
                          ArabicNumbers.formatMoney(
                            count.variance,
                            currencyLabel: l10n.currencyEgp,
                          ),
                        ),
                        style: theme.textTheme.labelSmall,
                      ),
                  ],
                ),
              ),
            ),
            TextButton(
              onPressed: () => context.push('/reconciliation'),
              child: Text(l10n.dashboardCountAction),
            ),
          ],
        ),
      ),
    );
  }
}

class _CashSummaryCard extends StatelessWidget {
  const _CashSummaryCard({required this.report});

  final DashboardReport report;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final currency = l10n.currencyEgp;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border.all(color: theme.colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(AppSpacing.radiusMedium),
      ),
      child: Padding(
        padding: const EdgeInsetsDirectional.all(AppSpacing.s12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.dashboardCashOnHand,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
                Icon(
                  Icons.visibility_outlined,
                  color: theme.colorScheme.primary,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.s8),
            Text(
              ArabicNumbers.formatMoney(
                report.cashOnHand,
                currencyLabel: currency,
              ),
              style: theme.textTheme.headlineMedium?.copyWith(
                color: theme.colorScheme.onSurface,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: AppSpacing.s12),
            Divider(height: 1, color: theme.colorScheme.outlineVariant),
            const SizedBox(height: AppSpacing.s8),
            Row(
              children: [
                Expanded(
                  child: _DashboardInlineMetric(
                    label: l10n.dashboardSalesMonth,
                    amount: report.netSales,
                    currency: currency,
                  ),
                ),
                Expanded(
                  child: _DashboardInlineMetric(
                    label: l10n.dashboardCustomersDue,
                    amount: report.customerAmountsDue,
                    currency: currency,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _DashboardInlineMetric extends StatelessWidget {
  const _DashboardInlineMetric({
    required this.label,
    required this.amount,
    required this.currency,
  });

  final String label;
  final Money amount;
  final String currency;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.labelSmall?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: AppSpacing.s4),
        Text(
          ArabicNumbers.formatMoney(amount, currencyLabel: currency),
          style: theme.textTheme.titleMedium?.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ],
    );
  }
}

class _QuickActions extends StatelessWidget {
  const _QuickActions();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final actions = [
      QuickActionTile(
        label: l10n.quickActionNewSale,
        subtitle: l10n.dashboardSaleSubtitle,
        icon: Icons.point_of_sale_outlined,
        emphasized: true,
        compact: true,
        accent: context.semanticColors.sales.accent,
        accentContainer: context.semanticColors.sales.container,
        accentOnContainer: context.semanticColors.sales.onContainer,
        onTap: () => context.push('/sales/new'),
      ),
      QuickActionTile(
        label: l10n.quickActionNewPurchase,
        subtitle: l10n.dashboardPurchaseSubtitle,
        icon: Icons.add_shopping_cart_outlined,
        compact: true,
        accent: context.semanticColors.purchases.accent,
        accentContainer: context.semanticColors.purchases.container,
        accentOnContainer: context.semanticColors.purchases.onContainer,
        onTap: () => context.push('/purchases/new'),
      ),
      QuickActionTile(
        label: l10n.dashboardExpenseAndSupply,
        subtitle: l10n.dashboardExpenseSubtitle,
        icon: Icons.receipt_long_outlined,
        compact: true,
        accent: context.semanticColors.expenses.accent,
        accentContainer: context.semanticColors.expenses.container,
        accentOnContainer: context.semanticColors.expenses.onContainer,
        onTap: () => context.go('/operations'),
      ),
      QuickActionTile(
        label: l10n.quickActionCollect,
        subtitle: l10n.dashboardCollectionSubtitle,
        icon: Icons.payments_outlined,
        compact: true,
        accent: context.semanticColors.collections.accent,
        accentContainer: context.semanticColors.collections.container,
        accentOnContainer: context.semanticColors.collections.onContainer,
        onTap: () => context.push('/collections/new'),
      ),
      QuickActionTile(
        label: l10n.dashboardReturnToSupplier,
        subtitle: l10n.dashboardReturnSubtitle,
        icon: Icons.assignment_return_outlined,
        compact: true,
        accent: context.semanticColors.returns.accent,
        accentContainer: context.semanticColors.returns.container,
        accentOnContainer: context.semanticColors.returns.onContainer,
        onTap: () => context.push('/returns/new'),
      ),
      QuickActionTile(
        label: l10n.dashboardVehicleCount,
        subtitle: l10n.dashboardCountSubtitle,
        icon: Icons.fact_check_outlined,
        compact: true,
        accent: context.semanticColors.reconciliation.accent,
        accentContainer: context.semanticColors.reconciliation.container,
        accentOnContainer: context.semanticColors.reconciliation.onContainer,
        onTap: () => context.push('/reconciliation'),
      ),
    ];
    return LayoutBuilder(
      builder: (context, constraints) {
        final textScale = MediaQuery.textScalerOf(context).scale(1);
        final columns = constraints.maxWidth >= 360 && textScale <= 1.3 ? 3 : 2;
        final rows = <Widget>[];
        for (var index = 0; index < actions.length; index += columns) {
          final row = actions.skip(index).take(columns).toList(growable: false);
          rows.add(
            Row(
              children: [
                for (var i = 0; i < row.length; i++) ...[
                  if (i > 0) const SizedBox(width: AppSpacing.s8),
                  Expanded(child: row[i]),
                ],
                if (row.length < columns)
                  for (var i = row.length; i < columns; i++)
                    const Expanded(child: SizedBox()),
              ],
            ),
          );
        }
        return Column(
          children: [
            for (var i = 0; i < rows.length; i++) ...[
              rows[i],
              if (i < rows.length - 1) const SizedBox(height: AppSpacing.s8),
            ],
          ],
        );
      },
    );
  }
}

class _RecentDocuments extends StatelessWidget {
  const _RecentDocuments({required this.asyncPage});

  final AsyncValue<DocumentHistoryPage> asyncPage;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return asyncPage.when(
      loading: () => LoadingState(label: l10n.loadingStateLabel),
      error: (error, _) => ErrorBanner(
        title: l10n.errorBannerTitle,
        body: AppFailureLocalizer.message(l10n, error),
      ),
      data: (page) {
        if (page.items.isEmpty) {
          return EmptyState(
            icon: Icons.receipt_long_outlined,
            title: l10n.emptyStateTitle,
            body: l10n.dashboardUnavailableNote,
          );
        }
        return Card(
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              for (var i = 0; i < page.items.length; i++) ...[
                _RecentDocumentRow(entry: page.items[i]),
                if (i < page.items.length - 1) const Divider(height: 1),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _RecentDocumentRow extends StatelessWidget {
  const _RecentDocumentRow({required this.entry});

  final DocumentHistoryEntry entry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final label = switch (entry.documentType) {
      'purchase' => l10n.dashboardDocumentPurchase,
      'sale' => l10n.dashboardDocumentSale,
      'customer_collection' => l10n.dashboardDocumentCollection,
      'expense' => l10n.dashboardDocumentExpense,
      'purchase_return' => l10n.dashboardDocumentPurchaseReturn,
      'sale_return' => l10n.dashboardDocumentSaleReturn,
      _ => l10n.dashboardDocumentUnknown,
    };
    return InkWell(
      onTap: () => context.go('/operations'),
      child: Padding(
        padding: const EdgeInsetsDirectional.all(AppSpacing.s12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: theme.textTheme.titleMedium),
                  Text(entry.externalId, style: theme.textTheme.labelSmall),
                ],
              ),
            ),
            Text(
              ArabicNumbers.formatMoney(
                Money(entry.totalMinor),
                currencyLabel: l10n.currencyEgp,
              ),
              style: theme.textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }
}
