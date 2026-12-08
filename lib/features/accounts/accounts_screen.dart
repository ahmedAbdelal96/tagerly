import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/bootstrap/app_providers.dart';
import '../../core/formatting/arabic_numbers.dart';
import '../../core/money/money.dart';
import '../../data/repositories/backend_read_contracts.dart';
import '../../data/repositories/backend_read_repository.dart';
import '../../data/repositories/sales_read_contracts.dart';
import '../../data/repositories/sales_read_repository.dart';
import '../../design_system/components/app_indicators.dart';
import '../../design_system/components/app_inputs.dart';
import '../../design_system/components/app_paged_list.dart';
import '../../design_system/components/compact_segmented_control.dart';
import '../../design_system/tokens/app_spacing.dart';
import '../../design_system/theme/tagerly_theme.dart';
import '../../l10n/app_localizations.dart';
import '../shared/app_failure_localizer.dart';

enum AccountsPartyKind { customer, supplier }

@immutable
final class AccountsListState {
  const AccountsListState({
    this.kind = AccountsPartyKind.customer,
    this.items = const [],
    this.query = '',
    this.balanceFilter,
    this.nextCursor,
    this.hasMore = false,
    this.isLoading = true,
    this.isLoadingMore = false,
    this.error,
  });

  final AccountsPartyKind kind;
  final List<PartySummary> items;
  final String query;
  final String? balanceFilter;
  final PartySearchCursor? nextCursor;
  final bool hasMore;
  final bool isLoading;
  final bool isLoadingMore;
  final Object? error;

