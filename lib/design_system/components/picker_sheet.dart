import 'package:flutter/material.dart';

import '../tokens/app_spacing.dart';
import 'app_buttons.dart';
import 'app_inputs.dart';
import 'app_paged_list.dart';

/// Reusable modal bottom-sheet picker backed by controller-supplied callbacks.
///
/// Has no repository, DAO, or SQL dependencies.
class PagedPickerSheet<T> extends StatelessWidget {
  const PagedPickerSheet({
    super.key,
    required this.title,
    required this.searchLabel,
    required this.searchHint,
    required this.items,
    required this.itemKey,
    required this.itemBuilder,
    required this.onSearchChanged,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.hasMore = false,
    this.onLoadMore,
    this.errorTitle,
    this.errorBody,
    this.onRetry,
    this.emptyTitle,
    this.emptyBody,
    this.quickAddLabel,
    this.onQuickAdd,
  });

  final String title;
  final String searchLabel;
  final String searchHint;
  final List<T> items;
  final Key Function(T item) itemKey;
  final Widget Function(BuildContext context, T item, int index) itemBuilder;
  final ValueChanged<String> onSearchChanged;
  final bool isLoading;
  final bool isLoadingMore;
  final bool hasMore;
  final VoidCallback? onLoadMore;
  final String? errorTitle;
  final String? errorBody;
  final VoidCallback? onRetry;
  final String? emptyTitle;
  final String? emptyBody;
  final String? quickAddLabel;
  final VoidCallback? onQuickAdd;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
      child: SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.78,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(
                AppSpacing.gutter,
                AppSpacing.s16,
                AppSpacing.gutter,
                AppSpacing.s8,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(title, style: theme.textTheme.titleLarge),
                  ),
                  if (quickAddLabel != null && onQuickAdd != null)
                    SecondaryButton(
                      label: quickAddLabel!,
                      icon: Icons.add,
                      onPressed: onQuickAdd,
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: AppSpacing.gutter,
                vertical: AppSpacing.s8,
              ),
              child: AppSearchField(
                label: searchLabel,
                hint: searchHint,
                onChanged: onSearchChanged,
              ),
            ),
            Expanded(
              child: PagedList<T>(
                items: items,
                itemKey: itemKey,
                itemBuilder: itemBuilder,
                isLoadingInitial: isLoading,
                isLoadingMore: isLoadingMore,
                hasMore: hasMore,
                onLoadMore: onLoadMore,
                errorTitle: errorTitle,
                errorBody: errorBody,
                onRetry: onRetry,
                emptyTitle: emptyTitle,
                emptyBody: emptyBody,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
