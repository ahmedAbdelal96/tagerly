import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/bootstrap/app_providers.dart';
import '../../core/formatting/arabic_numbers.dart';
import '../../core/money/money.dart';
import '../../data/repositories/backend_read_contracts.dart';
import '../../data/repositories/backend_read_repository.dart';
import '../../design_system/components/app_paged_list.dart';
import '../../design_system/components/app_inputs.dart';
import '../../design_system/components/compact_segmented_control.dart';
import '../../design_system/tokens/app_spacing.dart';
import '../../design_system/theme/tagerly_theme.dart';
import '../../l10n/app_localizations.dart';
import '../shared/app_failure_localizer.dart';

enum OperationsPeriod { today, yesterday, week, month, custom }

@immutable
final class OperationsState {
  const OperationsState({
    this.filter,
    this.query = '',
    this.period = OperationsPeriod.month,
    this.fromBusinessDate,
    this.toBusinessDate,
    this.items = const [],
    this.nextCursor,
    this.hasMore = false,
    this.isLoading = true,
    this.isLoadingMore = false,
    this.error,
  });

  final String? filter;
  final String query;
  final OperationsPeriod period;
  final int? fromBusinessDate;
  final int? toBusinessDate;
  final List<DocumentHistoryEntry> items;
  final DocumentHistoryCursor? nextCursor;
  final bool hasMore;
  final bool isLoading;
  final bool isLoadingMore;
  final Object? error;

