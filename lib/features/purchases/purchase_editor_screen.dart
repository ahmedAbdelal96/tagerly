import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/bootstrap/app_providers.dart';
import '../../core/formatting/arabic_numbers.dart';
import '../../core/money/money.dart';
import '../../data/repositories/backend_read_contracts.dart';
import '../../data/repositories/backend_read_repository.dart';
import '../../design_system/components/app_indicators.dart';
import '../../design_system/components/app_inputs.dart';
import '../../design_system/components/discount_editor.dart';
import '../../design_system/components/invoice_line_layout.dart';
import '../../design_system/components/payment_mode_control.dart';
import '../../design_system/components/picker_sheet.dart';
import '../../design_system/components/sticky_save_summary.dart';
import '../../design_system/layouts/app_shell_scaffold.dart';
import '../../design_system/tokens/app_spacing.dart';
import '../../design_system/theme/tagerly_theme.dart';
import '../../l10n/app_localizations.dart';
import '../products/product_form_sheet.dart';
import '../shared/app_failure_localizer.dart';
import 'cash_funding_sheet.dart';
import 'purchase_editor_controller.dart';
import 'supplier_picker_sheet.dart';

/// Connected multi-line purchase editor backed by [PurchasePostingRepository].
class PurchaseEditorScreen extends ConsumerStatefulWidget {
  const PurchaseEditorScreen({super.key});

  @override
  ConsumerState<PurchaseEditorScreen> createState() =>
      _PurchaseEditorScreenState();
}

