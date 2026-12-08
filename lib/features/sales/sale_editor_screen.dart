import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/bootstrap/app_providers.dart';
import '../../core/formatting/arabic_numbers.dart';
import '../../core/money/money.dart';
import '../../data/repositories/sales_read_contracts.dart';
import '../../data/repositories/sales_read_repository.dart';
import '../../design_system/components/app_indicators.dart';
import '../../design_system/components/app_inputs.dart';
import '../../design_system/components/compact_segmented_control.dart';
import '../../design_system/components/discount_editor.dart';
import '../../design_system/components/invoice_line_layout.dart';
import '../../design_system/components/payment_mode_control.dart';
import '../../design_system/components/picker_sheet.dart';
import '../../design_system/components/sticky_save_summary.dart';
import '../../design_system/layouts/app_shell_scaffold.dart';
import '../../design_system/tokens/app_spacing.dart';
import '../../l10n/app_localizations.dart';
import '../shared/app_failure_localizer.dart';
import 'customer_picker_sheet.dart';
import 'sale_editor_controller.dart';

class SaleEditorScreen extends ConsumerStatefulWidget {
  const SaleEditorScreen({super.key});

  @override
  ConsumerState<SaleEditorScreen> createState() => _SaleEditorScreenState();
}

class _SaleEditorScreenState extends ConsumerState<SaleEditorScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref.read(saleEditorProvider.notifier).loadPriceLists(),
    );
  }

  Future<void> _pickProduct() async {
    final priceList = ref.read(saleEditorProvider).selectedPriceList;
    if (priceList == null) return;
    final selected = await showModalBottomSheet<SaleProductPickerItem>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _SaleProductPickerSheet(priceListId: priceList.id),
    );
    if (selected != null && mounted) {
      ref.read(saleEditorProvider.notifier).addProductLine(selected);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(saleEditorProvider);
    final controller = ref.read(saleEditorProvider.notifier);

    return EditorScaffold(
      title: l10n.saleTitle,
      body: ListView(
        padding: const EdgeInsetsDirectional.fromSTEB(
          AppSpacing.narrowGutter,
          AppSpacing.s8,
          AppSpacing.narrowGutter,
          AppSpacing.s20,
        ),
        children: [
          if (state.error != null) ...[
            ErrorBanner(
              title: l10n.errorBannerTitle,
              body: AppFailureLocalizer.message(l10n, state.error!),
            ),
            const SizedBox(height: AppSpacing.s12),
          ],
          _CustomerCard(
            name: state.customer?.name ?? l10n.saleSelectCustomer,
            phone: state.customer?.phone,
            balance: state.customerAccount?.amountOwed,
            changeLabel: state.customer == null
                ? l10n.saleSelectCustomer
                : l10n.saleChangeCustomer,
            enabled: !state.isSubmitting,
            onSelect: () async {
              final customer = await showCustomerPickerSheet(context, ref);
              if (customer != null) await controller.selectCustomer(customer);
            },
          ),
          const SizedBox(height: AppSpacing.s8),
          if (state.isLoadingPriceLists)
            LoadingState(label: l10n.loadingStateLabel)
          else if (state.priceLists.isEmpty)
            EmptyState(
              icon: Icons.sell_outlined,
              title: l10n.salePriceListUnavailable,
              body: l10n.saleNoPriceLists,
            )
          else ...[
            Text(
              l10n.salePriceListLabel,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: AppSpacing.s8),
            _PriceListSelector(
              priceLists: state.priceLists,
              selected: state.selectedPriceList!,
              enabled: !state.isSubmitting,
              onChanged: controller.selectPriceList,
            ),
            const SizedBox(height: AppSpacing.s8),
            TextField(
              key: const ValueKey('sale-product-search'),
              readOnly: true,
              onTap: state.isSubmitting ? null : _pickProduct,
              decoration: InputDecoration(
                hintText: l10n.saleSearchHint,
                prefixIcon: const Icon(Icons.search),
              ),
            ),
            const SizedBox(height: AppSpacing.s8),
            if (state.lines.isEmpty)
              EmptyState(
                key: const ValueKey('sale-empty-add-line'),
                icon: Icons.add_shopping_cart_outlined,
                title: l10n.saleAddLine,
                body: l10n.saleSearchHint,
                actionLabel: l10n.saleAddLine,
                onAction: state.isSubmitting ? null : _pickProduct,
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
                    const _SaleLineHeadings(),
                    for (
                      var index = 0;
                      index < state.lines.length;
                      index++
                    ) ...[
                      _SaleLineCard(
                        key: ValueKey(state.lines[index].sourceLineId),
                        line: state.lines[index],
                        enabled: !state.isSubmitting,
                        onUpdate: (quantity, price) => controller.updateLine(
                          state.lines[index].sourceLineId,
                          quantity: quantity,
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
                title: Text(l10n.saleDiscountSection),
                subtitle: Text(
                  '${_saleDiscountSummary(l10n, state)} • ${_paymentSummary(l10n, state.paymentMode)}',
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
                    title: l10n.saleDiscountSection,
                    noneLabel: l10n.saleDiscountNone,
                    fixedLabel: l10n.saleDiscountFixed,
                    percentLabel: l10n.saleDiscountPercent,
                    valueLabel: l10n.saleDiscountValueLabel,
                    embedded: true,
                  ),
                  PaymentModeControl(
                    selected: state.paymentMode,
                    enabled: !state.isSubmitting,
                    onChanged: controller.setPaymentMode,
                    title: l10n.salePaymentSection,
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
                        label: l10n.salePaidNowLabel,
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
        ],
      ),
      bottomBar: StickySaveSummary(
        netTotal: state.displayNet,
        paidAmount: state.effectivePaid,
        remainingAmount: state.displayRemaining,
        saveLabel: l10n.saleSaveAction,
        pendingLabel: l10n.actionPrimaryPending,
        isPending: state.isSubmitting,
        onSave: state.isSubmitting
            ? null
            : () async {
                final result = await controller.submit();
                if (result != null && context.mounted) {
                  AppFeedback.show(
                    context,
                    l10n.saleSavedSuccess('${result.documentId}'),
                  );
                  context.go('/operations');
                }
              },
        netLabel: l10n.saleNetSummaryLabel,
        paidLabel: l10n.salePaidSummaryLabel,
        remainingLabel: l10n.saleRemainingSummaryLabel,
        saveIcon: Icons.check_circle_outline,
      ),
    );
  }
}

class _CustomerCard extends StatelessWidget {
  const _CustomerCard({
    required this.name,
    required this.phone,
    required this.balance,
    required this.changeLabel,
    required this.enabled,
    required this.onSelect,
  });

  final String name;
  final String? phone;
  final Money? balance;
  final String changeLabel;
  final bool enabled;
  final VoidCallback onSelect;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsetsDirectional.all(AppSpacing.s8),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: theme.colorScheme.primaryContainer,
              foregroundColor: theme.colorScheme.onPrimaryContainer,
              child: const Icon(Icons.person_outline),
            ),
            const SizedBox(width: AppSpacing.s8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: theme.textTheme.titleMedium),
                  if (phone != null)
                    Text(phone!, style: theme.textTheme.labelSmall),
                  if (balance != null)
                    Text(
                      '${l10n.saleCustomerBalanceBefore}: ${ArabicNumbers.formatMoney(balance!, currencyLabel: l10n.currencyEgp)}',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.primary,
                      ),
                    ),
                ],
              ),
            ),
            TextButton(
              onPressed: enabled ? onSelect : null,
              child: Text(changeLabel),
            ),
          ],
        ),
      ),
    );
  }
}

