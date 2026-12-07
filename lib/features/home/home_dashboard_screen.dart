import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/bootstrap/app_providers.dart';
import '../../core/formatting/arabic_numbers.dart';
import '../../core/money/money.dart';
import '../../data/repositories/report_contracts.dart';
import '../../design_system/components/app_buttons.dart';
import '../../design_system/components/app_indicators.dart';
import '../../design_system/tokens/app_spacing.dart';
import '../../l10n/app_localizations.dart';
import '../purchases/cash_funding_sheet.dart';
import '../shared/app_failure_localizer.dart';
import 'dashboard_providers.dart';

/// Connected Home Dashboard backed by [ReportReadRepository.fetchDashboard].
class HomeDashboardScreen extends ConsumerWidget {
  const HomeDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final dashboardAsync = ref.watch(dashboardReportProvider);
    final devEnabled = ref.watch(devRoutesEnabledProvider);

    return RefreshIndicator(
      onRefresh: () async {
        ref.invalidate(dashboardReportProvider);
        await ref.read(dashboardReportProvider.future);
      },
      child: ListView(
        padding: const EdgeInsetsDirectional.all(AppSpacing.gutter),
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.appTitle,
                  style: theme.textTheme.headlineSmall,
                ),
              ),
              IconButton(
                tooltip: l10n.retryAction,
                onPressed: () => ref.invalidate(dashboardReportProvider),
                icon: const Icon(Icons.refresh),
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
            data: (report) => _DashboardMetrics(report: report),
          ),
          const SizedBox(height: AppSpacing.s20),
          Text(l10n.dashboardQuickActions, style: theme.textTheme.titleLarge),
          const SizedBox(height: AppSpacing.s12),
          LayoutBuilder(
            builder: (context, constraints) {
              final isNarrow =
                  constraints.maxWidth < AppSpacing.narrowBreakpoint;
              final actions = [
                QuickActionTile(
                  label: l10n.quickActionNewPurchase,
                  icon: Icons.add_shopping_cart_outlined,
                  onTap: () => context.push('/purchases/new'),
                ),
                QuickActionTile(
                  label: l10n.dashboardViewPurchases,
                  icon: Icons.receipt_long_outlined,
                  onTap: () => context.push('/purchases'),
                ),
                QuickActionTile(
                  label: l10n.dashboardProductsManage,
                  icon: Icons.inventory_2_outlined,
                  onTap: () => context.go('/inventory'),
                ),
                QuickActionTile(
                  label: l10n.dashboardAddCashFunding,
                  icon: Icons.account_balance_wallet_outlined,
                  onTap: () async {
                    final funded = await showCashFundingSheet(context, ref);
                    if (funded && context.mounted) {
                      AppFeedback.show(context, l10n.cashFundingSuccess);
                    }
                  },
                ),
              ];

              if (isNarrow) {
                return Column(
                  children: [
                    for (var i = 0; i < actions.length; i++) ...[
                      actions[i],
                      if (i < actions.length - 1)
                        const SizedBox(height: AppSpacing.s8),
                    ],
                  ],
                );
              }

              return Column(
                children: [
                  Row(
                    children: [
                      Expanded(child: actions[0]),
                      const SizedBox(width: AppSpacing.s8),
                      Expanded(child: actions[1]),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.s8),
                  Row(
                    children: [
                      Expanded(child: actions[2]),
                      const SizedBox(width: AppSpacing.s8),
                      Expanded(child: actions[3]),
                    ],
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: AppSpacing.s16),
          Card(
            child: Padding(
              padding: const EdgeInsetsDirectional.all(AppSpacing.s12),
              child: Row(
                children: [
                  StatusLabel(
                    label: l10n.dashboardComingSoonBadge,
                    icon: Icons.schedule_outlined,
                    tone: StatusTone.neutral,
                  ),
                  const SizedBox(width: AppSpacing.s12),
                  Expanded(
                    child: Text(
                      l10n.dashboardUnavailableNote,
                      style: theme.textTheme.bodyMedium,
                    ),
                  ),
                ],
              ),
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

class _DashboardMetrics extends StatelessWidget {
  const _DashboardMetrics({required this.report});

  final DashboardReport report;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final currency = l10n.currencyEgp;

    return Column(
      children: [
        MoneyCard(
          label: l10n.dashboardCashOnHand,
          amount: report.cashOnHand,
          currencyLabel: currency,
        ),
        const SizedBox(height: AppSpacing.s8),
        _MetricPairRow(
          firstLabel: l10n.dashboardSalesMonth,
          firstAmount: report.netSales,
          secondLabel: l10n.dashboardCollections,
          secondAmount: report.customerCollections,
          currency: currency,
        ),
        const SizedBox(height: AppSpacing.s8),
        _MetricPairRow(
          firstLabel: l10n.dashboardNetProfit,
          firstAmount: report.netProfit,
          secondLabel: l10n.dashboardInventoryValue,
          secondAmount: report.inventoryValue,
          currency: currency,
        ),
        const SizedBox(height: AppSpacing.s8),
        _MetricPairRow(
          firstLabel: l10n.dashboardCustomersDue,
          firstAmount: report.customerAmountsDue,
          secondLabel: l10n.dashboardSuppliersOwed,
          secondAmount: report.supplierAmountsOwed,
          currency: currency,
        ),
      ],
    );
  }
}

class _MetricPairRow extends StatelessWidget {
  const _MetricPairRow({
    required this.firstLabel,
    required this.firstAmount,
    required this.secondLabel,
    required this.secondAmount,
    required this.currency,
  });

  final String firstLabel;
  final Money firstAmount;
  final String secondLabel;
  final Money secondAmount;
  final String currency;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isNarrow = constraints.maxWidth < AppSpacing.narrowBreakpoint;
        final card1 = _SmallMetricCard(
          label: firstLabel,
          amount: firstAmount,
          currency: currency,
        );
        final card2 = _SmallMetricCard(
          label: secondLabel,
          amount: secondAmount,
          currency: currency,
        );
        if (isNarrow) {
          return Column(
            children: [
              card1,
              const SizedBox(height: AppSpacing.s8),
              card2,
            ],
          );
        }
        return Row(
          children: [
            Expanded(child: card1),
            const SizedBox(width: AppSpacing.s8),
            Expanded(child: card2),
          ],
        );
      },
    );
  }
}

class _SmallMetricCard extends StatelessWidget {
  const _SmallMetricCard({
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
    return Card(
      child: Padding(
        padding: const EdgeInsetsDirectional.all(AppSpacing.s12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: theme.textTheme.bodyMedium),
            const SizedBox(height: AppSpacing.s4),
            Text(
              ArabicNumbers.formatMoney(amount, currencyLabel: currency),
              style: theme.textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }
}
