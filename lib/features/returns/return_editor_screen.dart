import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/bootstrap/app_providers.dart';
import '../../core/formatting/arabic_numbers.dart';
import '../../core/money/money.dart';
import '../../data/repositories/returns_read_contracts.dart';
import '../../data/repositories/returns_read_repository.dart';
import '../../design_system/components/app_indicators.dart';
import '../../design_system/components/app_inputs.dart';
import '../../design_system/components/invoice_line_layout.dart';
import '../../design_system/components/picker_sheet.dart';
import '../../design_system/components/sticky_save_summary.dart';
import '../../design_system/layouts/app_shell_scaffold.dart';
import '../../design_system/tokens/app_spacing.dart';
import '../../l10n/app_localizations.dart';
import '../shared/app_failure_localizer.dart';
import 'return_editor_controller.dart';

class ReturnEditorScreen extends ConsumerWidget {
  const ReturnEditorScreen({super.key});

  Future<void> _pickSource(BuildContext context, WidgetRef ref) async {
    final kind = ref.read(returnEditorProvider).kind;
    final source = await showModalBottomSheet<ReturnSourceSummary>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _ReturnSourcePickerSheet(kind: kind),
    );
    if (source != null) {
      await ref.read(returnEditorProvider.notifier).loadSource(source);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(returnEditorProvider);
    final controller = ref.read(returnEditorProvider.notifier);
    final isSupplier = state.kind == ReturnKind.supplier;

    return EditorScaffold(
      title: isSupplier ? l10n.returnTitleSupplier : l10n.returnTitleCustomer,
      body: ListView(
        padding: const EdgeInsetsDirectional.all(AppSpacing.gutter),
        children: [
          if (state.error != null) ...[
            ErrorBanner(
              title: l10n.errorBannerTitle,
              body: AppFailureLocalizer.message(l10n, state.error!),
            ),
            const SizedBox(height: AppSpacing.s12),
          ],
          _ReturnKindSelector(
            kind: state.kind,
            enabled: !state.isSubmitting,
            onChanged: controller.setKind,
          ),
          const SizedBox(height: AppSpacing.s12),
          Text(
            isSupplier
                ? l10n.returnSubtitleSupplier
                : l10n.returnSubtitleCustomer,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.s16),
          Card(
            child: ListTile(
              leading: const Icon(Icons.receipt_long_outlined),
              title: Text(
                state.partyName ??
                    (state.source == null
                        ? l10n.returnSelectSource
                        : _returnReference(l10n, state.source!.document)),
              ),
              subtitle: state.source == null
                  ? null
                  : Text(_returnReference(l10n, state.source!.document)),
              trailing: TextButton(
                onPressed: state.isSubmitting
                    ? null
                    : () => _pickSource(context, ref),
                child: Text(
                  state.source == null
                      ? l10n.returnSelectSource
                      : l10n.returnChangeSource,
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.s16),
          if (state.isLoadingSource)
            LoadingState(label: l10n.loadingStateLabel)
          else if (state.source != null) ...[
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.returnEligibleTitle,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                TextButton.icon(
                  onPressed: state.isSubmitting ? null : controller.selectAll,
                  icon: const Icon(Icons.done_all),
                  label: Text(l10n.returnAllAction),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.s8),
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
                  const _ReturnLineHeadings(),
                  for (
                    var index = 0;
                    index < state.source!.lines.length;
                    index++
                  ) ...[
                    _ReturnLineCard(
                      line: state.source!.lines[index],
                      name:
                          state.productNames[state
                              .source!
                              .lines[index]
                              .productId] ??
                          l10n.returnProductUnavailable,
                      quantity:
                          state.quantities[state
                              .source!
                              .lines[index]
                              .sourceLineId] ??
                          Quantity.zero,
                      enabled: !state.isSubmitting,
                      onChanged: (quantity) => controller.setQuantity(
                        state.source!.lines[index].sourceLineId,
                        quantity ?? Quantity.zero,
                      ),
                    ),
                    if (index < state.source!.lines.length - 1)
                      const Divider(height: 1),
                  ],
                ],
              ),
            ),
            Card(
              child: SwitchListTile.adaptive(
                value: state.cashRefund,
                onChanged: state.isSubmitting ? null : controller.setCashRefund,
                title: Text(l10n.returnCashRefundLabel),
                subtitle: Text(l10n.returnCashRefundHint),
                secondary: const Icon(Icons.payments_outlined),
              ),
            ),
            const SizedBox(height: AppSpacing.s16),
          ],
        ],
      ),
      bottomBar: StickySaveSummary(
        netTotal: state.displayTotal,
        paidAmount: state.cashRefund ? state.displayTotal : Money.zero,
        remainingAmount: state.cashRefund ? Money.zero : state.displayTotal,
        saveLabel: l10n.returnSaveAction,
        pendingLabel: l10n.actionPrimaryPending,
        isPending: state.isSubmitting,
        onSave: state.isSubmitting
            ? null
            : () async {
                final result = await controller.submit();
                if (result != null && context.mounted) {
                  AppFeedback.show(
                    context,
                    l10n.returnSavedSuccess('${result.documentId}'),
                  );
                  context.go('/operations');
                }
              },
        netLabel: l10n.returnValueSummaryLabel,
        paidLabel: l10n.returnPaidSummaryLabel,
        remainingLabel: l10n.returnRemainingSummaryLabel,
        saveIcon: Icons.assignment_return_outlined,
      ),
    );
  }
}