class _PurchaseEditorScreenState extends ConsumerState<PurchaseEditorScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ScaffoldMessenger.maybeOf(context)?.hideCurrentSnackBar();
      }
    });
  }

  Future<void> _pickProduct(BuildContext context, WidgetRef ref) async {
    final selected = await showModalBottomSheet<ProductPriceSnapshot>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => const _PurchaseProductPickerSheet(),
    );
    if (selected != null) {
      ref.read(purchaseEditorProvider.notifier).addProductLine(selected);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final state = ref.watch(purchaseEditorProvider);
    final controller = ref.read(purchaseEditorProvider.notifier);

    return EditorScaffold(
      title: l10n.purchaseTitle,
      body: ListView(
        padding: const EdgeInsetsDirectional.fromSTEB(
          AppSpacing.narrowGutter,
          AppSpacing.s8,
          AppSpacing.narrowGutter,
          AppSpacing.s20,
        ),
        children: [
          if (state.insufficientCash) ...[
            ErrorBanner(
              title: l10n.purchaseInsufficientCashTitle,
              body: l10n.purchaseInsufficientCashBody,
              retryLabel: l10n.dashboardAddCashFunding,
              onRetry: () async {
                final funded = await showCashFundingSheet(context, ref);
                if (funded && context.mounted) {
                  ScaffoldMessenger.maybeOf(context)?.hideCurrentSnackBar();
                  // Allow immediate retry with same operationId/draft.
                }
              },
            ),
            const SizedBox(height: AppSpacing.s12),
          ] else if (state.submitError != null) ...[
            ErrorBanner(
              title: l10n.errorBannerTitle,
              body: AppFailureLocalizer.message(l10n, state.submitError!),
            ),
            const SizedBox(height: AppSpacing.s12),
          ],

          // Supplier selection card. The posting contract intentionally has
          // no supplier-reference field, so this card only presents facts
          // that are actually persisted by the purchase command.
          Card(
            child: Padding(
              padding: const EdgeInsetsDirectional.all(AppSpacing.s8),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(
                        AppSpacing.radiusSmall,
                      ),
                    ),
                    child: Icon(
                      Icons.factory_outlined,
                      color: theme.colorScheme.onPrimaryContainer,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.s8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          state.supplier?.name ?? l10n.purchaseSelectSupplier,
                          style: theme.textTheme.titleMedium,
                        ),
                        if (state.supplierBalance != null)
                          Text(
                            '${l10n.purchaseSupplierBalanceLabel}: ${ArabicNumbers.formatMoney(Money(state.supplierBalance!.payableMinor), currencyLabel: l10n.currencyEgp)}',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: theme.colorScheme.tertiary,
                            ),
                          ),
                        if (state.supplier?.phone != null)
                          Text(
                            ArabicNumbers.bidiIsolate(state.supplier!.phone!),
                            style: theme.textTheme.labelSmall,
                          ),
                      ],
                    ),
                  ),
                  TextButton(
                    key: const ValueKey('purchase-supplier-selector'),
                    onPressed: state.isSubmitting
                        ? null
                        : () async {
                            final supplier = await showSupplierPickerSheet(
                              context,
                              ref,
                            );
                            if (supplier != null) {
                              await controller.selectSupplier(supplier);
                            }
                          },
                    child: Text(
                      state.supplier == null
                          ? l10n.purchaseSelectSupplier
                          : l10n.purchaseChangeSupplier,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: AppSpacing.s8),

          TextField(
            key: const ValueKey('purchase-product-search'),
            readOnly: true,
            onTap: state.isSubmitting ? null : () => _pickProduct(context, ref),
            decoration: InputDecoration(
              hintText: l10n.productsSearchHint,
              prefixIcon: const Icon(Icons.search),
            ),
          ),

          const SizedBox(height: AppSpacing.s8),

          // Lines list
          if (state.lines.isEmpty)
            EmptyState(
              key: const ValueKey('purchase-empty-add-line'),
              icon: Icons.add_shopping_cart_outlined,
              title: l10n.purchaseLinesEmpty,
              body: l10n.purchaseAddLine,
              actionLabel: l10n.purchaseAddLine,
              onAction: state.isSubmitting
                  ? null
                  : () => _pickProduct(context, ref),
            )
          else
            DecoratedBox(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                border: Border.all(
                  color: Theme.of(context).colorScheme.outlineVariant,
                ),
                borderRadius: BorderRadius.circular(AppSpacing.radiusMedium),
              ),
              child: Column(
                children: [
                  const _PurchaseLineHeadings(),
                  for (var index = 0; index < state.lines.length; index++) ...[
                    _PurchaseLineCard(
                      key: ValueKey(state.lines[index].sourceLineId),
                      line: state.lines[index],
                      enabled: !state.isSubmitting,
                      onUpdate: (qty, bonus, price) => controller.updateLine(
                        state.lines[index].sourceLineId,
                        quantity: qty,
                        bonusQuantity: bonus,
                        unitPrice: price,
                      ),
                      onRemove: () => controller.removeLine(
                        state.lines[index].sourceLineId,
                      ),
                    ),
                    if (index < state.lines.length - 1)
                      const Divider(height: 1),
                  ],
                ],
              ),
            ),

          const SizedBox(height: AppSpacing.s12),

          Card(
            child: ExpansionTile(
              initiallyExpanded:
                  state.discountMode != DiscountMode.none ||
                  state.paymentMode == PaymentMode.partial,
              title: Text(l10n.purchaseDiscountSection),
              subtitle: Text(
                '${_purchaseDiscountSummary(l10n, state)} • ${_paymentSummary(l10n, state.paymentMode)}',
              ),
              children: [
                DiscountEditor(
                  mode: state.discountMode,
                  fixedAmount: state.fixedDiscount,
                  percentBasisPoints: state.percentBasisPoints,
                  enabled: !state.isSubmitting,
                  onModeChanged: controller.setDiscountMode,
                  onFixedChanged: controller.setFixedDiscount,
                  onPercentChanged: controller.setPercentDiscount,
                  embedded: true,
                ),
                PaymentModeControl(
                  selected: state.paymentMode,
                  enabled: !state.isSubmitting,
                  onChanged: controller.setPaymentMode,
                  embedded: true,
                ),
                if (state.paymentMode == PaymentMode.partial)
                  Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(
                      AppSpacing.s12,
                      0,
                      AppSpacing.s12,
                      AppSpacing.s12,
                    ),
                    child: MoneyInput(
                      label: l10n.purchasePaidAmountLabel,
                      initialValue: state.partialPaidAmount,
                      enabled: !state.isSubmitting,
                      onChanged: controller.setPartialPaidAmount,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.s8),
        ],
      ),
      bottomBar: StickySaveSummary(
        netTotal: state.displayNet,
        paidAmount: state.effectivePaid,
        remainingAmount: state.displayRemaining,
        saveLabel: l10n.purchaseSaveAction,
        pendingLabel: l10n.actionPrimaryPending,
        isPending: state.isSubmitting,
        onSave: state.isSubmitting
            ? null
            : () async {
                final result = await controller.submit();
                if (result != null && context.mounted) {
                  AppFeedback.show(
                    context,
                    l10n.purchaseSavedSuccess('${result.documentId}'),
                  );
                  context.pushReplacement('/purchases/${result.documentId}');
                }
              },
      ),
    );
  }
}