  OperationsState copyWith({
    String? filter,
    bool clearFilter = false,
    String? query,
    OperationsPeriod? period,
    int? fromBusinessDate,
    int? toBusinessDate,
    List<DocumentHistoryEntry>? items,
    DocumentHistoryCursor? nextCursor,
    bool clearCursor = false,
    bool? hasMore,
    bool? isLoading,
    bool? isLoadingMore,
    Object? error,
    bool clearError = false,
  }) {
    return OperationsState(
      filter: clearFilter ? null : (filter ?? this.filter),
      query: query ?? this.query,
      period: period ?? this.period,
      fromBusinessDate: fromBusinessDate ?? this.fromBusinessDate,
      toBusinessDate: toBusinessDate ?? this.toBusinessDate,
      items: items ?? this.items,
      nextCursor: clearCursor ? null : (nextCursor ?? this.nextCursor),
      hasMore: hasMore ?? this.hasMore,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

final operationsProvider =
    NotifierProvider<OperationsNotifier, OperationsState>(
      OperationsNotifier.new,
    );

class OperationsNotifier extends Notifier<OperationsState> {
  int _token = 0;

  @override
  OperationsState build() {
    Future.microtask(loadInitial);
    final range = _periodRange(OperationsPeriod.month);
    return OperationsState(
      fromBusinessDate: range.$1,
      toBusinessDate: range.$2,
    );
  }

  Future<void> setFilter(String? filter) async {
    state = filter == null
        ? state.copyWith(clearFilter: true, items: const [], clearCursor: true)
        : state.copyWith(filter: filter, items: const [], clearCursor: true);
    await loadInitial();
  }

  Future<void> setQuery(String query) async {
    state = state.copyWith(query: query, items: const [], clearCursor: true);
    await loadInitial();
  }

  Future<void> setPeriod(
    OperationsPeriod period, {
    int? fromBusinessDate,
    int? toBusinessDate,
  }) async {
    final range = _periodRange(period);
    state = state.copyWith(
      period: period,
      fromBusinessDate: fromBusinessDate ?? range.$1,
      toBusinessDate: toBusinessDate ?? range.$2,
      items: const [],
      clearCursor: true,
    );
    await loadInitial();
  }

  Future<void> loadInitial() async {
    final token = ++_token;
    state = state.copyWith(
      isLoading: true,
      clearError: true,
      clearCursor: true,
    );
    try {
      final session = await ref.read(licensedDatabaseSessionProvider.future);
      final page = await session.read(
        (db) => BackendReadRepository(db).fetchDocumentHistory(
          documentType: state.filter,
          query: state.query,
          fromBusinessDate: state.fromBusinessDate,
          toBusinessDateInclusive: state.toBusinessDate,
          limit: 20,
        ),
      );
      if (token != _token) {
        return;
      }
      state = state.copyWith(
        items: page.items,
        nextCursor: page.nextCursor,
        hasMore: page.hasMore,
        isLoading: false,
      );
    } catch (error) {
      if (token == _token) {
        state = state.copyWith(isLoading: false, error: error);
      }
    }
  }

  Future<void> loadMore() async {
    if (state.isLoadingMore || !state.hasMore || state.nextCursor == null) {
      return;
    }
    final token = _token;
    state = state.copyWith(isLoadingMore: true);
    try {
      final session = await ref.read(licensedDatabaseSessionProvider.future);
      final page = await session.read(
        (db) => BackendReadRepository(db).fetchDocumentHistory(
          documentType: state.filter,
          query: state.query,
          fromBusinessDate: state.fromBusinessDate,
          toBusinessDateInclusive: state.toBusinessDate,
          cursor: state.nextCursor,
          limit: 20,
        ),
      );
      if (token != _token) {
        return;
      }
      state = state.copyWith(
        items: [...state.items, ...page.items],
        nextCursor: page.nextCursor,
        hasMore: page.hasMore,
        isLoadingMore: false,
      );
    } catch (error) {
      if (token == _token) {
        state = state.copyWith(isLoadingMore: false, error: error);
      }
    }
  }
}

class OperationsScreen extends ConsumerWidget {
  const OperationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(operationsProvider);
    final notifier = ref.read(operationsProvider.notifier);
    final filters = <String?, String>{
      null: l10n.operationsAll,
      'sale': l10n.dashboardDocumentSale,
      'purchase': l10n.dashboardDocumentPurchase,
      'customer_collection': l10n.dashboardDocumentCollection,
      'supplier_payment': l10n.operationsSupplierPayment,
      'expense': l10n.dashboardDocumentExpense,
      'purchase_return': l10n.dashboardDocumentPurchaseReturn,
      'sale_return': l10n.dashboardDocumentSaleReturn,
    };
    return Column(
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(
            AppSpacing.narrowGutter,
            AppSpacing.s8,
            AppSpacing.narrowGutter,
            AppSpacing.s4,
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  l10n.operationsTitle,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              TextButton.icon(
                onPressed: () => context.push('/purchases/new'),
                icon: const Icon(Icons.add_shopping_cart_outlined),
                label: Text(l10n.quickActionNewPurchase),
              ),
              IconButton(
                tooltip: l10n.refreshAction,
                onPressed: notifier.loadInitial,
                icon: const Icon(Icons.refresh),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(
            AppSpacing.narrowGutter,
            0,
            AppSpacing.narrowGutter,
            AppSpacing.s4,
          ),
          child: AppSearchField(
            label: l10n.labelSearchInput,
            hint: l10n.operationsSearchHint,
            onChanged: notifier.setQuery,
          ),
        ),
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(
            AppSpacing.narrowGutter,
            0,
            AppSpacing.narrowGutter,
            AppSpacing.s4,
          ),
          child: Row(
            children: [
              Expanded(
                child: CompactSegmentedControl<OperationsPeriod>(
                  items: const [
                    OperationsPeriod.today,
                    OperationsPeriod.yesterday,
                    OperationsPeriod.week,
                    OperationsPeriod.month,
                  ],
                  selected: state.period == OperationsPeriod.custom
                      ? OperationsPeriod.month
                      : state.period,
                  label: (period) => _periodLabel(l10n, period),
                  onChanged: notifier.setPeriod,
                ),
              ),
              IconButton(
                tooltip: filters[state.filter]!,
                onPressed: () async {
                  final selected =
                      await showModalBottomSheet<_OperationFilterSelection>(
                        context: context,
                        showDragHandle: true,
                        builder: (_) => _OperationTypeFilterSheet(
                          filters: filters,
                          selected: state.filter,
                        ),
                      );
                  if (selected != null) {
                    await notifier.setFilter(selected.value);
                  }
                },
                icon: Badge(
                  isLabelVisible: state.filter != null,
                  smallSize: 8,
                  child: const Icon(Icons.tune_outlined),
                ),
              ),
              IconButton(
                tooltip: l10n.operationsCustomPeriod,
                onPressed: () async {
                  final picked = await showDateRangePicker(
                    context: context,
                    firstDate: DateTime(2020),
                    lastDate: DateTime.now(),
                    initialDateRange: _dateRangeFromState(state),
                  );
                  if (picked == null) return;
                  await notifier.setPeriod(
                    OperationsPeriod.custom,
                    fromBusinessDate: _dateValue(picked.start),
                    toBusinessDate: _dateValue(picked.end),
                  );
                },
                icon: const Icon(Icons.date_range_outlined),
              ),
            ],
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
            onRetry: notifier.loadInitial,
            emptyTitle: l10n.operationsEmptyTitle,
            emptyBody: l10n.operationsEmptyBody,
            padding: const EdgeInsetsDirectional.fromSTEB(
              AppSpacing.narrowGutter,
              AppSpacing.s4,
              AppSpacing.narrowGutter,
              AppSpacing.s16,
            ),
            itemBuilder: (context, entry, _) => _OperationRow(
              entry: entry,
              showDateHeader: _showDateHeader(state.items, entry),
              onTap: () {
                if (entry.documentType == 'purchase') {
                  context.push('/purchases/${entry.id}');
                  return;
                }
                showModalBottomSheet<void>(
                  context: context,
                  showDragHandle: true,
                  builder: (_) => Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(
                      AppSpacing.narrowGutter,
                      0,
                      AppSpacing.narrowGutter,
                      AppSpacing.s24,
                    ),
                    child: _OperationSummary(entry: entry),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

class _OperationTypeFilterSheet extends StatelessWidget {
  const _OperationTypeFilterSheet({
    required this.filters,
    required this.selected,
  });

  final Map<String?, String> filters;
  final String? selected;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(
          AppSpacing.narrowGutter,
          0,
          AppSpacing.narrowGutter,
          AppSpacing.s24,
        ),
        child: Wrap(
          spacing: AppSpacing.s8,
          runSpacing: AppSpacing.s8,
          children: [
            for (final entry in filters.entries)
              ChoiceChip(
                label: Text(entry.value),
                selected: selected == entry.key,
                onSelected: (_) =>
                    Navigator.of(context)
                        .pop(_OperationFilterSelection(entry.key)),
              ),
          ],
        ),
      ),
    );
  }
}

final class _OperationFilterSelection {
  const _OperationFilterSelection(this.value);

  final String? value;
}

DateTimeRange? _dateRangeFromState(OperationsState state) {
  final from = state.fromBusinessDate;
  final to = state.toBusinessDate;
  if (from == null || to == null) return null;
  final fromRaw = from.toString().padLeft(8, '0');
  final toRaw = to.toString().padLeft(8, '0');
  return DateTimeRange(
    start: DateTime(
      int.parse(fromRaw.substring(0, 4)),
      int.parse(fromRaw.substring(4, 6)),
      int.parse(fromRaw.substring(6, 8)),
    ),
    end: DateTime(
      int.parse(toRaw.substring(0, 4)),
      int.parse(toRaw.substring(4, 6)),
      int.parse(toRaw.substring(6, 8)),
    ),
  );
}

(int, int) _periodRange(OperationsPeriod period, [DateTime? now]) {
  final today = now ?? DateTime.now();
  final value = today.year * 10000 + today.month * 100 + today.day;
  switch (period) {
    case OperationsPeriod.today:
      return (value, value);
    case OperationsPeriod.yesterday:
      final date = today.subtract(const Duration(days: 1));
      final yesterday = date.year * 10000 + date.month * 100 + date.day;
      return (yesterday, yesterday);
    case OperationsPeriod.week:
      final start = today.subtract(Duration(days: today.weekday - 1));
      return (start.year * 10000 + start.month * 100 + start.day, value);
    case OperationsPeriod.month:
      return (today.year * 10000 + today.month * 100 + 1, value);
    case OperationsPeriod.custom:
      return (value, value);
  }
}

int _dateValue(DateTime value) =>
    value.year * 10000 + value.month * 100 + value.day;

String _periodLabel(AppLocalizations l10n, OperationsPeriod period) =>
    switch (period) {
      OperationsPeriod.today => l10n.operationsToday,
      OperationsPeriod.yesterday => l10n.operationsYesterday,
      OperationsPeriod.week => l10n.operationsWeek,
      OperationsPeriod.month => l10n.operationsMonth,
      OperationsPeriod.custom => l10n.operationsCustomPeriod,
    };

class _OperationRow extends StatelessWidget {
  const _OperationRow({
    required this.entry,
    required this.showDateHeader,
    required this.onTap,
  });

  final DocumentHistoryEntry entry;
  final bool showDateHeader;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final label = _label(l10n, entry.documentType);
    final color = _color(context, entry.documentType);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (showDateHeader)
          Padding(
            padding: const EdgeInsetsDirectional.only(
              start: AppSpacing.s4,
              bottom: AppSpacing.s4,
            ),
            child: Text(
              _date(entry.businessDate),
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        Material(
          color: Theme.of(context).colorScheme.surface,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: AppSpacing.s12,
                vertical: AppSpacing.s8,
              ),
              child: Row(
                children: [
                  Icon(_icon(entry.documentType), color: color),
                  const SizedBox(width: AppSpacing.s8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          label,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Text(
                          ArabicNumbers.bidiIsolate(entry.externalId),
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                      ],
                    ),
                  ),
                  Text(
                    ArabicNumbers.formatMoney(
                      Money(entry.totalMinor),
                      currencyLabel: l10n.currencyEgp,
                    ),
                    style: Theme.of(context).textTheme.titleMedium
                        ?.copyWith(color: color, fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

bool _showDateHeader(
  List<DocumentHistoryEntry> items,
  DocumentHistoryEntry entry,
) {
  final index = items.indexOf(entry);
  return index == 0 || items[index - 1].businessDate != entry.businessDate;
}

class _OperationSummary extends StatelessWidget {
  const _OperationSummary({required this.entry});

  final DocumentHistoryEntry entry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _label(l10n, entry.documentType),
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: AppSpacing.s8),
        Text(
          '${l10n.operationsReference}: ${ArabicNumbers.bidiIsolate(entry.externalId)}',
        ),
        Text('${l10n.operationsDate}: ${_date(entry.businessDate)}'),
        Text(
          '${l10n.operationsAmount}: ${ArabicNumbers.formatMoney(Money(entry.totalMinor), currencyLabel: l10n.currencyEgp)}',
        ),
      ],
    );
  }
}

String _label(AppLocalizations l10n, String type) => switch (type) {
  'sale' => l10n.dashboardDocumentSale,
  'purchase' => l10n.dashboardDocumentPurchase,
  'customer_collection' => l10n.dashboardDocumentCollection,
  'expense' => l10n.dashboardDocumentExpense,
  'purchase_return' => l10n.dashboardDocumentPurchaseReturn,
  'sale_return' => l10n.dashboardDocumentSaleReturn,
  'supplier_payment' => l10n.operationsSupplierPayment,
  _ => l10n.dashboardDocumentUnknown,
};

IconData _icon(String type) => switch (type) {
  'sale' => Icons.point_of_sale_outlined,
  'purchase' => Icons.add_shopping_cart_outlined,
  'customer_collection' => Icons.payments_outlined,
  'expense' => Icons.receipt_long_outlined,
  'purchase_return' || 'sale_return' => Icons.assignment_return_outlined,
  _ => Icons.swap_horiz_outlined,
};

Color _color(BuildContext context, String type) => switch (type) {
  'sale' => context.semanticColors.sales.accent,
  'purchase' => context.semanticColors.purchases.accent,
  'customer_collection' => context.semanticColors.collections.accent,
  'expense' => context.semanticColors.expenses.accent,
  'purchase_return' || 'sale_return' => context.semanticColors.returns.accent,
  _ => context.semanticColors.accounts.accent,
};

String _date(int yyyymmdd) {
  final raw = yyyymmdd.toString().padLeft(8, '0');
  return ArabicNumbers.bidiIsolate(
    '${raw.substring(0, 4)}-${raw.substring(4, 6)}-${raw.substring(6, 8)}',
  );
}