  AccountsListState copyWith({
    AccountsPartyKind? kind,
    List<PartySummary>? items,
    String? query,
    String? balanceFilter,
    bool clearBalanceFilter = false,
    PartySearchCursor? nextCursor,
    bool clearCursor = false,
    bool? hasMore,
    bool? isLoading,
    bool? isLoadingMore,
    Object? error,
    bool clearError = false,
  }) {
    return AccountsListState(
      kind: kind ?? this.kind,
      items: items ?? this.items,
      query: query ?? this.query,
      balanceFilter: clearBalanceFilter
          ? null
          : (balanceFilter ?? this.balanceFilter),
      nextCursor: clearCursor ? null : (nextCursor ?? this.nextCursor),
      hasMore: hasMore ?? this.hasMore,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

final accountsListProvider =
    NotifierProvider<AccountsListNotifier, AccountsListState>(
      AccountsListNotifier.new,
    );

final partyBalanceProvider = FutureProvider.autoDispose
    .family<PartyBalanceSnapshot?, int>((ref, partyId) async {
      final session = await ref.watch(licensedDatabaseSessionProvider.future);
      return session.read(
        (db) => BackendReadRepository(db).fetchPartyBalance(partyId),
      );
    });

final partySummaryProvider = FutureProvider.autoDispose
    .family<PartySummary?, int>((ref, partyId) async {
      final session = await ref.watch(licensedDatabaseSessionProvider.future);
      return session.read(
        (db) => BackendReadRepository(db).fetchPartySummary(partyId),
      );
    });

final customerStatementProvider = FutureProvider.autoDispose
    .family<CustomerStatementPage, int>((ref, partyId) async {
      final session = await ref.watch(licensedDatabaseSessionProvider.future);
      return session.read(
        (db) =>
            SalesReadRepository(db)
                .fetchCustomerStatement(customerId: partyId, limit: 20),
      );
    });

final supplierHistoryProvider = FutureProvider.autoDispose
    .family<DocumentHistoryPage, int>((ref, partyId) async {
      final session = await ref.watch(licensedDatabaseSessionProvider.future);
      return session.read(
        (db) =>
            BackendReadRepository(db)
                .fetchDocumentHistory(partyId: partyId, limit: 20),
      );
    });

class AccountsListNotifier extends Notifier<AccountsListState> {
  int _requestToken = 0;

  @override
  AccountsListState build() {
    Future.microtask(loadInitial);
    return const AccountsListState();
  }

  Future<void> setKind(AccountsPartyKind kind) async {
    if (kind == state.kind) return;
    state = state.copyWith(kind: kind, items: const [], clearCursor: true);
    await loadInitial();
  }

  Future<void> setQuery(String query) async {
    final value = query.trim();
    if (value == state.query && !state.isLoading) return;
    state = state.copyWith(query: value);
    await loadInitial();
  }

  Future<void> setBalanceFilter(String? value) async {
    state = value == null
        ? state.copyWith(
            clearBalanceFilter: true,
            items: const [],
            clearCursor: true,
          )
        : state.copyWith(
            balanceFilter: value,
            items: const [],
            clearCursor: true,
          );
    await loadInitial();
  }

  Future<void> loadInitial() async {
    final token = ++_requestToken;
    state = state.copyWith(
      isLoading: true,
      clearError: true,
      clearCursor: true,
    );
    try {
      final session = await ref.read(licensedDatabaseSessionProvider.future);
      final page = await session.read(
        (db) => BackendReadRepository(db).searchPartiesPage(
          query: state.query,
          kind: state.kind == AccountsPartyKind.customer
              ? 'customer'
              : 'supplier',
          balanceFilter: state.balanceFilter,
          limit: 20,
        ),
      );
      if (token != _requestToken) return;
      state = state.copyWith(
        items: page.items.toList(growable: false),
        nextCursor: page.nextCursor,
        hasMore: page.hasMore,
        isLoading: false,
      );
    } catch (error) {
      if (token == _requestToken) {
        state = state.copyWith(isLoading: false, error: error);
      }
    }
  }

  Future<void> loadMore() async {
    if (state.isLoadingMore || !state.hasMore || state.nextCursor == null) {
      return;
    }
    final token = _requestToken;
    state = state.copyWith(isLoadingMore: true, clearError: true);
    try {
      final session = await ref.read(licensedDatabaseSessionProvider.future);
      final page = await session.read(
        (db) => BackendReadRepository(db).searchPartiesPage(
          query: state.query,
          cursor: state.nextCursor,
          kind: state.kind == AccountsPartyKind.customer
              ? 'customer'
              : 'supplier',
          balanceFilter: state.balanceFilter,
          limit: 20,
        ),
      );
      if (token != _requestToken) return;
      state = state.copyWith(
        items: [...state.items, ...page.items],
        nextCursor: page.nextCursor,
        hasMore: page.hasMore,
        isLoadingMore: false,
      );
    } catch (error) {
      if (token == _requestToken) {
        state = state.copyWith(isLoadingMore: false, error: error);
      }
    }
  }
}

class AccountsScreen extends ConsumerWidget {
  const AccountsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(accountsListProvider);
    final notifier = ref.read(accountsListProvider.notifier);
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
                  l10n.accountsTitle,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              TextButton.icon(
                onPressed: () => context.push('/collections/new'),
                icon: const Icon(Icons.payments_outlined),
                label: Text(l10n.quickActionCollect),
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
          child: CompactSegmentedControl<String?>(
            items: const <String?>[null, 'outstanding', 'zero'],
            selected: state.balanceFilter,
            label: (value) => switch (value) {
              'outstanding' => l10n.accountsBalanceOutstanding,
              'zero' => l10n.accountsBalanceZero,
              _ => l10n.accountsBalanceAll,
            },
            onChanged: notifier.setBalanceFilter,
          ),
        ),
        Padding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: AppSpacing.narrowGutter,
            vertical: AppSpacing.s4,
          ),
          child: SegmentedButton<AccountsPartyKind>(
            segments: [
              ButtonSegment(
                value: AccountsPartyKind.customer,
                label: Text(l10n.accountsCustomers),
                icon: const Icon(Icons.person_outline),
              ),
              ButtonSegment(
                value: AccountsPartyKind.supplier,
                label: Text(l10n.accountsSuppliers),
                icon: const Icon(Icons.factory_outlined),
              ),
            ],
            selected: {state.kind},
            onSelectionChanged: (value) => notifier.setKind(value.first),
          ),
        ),
        Padding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: AppSpacing.narrowGutter,
            vertical: AppSpacing.s4,
          ),
          child: AppSearchField(
            label: l10n.labelSearchInput,
            hint: l10n.accountsSearchHint,
            onChanged: notifier.setQuery,
          ),
        ),
        Expanded(
          child: PagedList<PartySummary>(
            items: state.items,
            itemKey: (party) => ValueKey(party.id),
            isLoadingInitial: state.isLoading,
            isLoadingMore: state.isLoadingMore,
            hasMore: state.hasMore,
            onLoadMore: notifier.loadMore,
            errorTitle: state.error == null ? null : l10n.errorBannerTitle,
            errorBody: state.error == null
                ? null
                : AppFailureLocalizer.message(l10n, state.error!),
            onRetry: notifier.loadInitial,
            emptyTitle: l10n.accountsEmptyTitle,
            emptyBody: l10n.accountsEmptyBody,
            itemBuilder: (context, party, _) => _AccountRow(
              party: party,
              kind: state.kind,
              onTap: () => context.push('/accounts/${party.id}'),
            ),
            padding: const EdgeInsetsDirectional.fromSTEB(
              AppSpacing.narrowGutter,
              AppSpacing.s4,
              AppSpacing.narrowGutter,
              AppSpacing.s16,
            ),
          ),
        ),
      ],
    );
  }
}

class _AccountRow extends ConsumerWidget {
  const _AccountRow({
    required this.party,
    required this.kind,
    required this.onTap,
  });

