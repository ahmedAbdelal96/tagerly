import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/bootstrap/app_providers.dart';
import '../../core/formatting/arabic_numbers.dart';
import '../../core/money/money.dart';
import '../../data/repositories/backend_read_repository.dart';
import '../../data/repositories/reconciliation_contracts.dart';
import '../../data/repositories/reconciliation_posting_repository.dart';
import '../../data/repositories/reconciliation_read_contracts.dart';
import '../../data/repositories/reconciliation_read_repository.dart';
import '../../design_system/components/app_indicators.dart';
import '../../design_system/components/app_inputs.dart';
import '../../design_system/components/app_buttons.dart';
import '../../design_system/tokens/app_spacing.dart';
import '../../l10n/app_localizations.dart';
import '../shared/app_failure_localizer.dart';

final reconciliationLocationProvider = FutureProvider.autoDispose((ref) async {
  final session = await ref.watch(licensedDatabaseSessionProvider.future);
  return session.read(
    (db) => BackendReadRepository(db).fetchDefaultStockLocation(),
  );
});

final reconciliationProductsProvider = FutureProvider.autoDispose
    .family<ReconciliationProductPage, int>((ref, locationId) async {
      final session = await ref.watch(licensedDatabaseSessionProvider.future);
      return session.read(
        (db) =>
            ReconciliationReadRepository(db)
                .fetchPositiveStockProducts(locationId: locationId, limit: 100),
      );
    });

final reconciliationCashProvider = FutureProvider.autoDispose((ref) async {
  final session = await ref.watch(licensedDatabaseSessionProvider.future);
  return session.read(
    (db) => ReconciliationReadRepository(db).fetchCashExpected(),
  );
});

class ReconciliationScreen extends ConsumerStatefulWidget {
  const ReconciliationScreen({super.key});

  @override
  ConsumerState<ReconciliationScreen> createState() =>
      _ReconciliationScreenState();
}

class _ReconciliationScreenState extends ConsumerState<ReconciliationScreen> {
  final Map<int, Quantity?> _actuals = {};
  final List<ReconciliationProductOption> _addedProducts = [];
  Money? _actualCash;
  StockReconciliationResult? _stockResult;
  CashReconciliationResult? _cashResult;
  bool _stockPending = false;
  bool _cashPending = false;
  Object? _error;
  static int _sequence = 0;

