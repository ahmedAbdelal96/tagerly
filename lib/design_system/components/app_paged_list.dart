import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../tokens/app_spacing.dart';
import 'app_buttons.dart';
import 'app_indicators.dart';

/// Lazy-rendered bounded list with loading, empty, error, and load-more footer.
class PagedList<T> extends StatelessWidget {
  const PagedList({
    super.key,
    required this.items,
    required this.itemBuilder,
    required this.itemKey,
    this.isLoadingInitial = false,
    this.isLoadingMore = false,
    this.hasMore = false,
    this.errorTitle,
    this.errorBody,
    this.onRetry,
    this.onLoadMore,
    this.emptyTitle,
    this.emptyBody,
    this.emptyActionLabel,
    this.onEmptyAction,
    this.shrinkWrap = false,
    this.physics,
    this.padding = const EdgeInsetsDirectional.all(AppSpacing.gutter),
  });

  final List<T> items;
  final Widget Function(BuildContext context, T item, int index) itemBuilder;
  final Key Function(T item) itemKey;
  final bool isLoadingInitial;
  final bool isLoadingMore;
  final bool hasMore;
  final String? errorTitle;
  final String? errorBody;
  final VoidCallback? onRetry;
  final VoidCallback? onLoadMore;
  final String? emptyTitle;
  final String? emptyBody;
  final String? emptyActionLabel;
  final VoidCallback? onEmptyAction;
  final bool shrinkWrap;
  final ScrollPhysics? physics;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    if (isLoadingInitial && items.isEmpty) {
      return LoadingState(label: l10n.loadingStateLabel);
    }

    if (errorTitle != null && errorBody != null && items.isEmpty) {
      return ErrorState(
        title: errorTitle!,
        body: errorBody!,
        retryLabel: l10n.retryAction,
        onRetry: onRetry ?? () {},
      );
    }

    if (items.isEmpty) {
      return Padding(
        padding: padding,
        child: EmptyState(
          compact: true,
          title: emptyTitle ?? l10n.emptyStateTitle,
          body: emptyBody ?? l10n.emptyStateBody,
          actionLabel: emptyActionLabel,
          onAction: onEmptyAction,
        ),
      );
    }

    final footerCount = 1;
    return ListView.separated(
      shrinkWrap: shrinkWrap,
      physics: physics,
      padding: padding,
      itemCount: items.length + footerCount,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.s8),
      itemBuilder: (context, index) {
        if (index < items.length) {
          final item = items[index];
          return KeyedSubtree(
            key: itemKey(item),
            child: itemBuilder(context, item, index),
          );
        }

        if (isLoadingMore) {
          return LoadingState(label: l10n.loadingStateLabel);
        }

        if (hasMore && onLoadMore != null) {
          return Center(
            child: SecondaryButton(
              label: l10n.loadMoreAction,
              onPressed: onLoadMore,
            ),
          );
        }

        return Padding(
          padding: const EdgeInsetsDirectional.symmetric(
            vertical: AppSpacing.s12,
          ),
          child: Center(
            child: Text(
              l10n.endOfListLabel,
              style: Theme.of(context).textTheme.labelSmall,
            ),
          ),
        );
      },
    );
  }
}
