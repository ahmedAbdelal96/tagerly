import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/bootstrap/app_providers.dart';
import '../../core/formatting/arabic_numbers.dart';
import '../../core/money/money.dart';
import '../../data/repositories/report_contracts.dart';
import '../../data/repositories/report_read_repository.dart';
import '../../design_system/components/app_indicators.dart';
import '../../design_system/components/compact_segmented_control.dart';
import '../../design_system/tokens/app_spacing.dart';
import '../../design_system/theme/tagerly_theme.dart';
import '../../l10n/app_localizations.dart';
import '../shared/app_failure_localizer.dart';

enum ReportsPeriodPreset { today, week, month, custom }

@immutable
final class ReportsPeriodState {
  const ReportsPeriodState({required this.preset, required this.period});

  final ReportsPeriodPreset preset;
  final ReportPeriod period;

  ReportsPeriodState copyWith({
    ReportsPeriodPreset? preset,
    ReportPeriod? period,
  }) => ReportsPeriodState(
    preset: preset ?? this.preset,
    period: period ?? this.period,
  );
}

final reportsPeriodProvider =
    NotifierProvider<ReportsPeriodNotifier, ReportsPeriodState>(
      ReportsPeriodNotifier.new,
    );

class ReportsPeriodNotifier extends Notifier<ReportsPeriodState> {
  @override
  ReportsPeriodState build() => ReportsPeriodState(
    preset: ReportsPeriodPreset.month,
    period: _periodFor(ReportsPeriodPreset.month),
  );

  void setPreset(ReportsPeriodPreset preset) {
    state = state.copyWith(preset: preset, period: _periodFor(preset));
  }

  void setCustom(DateTimeRange range) {
    state = state.copyWith(
      preset: ReportsPeriodPreset.custom,
      period: ReportPeriod(
        startBusinessDate: _dateValue(range.start),
        endBusinessDateExclusive: _dateValue(
          range.end.add(const Duration(days: 1)),
        ),
      ),
    );
  }
}

final reportsProvider =
    FutureProvider.autoDispose<
      ({
        DashboardReport dashboard,
        ProfitReport profit,
        OperationalTotalsReport operations,
        ExpenseReport expenses,
        ProductProfitPage products,
      })
    >((ref) async {
      final session = await ref.watch(licensedDatabaseSessionProvider.future);
      final period = ref.watch(reportsPeriodProvider).period;
      return session.read((db) async {
        final repository = ReportReadRepository(db);
        return (
          dashboard: await repository.fetchDashboard(period),
          profit: await repository.fetchProfitReport(period),
          operations: await repository.fetchOperationalTotals(period),
          expenses: await repository.fetchExpenseReport(period),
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
      body: Column(
        children: [
          _ReportsPeriodBar(
            state: ref.watch(reportsPeriodProvider),
            onPreset: ref.read(reportsPeriodProvider.notifier).setPreset,
            onCustom: ref.read(reportsPeriodProvider.notifier).setCustom,
          ),
          Expanded(
            child: ref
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
          ),
        ],
      ),
    );
  }
}

class _ReportsPeriodBar extends StatelessWidget {
  const _ReportsPeriodBar({
    required this.state,
    required this.onPreset,
    required this.onCustom,
  });

  final ReportsPeriodState state;
  final ValueChanged<ReportsPeriodPreset> onPreset;
  final ValueChanged<DateTimeRange> onCustom;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpacing.narrowGutter,
        AppSpacing.s8,
        AppSpacing.narrowGutter,
        0,
      ),
      child: Row(
        children: [
          Expanded(
            child: CompactSegmentedControl<ReportsPeriodPreset>(
              items: const [
                ReportsPeriodPreset.today,
                ReportsPeriodPreset.week,
                ReportsPeriodPreset.month,
                ReportsPeriodPreset.custom,
              ],
              selected: state.preset,
              label: (item) => switch (item) {
                ReportsPeriodPreset.today => l10n.reportsToday,
                ReportsPeriodPreset.week => l10n.reportsWeek,
                ReportsPeriodPreset.month => l10n.reportsMonth,
                ReportsPeriodPreset.custom => l10n.reportsCustom,
              },
              onChanged: (item) async {
                if (item != ReportsPeriodPreset.custom) {
                  onPreset(item);
                  return;
                }
                final picked = await showDateRangePicker(
                  context: context,
                  firstDate: DateTime(2020),
                  lastDate: DateTime.now(),
                  initialDateRange: _dateRangeFor(state.period),
                );
                if (picked != null) onCustom(picked);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ReportBody extends StatelessWidget {
  const _ReportBody({required this.data});

  final ({
    DashboardReport dashboard,
    ProfitReport profit,
    OperationalTotalsReport operations,
    ExpenseReport expenses,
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
          _periodLabel(l10n, data.profit.period),
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: AppSpacing.s8),
        Text(
          l10n.reportsPeriodMetricsTitle,
          style: Theme.of(context).textTheme.titleSmall,
        ),
        const SizedBox(height: AppSpacing.s4),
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
              value: data.expenses.total,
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
            InkWell(
              onTap: () => _showProductProfitDetails(context, product),
              child: Padding(
                padding: const EdgeInsetsDirectional.symmetric(
                  vertical: AppSpacing.s8,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            product.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            '${l10n.reportsSoldQuantity}: ${product.netSoldQuantity}',
                            style: Theme.of(context).textTheme.labelSmall,
                          ),
                        ],
                      ),
                    ),
                    Text(_money(context, product.grossProfit)),
                    const SizedBox(width: AppSpacing.s4),
                    const Icon(Icons.chevron_left, size: 18),
                  ],
                ),
              ),
            ),
        const Divider(height: AppSpacing.s24),
        Text(
          l10n.reportsOperationalTotalsTitle,
          style: Theme.of(context).textTheme.titleSmall,
        ),
        _ReportLine(
          label: l10n.reportsPurchases,
          value: data.operations.purchasesNet,
        ),
        _ReportLine(
          label: l10n.reportsReturns,
          value: data.operations.salesReturns,
        ),
        _ReportLine(
          label: l10n.reportsCollections,
          value: data.dashboard.customerCollections,
        ),
        const Divider(height: AppSpacing.s24),
        Text(
          l10n.reportsCurrentBalancesTitle,
          style: Theme.of(context).textTheme.titleSmall,
        ),
        _ReportLine(
          label: l10n.reportsCashOnHand,
          value: data.dashboard.cashOnHand,
        ),
        _ReportLine(
          label: l10n.reportsCustomerDue,
          value: data.dashboard.customerAmountsDue,
        ),
        _ReportLine(
          label: l10n.reportsSupplierOwed,
          value: data.dashboard.supplierAmountsOwed,
        ),
        _ReportLine(
          label: l10n.reportsInventoryValue,
          value: data.dashboard.inventoryValue,
        ),
      ],
    );
  }
}