class _PurchaseLineCard extends StatefulWidget {
  const _PurchaseLineCard({
    super.key,
    required this.line,
    required this.enabled,
    required this.onUpdate,
    required this.onRemove,
  });

  final PurchaseDraftLine line;
  final bool enabled;
  final void Function(Quantity? qty, Quantity? bonus, Money? price) onUpdate;
  final VoidCallback onRemove;

  @override
  State<_PurchaseLineCard> createState() => _PurchaseLineCardState();
}

class _PurchaseLineCardState extends State<_PurchaseLineCard> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final line = widget.line;

    final metadata = line.product.purchasePriceMinor == null
        ? '${ArabicNumbers.bidiIsolate(line.product.code)} • ${line.unitCode} • ${l10n.productNoPriceYet}'
        : '${ArabicNumbers.bidiIsolate(line.product.code)} • ${line.unitCode} • ${l10n.productLatestPricePrefix} ${ArabicNumbers.formatMoney(Money(line.product.purchasePriceMinor!), currencyLabel: l10n.currencyEgp)}';
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(horizontal: AppSpacing.s8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: AppSpacing.minTouchTarget,
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        line.product.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleMedium,
                      ),
                      Text(
                        metadata,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.labelSmall,
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: l10n.purchaseRemoveLineTooltip,
                  onPressed: widget.enabled ? widget.onRemove : null,
                  icon: Icon(
                    Icons.delete_outline,
                    color: theme.colorScheme.error,
                  ),
                ),
              ],
            ),
          ),
          InvoiceLineColumnRow(
            cells: [
              QuantityInput(
                label: l10n.labelQuantityInput,
                showLabel: false,
                initialValue: line.quantity,
                enabled: widget.enabled,
                showSteppers: false,
                compact: true,
                onChanged: (q) =>
                    widget.onUpdate(q ?? Quantity.zero, null, null),
              ),
              QuantityInput(
                label: l10n.purchaseBonusInputLabel,
                showLabel: false,
                initialValue: line.bonusQuantity.isZero
                    ? null
                    : line.bonusQuantity,
                enabled: widget.enabled,
                showSteppers: false,
                compact: true,
                fillColor: context.semanticColors.collections.container,
                onChanged: (b) =>
                    widget.onUpdate(null, b ?? Quantity.zero, null),
              ),
              MoneyInput(
                label: l10n.purchaseUnitPriceLabel,
                showLabel: false,
                initialValue: line.unitPrice,
                currencyLabel: '',
                enabled: widget.enabled,
                compact: true,
                onChanged: (p) => widget.onUpdate(null, null, p ?? Money.zero),
              ),
              _InvoiceLineAmount(
                value: line.displayGross,
                currency: l10n.currencyEgp,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PurchaseLineHeadings extends StatelessWidget {
  const _PurchaseLineHeadings();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final style = Theme.of(context).textTheme.labelSmall;
    return InvoiceLineColumnRow(
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpacing.s8,
        AppSpacing.s8,
        AppSpacing.s8,
        AppSpacing.s4,
      ),
      cells: [
        Text(l10n.labelQuantityInput, style: style),
        Text(l10n.purchaseBonusLabel, style: style),
        Text(l10n.purchaseUnitPriceLabel, style: style),
        Text(l10n.purchaseLineTotalLabel, style: style),
      ],
    );
  }
}

class _InvoiceLineAmount extends StatelessWidget {
  const _InvoiceLineAmount({required this.value, required this.currency});

  final Money value;
  final String currency;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppSpacing.minTouchTarget,
      child: Center(
        child: Text(
          ArabicNumbers.formatMoney(value, currencyLabel: currency),
          textAlign: TextAlign.center,
          maxLines: 2,
          softWrap: true,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class _PurchaseProductPickerSheet extends ConsumerStatefulWidget {
  const _PurchaseProductPickerSheet();

  @override
  ConsumerState<_PurchaseProductPickerSheet> createState() =>
      _PurchaseProductPickerSheetState();
}

class _PurchaseProductPickerSheetState
    extends ConsumerState<_PurchaseProductPickerSheet> {
  List<ProductPriceSnapshot> _items = const [];
  ProductSearchCursor? _cursor;
  bool _hasMore = false;
  bool _isLoading = true;
  bool _isLoadingMore = false;
  Object? _error;
  String _query = '';
  int _requestToken = 0;

  @override
  void initState() {
    super.initState();
    Future.microtask(() => _load(reset: true));
  }

  Future<void> _load({required bool reset}) async {
    final token = ++_requestToken;
    setState(() {
      if (reset) {
        _isLoading = true;
        _cursor = null;
      } else {
        _isLoadingMore = true;
      }
      _error = null;
    });

    try {
      final session = await ref.read(licensedDatabaseSessionProvider.future);
      final page = await session.read(
        (db) => BackendReadRepository(db).searchProductsPage(
          query: _query,
          cursor: reset ? null : _cursor,
          limit: 20,
        ),
      );
      if (!mounted || token != _requestToken) return;
      setState(() {
        _items = reset ? page.items : [..._items, ...page.items];
        _cursor = page.nextCursor;
        _hasMore = page.hasMore;
        _isLoading = false;
        _isLoadingMore = false;
      });
    } catch (e) {
      if (!mounted || token != _requestToken) return;
      setState(() {
        _isLoading = false;
        _isLoadingMore = false;
        _error = e;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return PagedPickerSheet<ProductPriceSnapshot>(
      title: l10n.purchaseAddLine,
      searchLabel: l10n.labelSearchInput,
      searchHint: l10n.productsSearchHint,
      items: _items,
      itemKey: (item) => ValueKey(item.productId),
      isLoading: _isLoading,
      isLoadingMore: _isLoadingMore,
      hasMore: _hasMore,
      onLoadMore: () => _load(reset: false),
      errorTitle: _error == null ? null : l10n.errorBannerTitle,
      errorBody: _error == null
          ? null
          : AppFailureLocalizer.message(l10n, _error!),
      onRetry: () => _load(reset: true),
      emptyTitle: l10n.productsEmptyTitle,
      emptyBody: l10n.productsEmptyBody,
      quickAddLabel: l10n.productsAddAction,
      onQuickAdd: () async {
        final created = await showCreateProductSheet(context, ref);
        if (created != null && context.mounted) {
          Navigator.of(context).pop(created);
        }
      },
      onSearchChanged: (q) {
        _query = q.trim();
        _load(reset: true);
      },
      itemBuilder: (context, product, index) {
        final priceLabel = product.purchasePriceMinor == null
            ? l10n.productNoPriceYet
            : ArabicNumbers.formatMoney(
                Money(product.purchasePriceMinor!),
                currencyLabel: l10n.currencyEgp,
              );
        return Card(
          child: ListTile(
            key: ValueKey('purchase-product-${product.code}'),
            title: Text(product.name),
            subtitle: Text(
              '${ArabicNumbers.bidiIsolate(product.code)} • ${product.baseUnitCode}',
            ),
            trailing: Text(priceLabel),
            onTap: () => Navigator.of(context).pop(product),
          ),
        );
      },
    );
  }
}

String _purchaseDiscountSummary(
  AppLocalizations l10n,
  PurchaseEditorState state,
) => switch (state.discountMode) {
  DiscountMode.none => l10n.purchaseDiscountNone,
  DiscountMode.fixed => l10n.purchaseDiscountFixed,
  DiscountMode.percent => l10n.purchaseDiscountPercent,
};

String _paymentSummary(AppLocalizations l10n, PaymentMode mode) =>
    switch (mode) {
      PaymentMode.cashFull => l10n.paymentCashFull,
      PaymentMode.creditFull => l10n.paymentCreditFull,
      PaymentMode.partial => l10n.paymentPartial,
    };