class _PriceListSelector extends StatelessWidget {
  const _PriceListSelector({
    required this.priceLists,
    required this.selected,
    required this.enabled,
    required this.onChanged,
  });

  final List<PriceListSummary> priceLists;
  final PriceListSummary selected;
  final bool enabled;
  final ValueChanged<PriceListSummary> onChanged;

  @override
  Widget build(BuildContext context) {
    return CompactSegmentedControl<PriceListSummary>(
      items: priceLists,
      selected: selected,
      label: (item) => item.name,
      enabled: enabled,
      onChanged: onChanged,
    );
  }
}

class _SaleLineCard extends StatelessWidget {
  const _SaleLineCard({
    super.key,
    required this.line,
    required this.enabled,
    required this.onUpdate,
    required this.onRemove,
  });

  final SaleDraftLine line;
  final bool enabled;
  final void Function(Quantity? quantity, Money? price) onUpdate;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final metadata =
        '${ArabicNumbers.bidiIsolate(line.product.code)} • ${line.product.unitCode} • ${l10n.saleAvailablePrefix} ${ArabicNumbers.formatQuantity(line.product.availableQuantity)}';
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
                  onPressed: enabled ? onRemove : null,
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
                enabled: enabled,
                showSteppers: false,
                compact: true,
                onChanged: (value) => onUpdate(value, null),
              ),
              MoneyInput(
                label: l10n.saleUnitPriceLabel,
                showLabel: false,
                initialValue: line.unitPrice,
                currencyLabel: '',
                enabled: enabled,
                compact: true,
                onChanged: (value) => onUpdate(null, value),
              ),
              _SaleLineAmount(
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

class _SaleLineHeadings extends StatelessWidget {
  const _SaleLineHeadings();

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
        Text(l10n.saleUnitPriceLabel, style: style),
        Text(l10n.saleLineTotalLabel, style: style),
      ],
    );
  }
}