  Future<void> _addCatalogProduct(int locationId) async {
    final selected = await showModalBottomSheet<ReconciliationProductOption>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _ReconciliationProductPicker(locationId: locationId),
    );
    if (selected == null || !mounted) return;
    setState(() {
      if (!_addedProducts.any((item) => item.productId == selected.productId)) {
        _addedProducts.add(selected);
      }
    });
  }

  int _today() {
    final now = DateTime.now();
    return now.year * 10000 + now.month * 100 + now.day;
  }

  Future<void> _saveStock(
    int locationId,
    List<ReconciliationProductOption> products,
  ) async {
    if (_stockPending || products.isEmpty) return;
    setState(() {
      _stockPending = true;
      _error = null;
    });
    final now = DateTime.now();
    try {
      final session = await ref.read(licensedDatabaseSessionProvider.future);
      final result = await session.write(
        (db) => ReconciliationPostingRepository(db).saveStockReconciliation(
          StockReconciliationCommand(
            operationId:
                'stock-count-${now.microsecondsSinceEpoch}-${++_sequence}',
            locationId: locationId,
            lines: [
              for (final product in products)
                StockReconciliationLineInput(
                  productId: product.productId,
                  actualQuantity: _actuals[product.productId],
                ),
            ],
            businessDate: _today(),
            effectiveAtEpoch: now.millisecondsSinceEpoch,
            postedAtEpoch: now.millisecondsSinceEpoch,
          ),
        ),
        operationCode: 'stock.reconciliation.save',
      );
      if (!mounted) return;
      setState(() => _stockResult = result);
      AppFeedback.show(
        context,
        AppLocalizations.of(context)
            .reconciliationSaved('${result.documentId}'),
      );
    } catch (error) {
      if (mounted) setState(() => _error = error);
    } finally {
      if (mounted) setState(() => _stockPending = false);
    }
  }

  Future<void> _confirmStock() async {
    final result = _stockResult;
    if (result == null || !result.canConfirm || _stockPending) return;
    setState(() => _stockPending = true);
    final now = DateTime.now();
    try {
      final session = await ref.read(licensedDatabaseSessionProvider.future);
      final confirmed = await session.write(
        (db) => ReconciliationPostingRepository(db).confirmStockReconciliation(
          StockReconciliationConfirmation(
            operationId:
                'stock-confirm-${now.microsecondsSinceEpoch}-${++_sequence}',
            documentId: result.documentId,
            postedAtEpoch: now.millisecondsSinceEpoch,
          ),
        ),
        operationCode: 'stock.reconciliation.confirm',
      );
      if (!mounted) return;
      setState(() => _stockResult = confirmed);
      AppFeedback.show(
        context,
        AppLocalizations.of(context).reconciliationConfirmed,
      );
    } catch (error) {
      if (mounted) setState(() => _error = error);
    } finally {
      if (mounted) setState(() => _stockPending = false);
    }
  }

  Future<void> _saveCash() async {
    final actual = _actualCash;
    if (_cashPending || actual == null) return;
    setState(() {
      _cashPending = true;
      _error = null;
    });
    final now = DateTime.now();
    try {
      final session = await ref.read(licensedDatabaseSessionProvider.future);
      final result = await session.write(
        (db) => ReconciliationPostingRepository(db).saveCashReconciliation(
          CashReconciliationCommand(
            operationId:
                'cash-count-${now.microsecondsSinceEpoch}-${++_sequence}',
            cashboxCode: 'main',
            actualBalance: actual,
            businessDate: _today(),
            effectiveAtEpoch: now.millisecondsSinceEpoch,
            postedAtEpoch: now.millisecondsSinceEpoch,
          ),
        ),
        operationCode: 'cash.reconciliation.save',
      );
      if (!mounted) return;
      setState(() => _cashResult = result);
      AppFeedback.show(
        context,
        AppLocalizations.of(context)
            .reconciliationSaved('${result.documentId}'),
      );
    } catch (error) {
      if (mounted) setState(() => _error = error);
    } finally {
      if (mounted) setState(() => _cashPending = false);
    }
  }

  Future<void> _confirmCash() async {
    final result = _cashResult;
    if (result == null || !result.canConfirm || _cashPending) return;
    setState(() => _cashPending = true);
    final now = DateTime.now();
    try {
      final session = await ref.read(licensedDatabaseSessionProvider.future);
      final confirmed = await session.write(
        (db) => ReconciliationPostingRepository(db).confirmCashReconciliation(
          CashReconciliationConfirmation(
            operationId:
                'cash-confirm-${now.microsecondsSinceEpoch}-${++_sequence}',
            documentId: result.documentId,
            postedAtEpoch: now.millisecondsSinceEpoch,
          ),
        ),
        operationCode: 'cash.reconciliation.confirm',
      );
      if (!mounted) return;
      setState(() => _cashResult = confirmed);
      AppFeedback.show(
        context,
        AppLocalizations.of(context).reconciliationConfirmed,
      );
    } catch (error) {
      if (mounted) setState(() => _error = error);
    } finally {
      if (mounted) setState(() => _cashPending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final location = ref.watch(reconciliationLocationProvider);
    final cash = ref.watch(reconciliationCashProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.reconciliationTitle)),
      body: location.when(
        loading: () => LoadingState(label: l10n.loadingStateLabel),
        error: (error, _) => ErrorState(
          title: l10n.errorBannerTitle,
          body: AppFailureLocalizer.message(l10n, error),
          retryLabel: l10n.retryAction,
          onRetry: () => ref.invalidate(reconciliationLocationProvider),
        ),
        data: (location) {
          if (location == null) {
            return Center(child: Text(l10n.errorLocationUnavailable));
          }
          final products = ref.watch(
            reconciliationProductsProvider(location.id),
          );
          return ListView(
            padding: const EdgeInsetsDirectional.fromSTEB(
              AppSpacing.narrowGutter,
              AppSpacing.s8,
              AppSpacing.narrowGutter,
              AppSpacing.s24,
            ),
            children: [
              if (_error != null) ...[
                ErrorBanner(
                  title: l10n.errorBannerTitle,
                  body: AppFailureLocalizer.message(l10n, _error!),
                ),
                const SizedBox(height: AppSpacing.s8),
              ],
              _sectionTitle(
                context,
                l10n.reconciliationStockTitle,
                l10n.reconciliationStockHint,
              ),
              products.when(
                loading: () => LoadingState(label: l10n.loadingStateLabel),
                error: (error, _) => ErrorBanner(
                  title: l10n.errorBannerTitle,
                  body: AppFailureLocalizer.message(l10n, error),
                ),
                data: (page) {
                  final items = [
                    ...page.items,
                    for (final product in _addedProducts)
                      if (!page.items.any(
                        (item) => item.productId == product.productId,
                      ))
                        product,
                  ];
                  if (items.isEmpty) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsetsDirectional.symmetric(
                            vertical: AppSpacing.s8,
                          ),
                          child: Text(l10n.reconciliationNoStock),
                        ),
                        TextButton.icon(
                          onPressed: () => _addCatalogProduct(location.id),
                          icon: const Icon(Icons.playlist_add),
                          label: Text(l10n.reconciliationAddCatalogItem),
                        ),
                      ],
                    );
                  }
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (final product in items)
                        _StockCountRow(
                          product: product,
                          value: _actuals[product.productId],
                          onChanged: (value) => setState(
                            () => _actuals[product.productId] = value,
                          ),
                        ),
                      TextButton.icon(
                        onPressed: () => _addCatalogProduct(location.id),
                        icon: const Icon(Icons.playlist_add),
                        label: Text(l10n.reconciliationAddCatalogItem),
                      ),
                      PrimaryButton(
                        label: l10n.reconciliationSaveStock,
                        pendingLabel: l10n.actionPrimaryPending,
                        isPending: _stockPending,
                        onPressed: () => _saveStock(location.id, items),
                        icon: Icons.inventory_2_outlined,
                      ),
                      if (_stockResult != null &&
                          _stockResult!.status == 'review') ...[
                        const SizedBox(height: AppSpacing.s4),
                        Text(
                          _stockResult!.canConfirm
                              ? l10n.reconciliationReadyToConfirm
                              : l10n.reconciliationReviewHint,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        TextButton.icon(
                          onPressed: _stockResult!.canConfirm
                              ? _confirmStock
                              : null,
                          icon: const Icon(Icons.verified_outlined),
                          label: Text(l10n.reconciliationConfirm),
                        ),
                      ],
                    ],
                  );
                },
              ),
              const Divider(height: AppSpacing.s32),
              _sectionTitle(
                context,
                l10n.reconciliationCashTitle,
                l10n.reconciliationReviewHint,
              ),
              cash.when(
                loading: () => LoadingState(label: l10n.loadingStateLabel),
                error: (error, _) => ErrorBanner(
                  title: l10n.errorBannerTitle,
                  body: AppFailureLocalizer.message(l10n, error),
                ),
                data: (expected) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${l10n.reconciliationExpectedCash}: ${_money(context, expected.expectedBalance)}',
                    ),
                    const SizedBox(height: AppSpacing.s8),
                    MoneyInput(
                      label: l10n.reconciliationActualCash,
                      compact: true,
                      enabled: !_cashPending,
                      onChanged: (value) => setState(() => _actualCash = value),
                    ),
                    const SizedBox(height: AppSpacing.s8),
                    PrimaryButton(
                      label: l10n.reconciliationSaveCash,
                      pendingLabel: l10n.actionPrimaryPending,
                      isPending: _cashPending,
                      onPressed: _actualCash == null ? null : _saveCash,
                      icon: Icons.payments_outlined,
                    ),
                    if (_cashResult != null &&
                        _cashResult!.status == 'review') ...[
                      const SizedBox(height: AppSpacing.s4),
                      Text(
                        _cashResult!.canConfirm
                            ? l10n.reconciliationReadyToConfirm
                            : l10n.reconciliationReviewHint,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      TextButton.icon(
                        onPressed: _cashResult!.canConfirm
                            ? _confirmCash
                            : null,
                        icon: const Icon(Icons.verified_outlined),
                        label: Text(l10n.reconciliationConfirm),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _sectionTitle(BuildContext context, String title, String hint) =>
      Padding(
        padding: const EdgeInsetsDirectional.only(bottom: AppSpacing.s8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            Text(hint, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      );
}

class _ReconciliationProductPicker extends ConsumerStatefulWidget {
  const _ReconciliationProductPicker({required this.locationId});

  final int locationId;

  @override
  ConsumerState<_ReconciliationProductPicker> createState() =>
      _ReconciliationProductPickerState();
}

class _ReconciliationProductPickerState
    extends ConsumerState<_ReconciliationProductPicker> {
  Future<ReconciliationProductPage>? _future;

  void _search(String value) {
    final query = value.trim();
    setState(() {
      _future = query.isEmpty ? null : _load(query);
    });
  }

  Future<ReconciliationProductPage> _load(String query) async {
    final session = await ref.read(licensedDatabaseSessionProvider.future);
    return session.read(
      (db) => ReconciliationReadRepository(
        db,
      ).searchProductsForInlineAdd(locationId: widget.locationId, query: query),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpacing.narrowGutter,
        AppSpacing.s8,
        AppSpacing.narrowGutter,
        AppSpacing.s24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppSearchField(
            label: l10n.reconciliationCatalogSearch,
            onChanged: _search,
          ),
          const SizedBox(height: AppSpacing.s8),
          if (_future == null)
            Text(l10n.reconciliationCatalogSearchHint)
          else
            FutureBuilder<ReconciliationProductPage>(
              future: _future,
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  if (snapshot.hasError) {
                    return ErrorBanner(
                      title: l10n.errorBannerTitle,
                      body: AppFailureLocalizer.message(l10n, snapshot.error!),
                    );
                  }
                  return const Padding(
                    padding: EdgeInsets.all(AppSpacing.s16),
                    child: CircularProgressIndicator(),
                  );
                }
                final items = snapshot.data!.items;
                if (items.isEmpty) return Text(l10n.reconciliationCatalogEmpty);
                return SizedBox(
                  height: 300,
                  child: ListView.builder(
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final item = items[index];
                      return ListTile(
                        title: Text(item.name),
                        subtitle: Text(item.code),
                        trailing: Text(
                          ArabicNumbers.formatQuantity(item.expectedQuantity),
                        ),
                        onTap: () => Navigator.of(context).pop(item),
                      );
                    },
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}

class _StockCountRow extends StatelessWidget {
  const _StockCountRow({
    required this.product,
    required this.value,
    required this.onChanged,
  });

  final ReconciliationProductOption product;
  final Quantity? value;
  final ValueChanged<Quantity?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(vertical: AppSpacing.s4),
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
                  '${product.code} • ${ArabicNumbers.formatQuantity(product.expectedQuantity)} ${product.unitCode}',
                  style: Theme.of(context).textTheme.labelSmall,
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.s8),
          SizedBox(
            width: 104,
            child: QuantityInput(
              label: product.unitCode,
              initialValue: value,
              compact: true,
              showSteppers: false,
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }
}

String _money(BuildContext context, Money value) => ArabicNumbers.formatMoney(
  value,
  currencyLabel: AppLocalizations.of(context).currencyEgp,
);
