import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/bootstrap/app_providers.dart';
import '../../core/formatting/arabic_numbers.dart';
import '../../core/money/money.dart';
import '../../data/repositories/backend_read_contracts.dart';
import '../../data/repositories/backend_read_repository.dart';
import '../../design_system/components/app_paged_list.dart';
import '../../design_system/tokens/app_spacing.dart';
import '../../design_system/theme/tagerly_theme.dart';
import '../../l10n/app_localizations.dart';
import '../shared/app_failure_localizer.dart';

@immutable
final class OperationsState {
  const OperationsState({
    this.filter,
    this.items = const [],
    this.nextCursor,
    this.hasMore = false,
    this.isLoading = true,
    this.isLoadingMore = false,
    this.error,
  });

  final String? filter;
  final List<DocumentHistoryEntry> items;
  final DocumentHistoryCursor? nextCursor;
  final bool hasMore;
  final bool isLoading;
  final bool isLoadingMore;
  final Object? error;

  OperationsState copyWith({
    String? filter,
    bool clearFilter = false,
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
    return const OperationsState();
  }

  Future<void> setFilter(String? filter) async {
    state = filter == null
        ? state.copyWith(clearFilter: true, items: const [], clearCursor: true)
        : state.copyWith(filter: filter, items: const [], clearCursor: true);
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
        (db) =>
            BackendReadRepository(db)
                .fetchDocumentHistory(documentType: state.filter, limit: 20),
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
        SizedBox(
          height: 52,
          child: ListView.separated(
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: AppSpacing.narrowGutter,
            ),
            scrollDirection: Axis.horizontal,
            itemCount: filters.length,
            separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.s4),
            itemBuilder: (context, index) {
              final entry = filters.entries.elementAt(index);
              return ChoiceChip(
                label: Text(entry.value),
                selected: state.filter == entry.key,
                onSelected: (_) => notifier.setFilter(entry.key),
              );
            },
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

class _OperationRow extends StatelessWidget {
  const _OperationRow({required this.entry, required this.onTap});

  final DocumentHistoryEntry entry;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final label = _label(l10n, entry.documentType);
    final color = _color(context, entry.documentType);
    return Material(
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
                    Text(label, style: Theme.of(context).textTheme.titleMedium),
                    Text(
                      '${ArabicNumbers.bidiIsolate(entry.externalId)} • ${_date(entry.businessDate)}',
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
    );
  }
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
