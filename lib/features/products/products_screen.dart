import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/formatting/arabic_numbers.dart';
import '../../core/money/money.dart';
import '../../data/repositories/backend_read_contracts.dart';
import '../../design_system/components/app_buttons.dart';
import '../../design_system/components/app_indicators.dart';
import '../../design_system/components/app_inputs.dart';
import '../../design_system/components/app_paged_list.dart';
import '../../design_system/tokens/app_spacing.dart';
import '../../l10n/app_localizations.dart';
import '../shared/app_failure_localizer.dart';
import 'product_form_sheet.dart';
import 'products_providers.dart';

/// Product catalog list/search screen backed by [BackendReadRepository].
class ProductsScreen extends ConsumerWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final state = ref.watch(productsListProvider);
    final notifier = ref.read(productsListProvider.notifier);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(
            AppSpacing.narrowGutter,
            AppSpacing.s8,
            AppSpacing.gutter,
            AppSpacing.s8,
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  l10n.productsTitle,
                  style: theme.textTheme.titleLarge,
                ),
              ),
              SecondaryButton(
                label: l10n.productsAddAction,
                icon: Icons.add,
                onPressed: () async {
                  final created = await showCreateProductSheet(context, ref);
                  if (created != null && context.mounted) {
                    AppFeedback.show(
                      context,
                      l10n.productSavedMessage(created.name),
                    );
                  }
                },
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: AppSpacing.narrowGutter,
            vertical: AppSpacing.s8,
          ),
          child: AppSearchField(
            label: l10n.labelSearchInput,
            hint: l10n.productsSearchHint,
            onChanged: notifier.setQuery,
          ),
        ),
        Expanded(
          child: PagedList<ProductPriceSnapshot>(
            items: state.items,
            itemKey: (item) => ValueKey(item.productId),
            isLoadingInitial: state.isLoading,
            isLoadingMore: state.isLoadingMore,
            hasMore: state.hasMore,
            onLoadMore: notifier.loadMore,
            errorTitle: state.error == null ? null : l10n.errorBannerTitle,
            errorBody: state.error == null
                ? null
                : AppFailureLocalizer.message(l10n, state.error!),
            onRetry: notifier.loadInitial,
            emptyTitle: l10n.productsEmptyTitle,
            emptyBody: l10n.productsEmptyBody,
            emptyActionLabel: l10n.productsAddAction,
            onEmptyAction: () => showCreateProductSheet(context, ref),
            itemBuilder: (context, product, index) {
              final priceText = product.purchasePriceMinor == null
                  ? l10n.productNoPriceYet
                  : '${l10n.productLatestPricePrefix} '
                        '${ArabicNumbers.formatMoney(Money(product.purchasePriceMinor!), currencyLabel: l10n.currencyEgp)} / ${product.purchasePriceUnitCode}';
              return Material(
                color: theme.colorScheme.surface,
                child: InkWell(
                  onTap: () => showProductDetailsSheet(context, ref, product),
                  child: Padding(
                    padding: const EdgeInsetsDirectional.symmetric(
                      horizontal: AppSpacing.s12,
                      vertical: AppSpacing.s8,
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.inventory_2_outlined, size: 20),
                        const SizedBox(width: AppSpacing.s8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product.name,
                                style: theme.textTheme.titleMedium,
                              ),
                              Text(
                                '${ArabicNumbers.bidiIsolate(product.code)} • $priceText',
                                style: theme.textTheme.bodySmall,
                              ),
                              Text(
                                '${l10n.productStockPrefix} ${ArabicNumbers.formatQuantity(Quantity(product.availableQuantityMilli))} / ${product.baseUnitCode}',
                                style: theme.textTheme.labelSmall,
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.chevron_left, size: 20),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

Future<void> showProductDetailsSheet(
  BuildContext context,
  WidgetRef ref,
  ProductPriceSnapshot product,
) async {
  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => _ProductDetailsSheet(productId: product.productId),
  );
}

class _ProductDetailsSheet extends ConsumerWidget {
  const _ProductDetailsSheet({required this.productId});

  final int productId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final details = ref.watch(productDetailsProvider(productId));
    return SafeArea(
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(
          AppSpacing.gutter,
          AppSpacing.s16,
          AppSpacing.gutter,
          AppSpacing.gutter,
        ),
        child: details.when(
          loading: () => LoadingState(label: l10n.loadingStateLabel),
          error: (error, _) => ErrorState(
            title: l10n.errorBannerTitle,
            body: AppFailureLocalizer.message(l10n, error),
            onRetry: () => ref.invalidate(productDetailsProvider(productId)),
            retryLabel: l10n.retryAction,
          ),
          data: (value) {
            if (value == null) return Text(l10n.productsEmptyTitle);
            final product = value.product;
            final price = product.purchasePriceMinor == null
                ? l10n.productNoPriceYet
                : ArabicNumbers.formatMoney(
                    Money(product.purchasePriceMinor!),
                    currencyLabel: l10n.currencyEgp,
                  );
            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          product.name,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ),
                      IconButton(
                        tooltip: l10n.productEditTitle,
                        onPressed: () async {
                          Navigator.of(context).pop();
                          if (context.mounted) {
                            await showEditProductSheet(context, ref, product);
                          }
                        },
                        icon: const Icon(Icons.edit_outlined),
                      ),
                    ],
                  ),
                  Text(
                    '${ArabicNumbers.bidiIsolate(product.code)} • ${product.baseUnitCode}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: AppSpacing.s12),
                  _ProductDetailValue(
                    label: l10n.productStockPrefix,
                    value:
                        '${ArabicNumbers.formatQuantity(Quantity(product.availableQuantityMilli))} ${product.baseUnitCode}',
                  ),
                  _ProductDetailValue(
                    label: l10n.productLatestPricePrefix,
                    value: price,
                  ),
                  const SizedBox(height: AppSpacing.s12),
                  Text(
                    l10n.productUnitsTitle,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  for (final unit in value.units)
                    _ProductDetailValue(
                      label: unit.unitCode,
                      value: unit.isBase
                          ? l10n.productBaseUnitLabel
                          : '${unit.conversionNumerator}/${unit.conversionDenominator}',
                    ),
                  if (value.priceTiers.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.s12),
                    Text(
                      l10n.productPricesTitle,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    for (final tier in value.priceTiers)
                      _ProductDetailValue(
                        label: '${tier.priceListName} • ${tier.unitCode}',
                        value: ArabicNumbers.formatMoney(
                          Money(tier.priceMinor),
                          currencyLabel: l10n.currencyEgp,
                        ),
                      ),
                  ],
                  const SizedBox(height: AppSpacing.s12),
                  Text(
                    l10n.productMovementsTitle,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  if (value.movements.isEmpty)
                    Text(l10n.productMovementsEmpty)
                  else
                    for (final movement in value.movements.take(10))
                      _ProductDetailValue(
                        label: movement.documentType,
                        value:
                            '${ArabicNumbers.formatQuantity(Quantity(movement.quantityDeltaMilli))} • ${ArabicNumbers.bidiIsolate(movement.externalId)}',
                      ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _ProductDetailValue extends StatelessWidget {
  const _ProductDetailValue({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(vertical: AppSpacing.s4),
      child: Row(
        children: [
          Expanded(child: Text(label)),
          Text(value, style: Theme.of(context).textTheme.titleSmall),
        ],
      ),
    );
  }
}
