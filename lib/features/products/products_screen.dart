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
                          ],
                        ),
                      ),
                      const Icon(Icons.chevron_left, size: 20),
                    ],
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