class _ReturnKindSelector extends StatelessWidget {
  const _ReturnKindSelector({
    required this.kind,
    required this.enabled,
    required this.onChanged,
  });

  final ReturnKind kind;
  final bool enabled;
  final ValueChanged<ReturnKind> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsetsDirectional.all(AppSpacing.s4),
        child: Row(
          children: [
            _KindButton(
              label: l10n.returnSupplierTab,
              icon: Icons.factory_outlined,
              selected: kind == ReturnKind.supplier,
              enabled: enabled,
              color: colors,
              onTap: () => onChanged(ReturnKind.supplier),
            ),
            _KindButton(
              label: l10n.returnCustomerTab,
              icon: Icons.person_outline,
              selected: kind == ReturnKind.customer,
              enabled: enabled,
              color: colors,
              onTap: () => onChanged(ReturnKind.customer),
            ),
          ],
        ),
      ),
    );
  }
}

class _KindButton extends StatelessWidget {
  const _KindButton({
    required this.label,
    required this.icon,
    required this.selected,
    required this.enabled,
    required this.color,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final bool enabled;
  final ColorScheme color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Material(
        color: selected ? color.primary : Colors.transparent,
        borderRadius: BorderRadius.circular(AppSpacing.radiusSmall),
        child: InkWell(
          onTap: enabled ? onTap : null,
          borderRadius: BorderRadius.circular(AppSpacing.radiusSmall),
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              minHeight: AppSpacing.minTouchTarget,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  color: selected ? color.onPrimary : color.onSurfaceVariant,
                  size: 18,
                ),
                const SizedBox(width: AppSpacing.s4),
                Flexible(
                  child: Text(
                    label,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: selected
                          ? color.onPrimary
                          : color.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ReturnLineCard extends StatelessWidget {
  const _ReturnLineCard({
    required this.line,
    required this.name,
    required this.quantity,
    required this.enabled,
    required this.onChanged,
  });

  final ReturnSourceLine line;
  final String name;
  final Quantity quantity;
  final bool enabled;
  final ValueChanged<Quantity?> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(horizontal: AppSpacing.s8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: AppSpacing.minTouchTarget,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleMedium,
                ),
                Text(
                  '${l10n.returnAvailablePrefix} ${ArabicNumbers.formatQuantity(line.remainingQuantity)} • ${l10n.returnUnitCostPrefix} ${ArabicNumbers.formatMoney(line.originalUnitPrice, currencyLabel: l10n.currencyEgp)}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelSmall,
                ),
              ],
            ),
          ),
          InvoiceLineColumnRow(
            cells: [
              Text(
                ArabicNumbers.formatQuantity(line.remainingQuantity),
                textAlign: TextAlign.center,
                style: theme.textTheme.labelLarge,
              ),
              QuantityInput(
                label: l10n.returnQuantityLabel,
                initialValue: quantity.isZero ? null : quantity,
                enabled: enabled,
                showSteppers: false,
                compact: true,
                showLabel: false,
                onChanged: onChanged,
              ),
              _ReturnLineAmount(
                value: Money(
                  ((BigInt.from(quantity.milliUnits) *
                              BigInt.from(line.originalUnitPrice.minorUnits)) ~/
                          BigInt.from(Quantity.scale))
                      .toInt(),
                ),
                currency: l10n.currencyEgp,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ReturnLineHeadings extends StatelessWidget {
  const _ReturnLineHeadings();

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
        Text(l10n.returnAvailablePrefix, style: style),
        Text(l10n.returnQuantityLabel, style: style),
        Text(l10n.returnValueSummaryLabel, style: style),
      ],
    );
  }
}

class _ReturnLineAmount extends StatelessWidget {
  const _ReturnLineAmount({required this.value, required this.currency});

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

class _ReturnSourcePickerSheet extends ConsumerStatefulWidget {
  const _ReturnSourcePickerSheet({required this.kind});

  final ReturnKind kind;

  @override
  ConsumerState<_ReturnSourcePickerSheet> createState() =>
      _ReturnSourcePickerSheetState();
}

class _ReturnSourcePickerSheetState
    extends ConsumerState<_ReturnSourcePickerSheet> {
  List<ReturnSourceSummary> _items = const [];
  ReturnSourceCursor? _cursor;
  bool _hasMore = false;
  bool _isLoading = true;
  bool _isLoadingMore = false;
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
        (db) => ReturnsReadRepository(db).searchSourceDocuments(
          documentType: widget.kind == ReturnKind.supplier
              ? 'purchase'
              : 'sale',
          query: _query,
          cursor: reset ? null : _cursor,
          limit: 30,
        ),
      );
      if (!mounted || token != _token) return;
      setState(() {
        _items = reset ? page.items : [..._items, ...page.items];
        _cursor = page.nextCursor;
        _hasMore = page.nextCursor != null;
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
    return PagedPickerSheet<ReturnSourceSummary>(
      title: l10n.returnSelectSource,
      searchLabel: l10n.labelSearchInput,
      searchHint: l10n.returnSourceSearchHint,
      items: _items,
      itemKey: (item) => ValueKey(item.id),
      isLoading: _isLoading,
      isLoadingMore: _isLoadingMore,
      hasMore: _hasMore,
      onLoadMore: () => _load(reset: false),
      errorTitle: _error == null ? null : l10n.errorBannerTitle,
      errorBody: _error == null
          ? null
          : AppFailureLocalizer.message(l10n, _error!),
      onRetry: () => _load(reset: true),
      emptyTitle: l10n.returnSourcesEmptyTitle,
      emptyBody: l10n.returnSourcesEmptyBody,
      onSearchChanged: (value) {
        _query = value.trim();
        _load(reset: true);
      },
      itemBuilder: (context, item, index) => Card(
        child: ListTile(
          key: ValueKey('return-source-${item.id}'),
          title: Text(_returnReference(l10n, item)),
          subtitle: Text(item.businessDate.toString()),
          trailing: Text(
            ArabicNumbers.formatMoney(
              item.total,
              currencyLabel: l10n.currencyEgp,
            ),
          ),
          onTap: () => Navigator.of(context).pop(item),
        ),
      ),
    );
  }
}

String _returnReference(AppLocalizations l10n, ReturnSourceSummary document) =>
    document.documentType == 'purchase'
    ? l10n.returnPurchaseReference('${document.id}')
    : l10n.returnSaleReference('${document.id}');