Future<void> _showProductProfitDetails(
  BuildContext context,
  ProductProfitRow product,
) async {
  final l10n = AppLocalizations.of(context);
  await showModalBottomSheet<void>(
    context: context,
    useSafeArea: true,
    builder: (context) => SafeArea(
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(
          AppSpacing.gutter,
          AppSpacing.s16,
          AppSpacing.gutter,
          AppSpacing.gutter,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(product.name, style: Theme.of(context).textTheme.titleLarge),
            Text(product.code, style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: AppSpacing.s12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(l10n.reportsSoldQuantity),
                Text(product.netSoldQuantity.toString()),
              ],
            ),
            _ReportLine(label: l10n.reportsNetSales, value: product.netSales),
            _ReportLine(label: l10n.reportsCostOfGoods, value: product.netCogs),
            _ReportLine(
              label: l10n.reportsGrossProfit,
              value: product.grossProfit,
            ),
          ],
        ),
      ),
    ),
  );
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

ReportPeriod _periodFor(ReportsPeriodPreset preset, [DateTime? now]) {
  final today = now ?? DateTime.now();
  final value = _dateValue(today);
  switch (preset) {
    case ReportsPeriodPreset.today:
      return ReportPeriod(
        startBusinessDate: value,
        endBusinessDateExclusive: _dateValue(
          today.add(const Duration(days: 1)),
        ),
      );
    case ReportsPeriodPreset.week:
      final start = today.subtract(Duration(days: today.weekday - 1));
      return ReportPeriod(
        startBusinessDate: _dateValue(start),
        endBusinessDateExclusive: _dateValue(
          today.add(const Duration(days: 1)),
        ),
      );
    case ReportsPeriodPreset.month:
      return ReportPeriod(
        startBusinessDate: today.year * 10000 + today.month * 100 + 1,
        endBusinessDateExclusive: _dateValue(
          today.add(const Duration(days: 1)),
        ),
      );
    case ReportsPeriodPreset.custom:
      return ReportPeriod(
        startBusinessDate: value,
        endBusinessDateExclusive: _dateValue(
          today.add(const Duration(days: 1)),
        ),
      );
  }
}

DateTimeRange _dateRangeFor(ReportPeriod period) {
  final start = _dateToDateTime(period.startBusinessDate);
  final endExclusive = _dateToDateTime(period.endBusinessDateExclusive);
  return DateTimeRange(
    start: start,
    end: endExclusive.subtract(const Duration(days: 1)),
  );
}

String _periodLabel(AppLocalizations l10n, ReportPeriod period) {
  final end = _dateToDateTime(period.endBusinessDateExclusive)
      .subtract(const Duration(days: 1));
  return '${l10n.reportsTitle}: ${_formatReportDate(_dateToDateTime(period.startBusinessDate))} - ${_formatReportDate(end)}';
}

String _formatReportDate(DateTime value) => ArabicNumbers.bidiIsolate(
  '${value.day.toString().padLeft(2, '0')}/${value.month.toString().padLeft(2, '0')}/${value.year}',
);

DateTime _dateToDateTime(int value) {
  final raw = value.toString().padLeft(8, '0');
  return DateTime(
    int.parse(raw.substring(0, 4)),
    int.parse(raw.substring(4, 6)),
    int.parse(raw.substring(6, 8)),
  );
}

int _dateValue(DateTime value) =>
    value.year * 10000 + value.month * 100 + value.day;