class _SaleLineAmount extends StatelessWidget {
  const _SaleLineAmount({required this.value, required this.currency});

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

class _SaleProductPickerSheet extends ConsumerStatefulWidget {
  const _SaleProductPickerSheet({required this.priceListId});

  final int priceListId;

  @override
  ConsumerState<_SaleProductPickerSheet> createState() =>
      _SaleProductPickerSheetState();
}

class _SaleProductPickerSheetState
    extends ConsumerState<_SaleProductPickerSheet> {
  List<SaleProductPickerItem> _items = const [];
  SaleProductPickerCursor? _cursor;
  bool _isLoading = true;
  bool _isLoadingMore = false;
  bool _hasMore = false;
  Object? _error;
  String _query = '';
  int _token = 0;

  @override
  void initState() {
    super.initState();
    Future.microtask(() => _load(reset: true));
  }

  Future<void> _load({required bool reset}) async {
    final token = ++_token;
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
        (db) => SalesReadRepository(db).fetchSaleProductPicker(
          priceListId: widget.priceListId,
          query: _query,
          cursor: reset ? null : _cursor,
          limit: 20,
        ),
      );
      if (!mounted || token != _token) return;
      setState(() {
        _items = reset ? page.items : [..._items, ...page.items];
        _cursor = page.nextCursor;
        _hasMore = page.hasMore;
        _isLoading = false;
        _isLoadingMore = false;
      });
    } catch (error) {
      if (!mounted || token != _token) return;
      setState(() {
        _isLoading = false;
        _isLoadingMore = false;
        _error = error;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return PagedPickerSheet<SaleProductPickerItem>(
      title: l10n.saleAddLine,
      searchLabel: l10n.labelSearchInput,
      searchHint: l10n.saleSearchHint,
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
      onSearchChanged: (value) {
        _query = value.trim();
        _load(reset: true);
      },
      itemBuilder: (context, item, index) => Card(
        child: ListTile(
          key: ValueKey('sale-product-${item.productId}'),
          title: Text(item.name),
          subtitle: Text(
            '${ArabicNumbers.bidiIsolate(item.code)} • ${item.unitCode} • ${l10n.saleAvailablePrefix} ${ArabicNumbers.formatQuantity(item.availableQuantity)}',
          ),
          trailing: Text(
            ArabicNumbers.formatMoney(
              item.price,
              currencyLabel: l10n.currencyEgp,
            ),
          ),
          onTap: () => Navigator.of(context).pop(item),
        ),
      ),
    );
  }
}

String _saleDiscountSummary(AppLocalizations l10n, SaleEditorState state) =>
    switch (state.discountMode) {
      DiscountMode.none => l10n.saleDiscountNone,
      DiscountMode.fixed => l10n.saleDiscountFixed,
      DiscountMode.percent => l10n.saleDiscountPercent,
    };

String _paymentSummary(AppLocalizations l10n, PaymentMode mode) =>
    switch (mode) {
      PaymentMode.cashFull => l10n.paymentCashFull,
      PaymentMode.creditFull => l10n.paymentCreditFull,
      PaymentMode.partial => l10n.paymentPartial,
    };
