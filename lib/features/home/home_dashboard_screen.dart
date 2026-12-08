import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/bootstrap/app_providers.dart';
import '../../core/formatting/arabic_numbers.dart';
import '../../core/money/money.dart';
import '../../data/repositories/backend_read_contracts.dart';
import '../../data/repositories/report_contracts.dart';
import '../../design_system/components/app_buttons.dart';
import '../../design_system/components/app_indicators.dart';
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
    final devEnabled = ref.watch(devRoutesEnabledProvider);

    return RefreshIndicator(
      onRefresh: () async {
        ref.invalidate(dashboardReportProvider);
        ref.invalidate(recentDashboardDocumentsProvider);
        await ref.read(dashboardReportProvider.future);
      },
      child: ListView(
        padding: const EdgeInsetsDirectional.fromSTEB(
          AppSpacing.gutter,
          AppSpacing.s12,
          AppSpacing.gutter,
          AppSpacing.s32,
        ),
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.appTitle, style: theme.textTheme.headlineSmall),
                    Text(
                      l10n.dashboardToday,
                      style: theme.textTheme.labelSmall,
                    ),
                  ],
                ),
              ),
              TextButton.icon(
                onPressed: () => context.push('/reports'),
                icon: const Icon(Icons.bar_chart_outlined, size: 18),
                label: Text(l10n.dashboardReports),
              ),
              IconButton(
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
            data: (report) =>
                _DashboardBody(report: report, recentAsync: recentAsync),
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
  const _DashboardBody({required this.report, required this.recentAsync});

  final DashboardReport report;
  final AsyncValue<DocumentHistoryPage> recentAsync;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Column(
      children: [
        _CashSummaryCard(report: report),
        const SizedBox(height: AppSpacing.s16),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: Text(
            l10n.dashboardQuickActions,
            style: theme.textTheme.titleLarge,
          ),
        ),
        const SizedBox(height: AppSpacing.s8),
        const _QuickActions(),
        const SizedBox(height: AppSpacing.s16),
        Card(
          child: Padding(
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: AppSpacing.s12,
              vertical: AppSpacing.s8,
            ),
            child: Row(
              children: [
                Icon(
                  Icons.check_circle_outline,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: AppSpacing.s8),
                Expanded(
                  child: Column(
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
                ),
                TextButton(
                  onPressed: () => context.push('/reconciliation'),
                  child: Text(l10n.dashboardCountAction),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.s16),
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
              child: Text(l10n.dashboardViewStock),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.s8),
        _RecentDocuments(asyncPage: recentAsync),
      ],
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
    return Card(
      child: Padding(
        padding: const EdgeInsetsDirectional.all(AppSpacing.s16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.dashboardCashOnHand,
                    style: theme.textTheme.bodyLarge,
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
              style: theme.textTheme.displaySmall,
            ),
            const SizedBox(height: AppSpacing.s12),
            const Divider(height: 1),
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
        Text(label, style: theme.textTheme.labelSmall),
        const SizedBox(height: AppSpacing.s4),
        Text(
          ArabicNumbers.formatMoney(amount, currencyLabel: currency),
          style: theme.textTheme.titleMedium,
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
        icon: Icons.point_of_sale_outlined,
        emphasized: true,
        vertical: true,
        onTap: () => context.push('/sales/new'),
      ),
      QuickActionTile(
        label: l10n.quickActionNewPurchase,
        icon: Icons.add_shopping_cart_outlined,
        vertical: true,
        onTap: () => context.push('/purchases/new'),
      ),
      QuickActionTile(
        label: l10n.dashboardExpenseAndSupply,
        icon: Icons.receipt_long_outlined,
        vertical: true,
        onTap: () => context.go('/operations'),
      ),
      QuickActionTile(
        label: l10n.quickActionCollect,
        icon: Icons.payments_outlined,
        vertical: true,
        onTap: () => context.push('/collections/new'),
      ),
      QuickActionTile(
        label: l10n.dashboardReturnToSupplier,
        icon: Icons.assignment_return_outlined,
        vertical: true,
        onTap: () => context.push('/returns/new'),
      ),
      QuickActionTile(
        label: l10n.dashboardVehicleCount,
        icon: Icons.fact_check_outlined,
        vertical: true,
        onTap: () => context.push('/reconciliation'),
      ),
    ];
    return Column(
      children: [
        for (var row = 0; row < 3; row++) ...[
          Row(
            children: [
              Expanded(child: actions[row * 2]),
              const SizedBox(width: AppSpacing.s8),
              Expanded(child: actions[row * 2 + 1]),
            ],
          ),
          if (row < 2) const SizedBox(height: AppSpacing.s8),
        ],
      ],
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