  final PartySummary party;
  final AccountsPartyKind kind;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final balance = ref.watch(partyBalanceProvider(party.id)).asData?.value;
    final amount = kind == AccountsPartyKind.customer
        ? balance?.receivableMinor ?? 0
        : balance?.payableMinor ?? 0;
    final accent = kind == AccountsPartyKind.customer
        ? context.semanticColors.collections
        : context.semanticColors.purchases;
    return Material(
      color: Theme.of(context).colorScheme.surface,
      borderRadius: BorderRadius.circular(AppSpacing.radiusMedium),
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
              CircleAvatar(
                radius: 20,
                backgroundColor: accent.container,
                foregroundColor: accent.onContainer,
                child: Icon(
                  kind == AccountsPartyKind.customer
                      ? Icons.person_outline
                      : Icons.factory_outlined,
                ),
              ),
              const SizedBox(width: AppSpacing.s8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      party.name,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Text(
                      ArabicNumbers.bidiIsolate(party.code),
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    ArabicNumbers.formatMoney(
                      Money(amount),
                      currencyLabel: l10n.currencyEgp,
                    ),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: accent.accent,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    amount == 0
                        ? l10n.accountsNoBalance
                        : (kind == AccountsPartyKind.customer
                              ? l10n.accountsCustomerBalance
                              : l10n.accountsSupplierBalance),
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                ],
              ),
              const Icon(Icons.chevron_left, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class AccountDetailScreen extends ConsumerWidget {
  const AccountDetailScreen({required this.partyId, super.key});

  final int partyId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final party = ref.watch(partySummaryProvider(partyId));
    return party.when(
      loading: () =>
          Scaffold(body: LoadingState(label: l10n.loadingStateLabel)),
      error: (error, _) => Scaffold(
        body: ErrorState(
          title: l10n.errorBannerTitle,
          body: AppFailureLocalizer.message(l10n, error),
          onRetry: () => ref.invalidate(partySummaryProvider(partyId)),
          retryLabel: l10n.retryAction,
        ),
      ),
      data: (value) {
        if (value == null) return Scaffold(body: Text(l10n.accountsEmptyTitle));
        final isCustomer = value.kind == 'customer';
        return Scaffold(
          appBar: AppBar(title: Text(value.name)),
          body: ListView(
            padding: const EdgeInsetsDirectional.all(AppSpacing.narrowGutter),
            children: [
              _AccountRow(
                party: value,
                kind: isCustomer
                    ? AccountsPartyKind.customer
                    : AccountsPartyKind.supplier,
                onTap: () {},
              ),
              const SizedBox(height: AppSpacing.s8),
              if (isCustomer)
                FilledButton.icon(
                  onPressed: () => context.push('/collections/new'),
                  icon: const Icon(Icons.payments_outlined),
                  label: Text(l10n.quickActionCollect),
                ),
              if (!isCustomer)
                FilledButton.icon(
                  onPressed: () => context.push('/supplier-payments/new'),
                  icon: const Icon(Icons.account_balance_outlined),
                  label: Text(l10n.quickActionPaySupplier),
                ),
              const SizedBox(height: AppSpacing.s12),
              Text(
                l10n.accountsHistoryTitle,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: AppSpacing.s4),
              if (isCustomer)
                _CustomerStatement(partyId: partyId)
              else
                _SupplierHistory(partyId: partyId),
            ],
          ),
        );
      },
    );
  }
}

class _CustomerStatement extends ConsumerWidget {
  const _CustomerStatement({required this.partyId});

  final int partyId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return ref
        .watch(customerStatementProvider(partyId))
        .when(
          loading: () => LoadingState(label: l10n.loadingStateLabel),
          error: (error, _) => Text(AppFailureLocalizer.message(l10n, error)),
          data: (page) => page.items.isEmpty
              ? Text(l10n.accountsHistoryHint)
              : Column(
                  children: [
                    for (final item in page.items)
                      _StatementRow(
                        label: item.kind,
                        date: item.businessDate,
                        amount: item.amount,
                      ),
                  ],
                ),
        );
  }
}

class _SupplierHistory extends ConsumerWidget {
  const _SupplierHistory({required this.partyId});

  final int partyId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return ref
        .watch(supplierHistoryProvider(partyId))
        .when(
          loading: () => LoadingState(label: l10n.loadingStateLabel),
          error: (error, _) => Text(AppFailureLocalizer.message(l10n, error)),
          data: (page) => page.items.isEmpty
              ? Text(l10n.accountsHistoryHint)
              : Column(
                  children: [
                    for (final item in page.items)
                      _StatementRow(
                        label: item.documentType,
                        date: item.businessDate,
                        amount: Money(item.totalMinor),
                      ),
                  ],
                ),
        );
  }
}

class _StatementRow extends StatelessWidget {
  const _StatementRow({
    required this.label,
    required this.date,
    required this.amount,
  });

  final String label;
  final int date;
  final Money amount;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(vertical: AppSpacing.s8),
      child: Row(
        children: [
          Expanded(child: Text(label)),
          Text(ArabicNumbers.bidiIsolate(date.toString())),
          const SizedBox(width: AppSpacing.s8),
          Text(
            ArabicNumbers.formatMoney(amount, currencyLabel: l10n.currencyEgp),
          ),
        ],
      ),
    );
  }
}
