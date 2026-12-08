import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/bootstrap/app_providers.dart';
import '../../core/formatting/arabic_numbers.dart';
import '../../core/money/money.dart';
import '../../data/repositories/report_contracts.dart';
import '../../data/repositories/report_read_repository.dart';
import '../../design_system/components/app_indicators.dart';
import '../../design_system/tokens/app_spacing.dart';
import '../../design_system/theme/tagerly_theme.dart';
import '../../l10n/app_localizations.dart';
import '../home/dashboard_providers.dart';
import '../shared/app_failure_localizer.dart';

final reportsProvider =
    FutureProvider.autoDispose<
      ({
        ProfitReport profit,
        OperationalTotalsReport operations,
        ProductProfitPage products,
      })
    >((ref) async {
      final session = await ref.watch(licensedDatabaseSessionProvider.future);
      final period = currentMonthReportPeriod();
      return session.read((db) async {
        final repository = ReportReadRepository(db);
        return (
          profit: await repository.fetchProfitReport(period),
          operations: await repository.fetchOperationalTotals(period),
          products: await repository.fetchProductProfitPage(period, limit: 10),
        );
      });
    });

class ReportsScreen extends ConsumerWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.reportsTitle)),
      body: ref
          .watch(reportsProvider)
          .when(
            loading: () => LoadingState(label: l10n.loadingStateLabel),
            error: (error, _) => ErrorState(
              title: l10n.errorBannerTitle,
              body: AppFailureLocalizer.message(l10n, error),
              retryLabel: l10n.retryAction,
              onRetry: () => ref.invalidate(reportsProvider),
            ),
            data: (data) => _ReportBody(data: data),
          ),
    );
  }
}

class _ReportBody extends StatelessWidget {
  const _ReportBody({required this.data});

  final ({
    ProfitReport profit,
    OperationalTotalsReport operations,
    ProductProfitPage products,
  })
  data;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final profit = data.profit;
    return ListView(
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpacing.narrowGutter,
        AppSpacing.s8,
        AppSpacing.narrowGutter,
        AppSpacing.s24,
      ),
      children: [
        Text(
          l10n.reportsMonthLabel,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: AppSpacing.s8),
        Wrap(
          spacing: AppSpacing.s8,
          runSpacing: AppSpacing.s8,
          children: [
            _Metric(
              label: l10n.reportsNetSales,
              value: profit.netSales,
              color: context.semanticColors.sales.accent,
            ),
            _Metric(
              label: l10n.reportsGrossProfit,
              value: profit.grossProfit,
              color: context.semanticColors.collections.accent,
            ),
            _Metric(
              label: l10n.reportsExpenses,
              value: profit.businessExpenses,
              color: context.semanticColors.expenses.accent,
            ),
            _Metric(
              label: l10n.reportsNetProfit,
              value: profit.netProfit,
              color: context.semanticColors.accounts.accent,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.s16),
        Text(
          l10n.reportsProductsTitle,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: AppSpacing.s4),
        if (data.products.items.isEmpty)
          Text(l10n.reportsNoProducts)
        else
          for (final product in data.products.items)
            Padding(
              padding: const EdgeInsetsDirectional.symmetric(
                vertical: AppSpacing.s8,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      product.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Text(_money(context, product.grossProfit)),
                ],
              ),
            ),
        const Divider(height: AppSpacing.s24),
        _ReportLine(
          label: l10n.reportsPurchases,
          value: data.operations.purchasesNet,
        ),
        _ReportLine(
          label: l10n.reportsReturns,
          value: data.operations.salesReturns,
        ),
      ],
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final Money value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 160,
      child: Material(
        color: color.withValues(alpha: .08),
        borderRadius: BorderRadius.circular(AppSpacing.radiusMedium),
        child: Padding(
          padding: const EdgeInsetsDirectional.all(AppSpacing.s12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: Theme.of(context).textTheme.labelMedium),
              const SizedBox(height: AppSpacing.s4),
              Text(
                _money(context, value),
                style: Theme.of(context).textTheme.titleMedium
                    ?.copyWith(color: color, fontWeight: FontWeight.w700),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ReportLine extends StatelessWidget {
  const _ReportLine({required this.label, required this.value});

  final String label;
  final Money value;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [Text(label), Text(_money(context, value))],
  );
}

String _money(BuildContext context, Money value) => ArabicNumbers.formatMoney(
  value,
  currencyLabel: AppLocalizations.of(context).currencyEgp,
);
