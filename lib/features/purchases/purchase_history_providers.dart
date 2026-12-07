import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/bootstrap/app_providers.dart';
import '../../data/repositories/backend_read_contracts.dart';
import '../../data/repositories/backend_read_repository.dart';
import '../../data/repositories/returns_read_contracts.dart';
import '../../data/repositories/returns_read_repository.dart';

/// State for keyset-paginated purchase document history.
class PurchaseHistoryState {
  const PurchaseHistoryState({
    this.items = const [],
    this.nextCursor,
    this.hasMore = false,
    this.isLoading = true,
    this.isLoadingMore = false,
    this.error,
  });

  final List<DocumentHistoryEntry> items;
  final DocumentHistoryCursor? nextCursor;
  final bool hasMore;
  final bool isLoading;
  final bool isLoadingMore;
  final Object? error;

  PurchaseHistoryState copyWith({
    List<DocumentHistoryEntry>? items,
    DocumentHistoryCursor? nextCursor,
    bool clearCursor = false,
    bool? hasMore,
    bool? isLoading,
    bool? isLoadingMore,
    Object? error,
    bool clearError = false,
  }) {
    return PurchaseHistoryState(
      items: items ?? this.items,
      nextCursor: clearCursor ? null : (nextCursor ?? this.nextCursor),
      hasMore: hasMore ?? this.hasMore,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

final purchaseHistoryProvider =
    NotifierProvider.autoDispose<PurchaseHistoryNotifier, PurchaseHistoryState>(
      PurchaseHistoryNotifier.new,
    );

class PurchaseHistoryNotifier extends Notifier<PurchaseHistoryState> {
  static const int _pageSize = 20;

  @override
  PurchaseHistoryState build() {
    Future.microtask(refresh);
    return const PurchaseHistoryState();
  }

  Future<void> refresh() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final session = await ref.read(licensedDatabaseSessionProvider.future);
      final page = await session.read(
        (db) => BackendReadRepository(
          db,
        ).fetchDocumentHistory(documentType: 'purchase', limit: _pageSize),
      );
      state = PurchaseHistoryState(
        items: page.items,
        nextCursor: page.nextCursor,
        hasMore: page.hasMore,
        isLoading: false,
      );
    } catch (error) {
      state = state.copyWith(isLoading: false, error: error);
    }
  }

  Future<void> loadMore() async {
    if (state.isLoading || state.isLoadingMore || !state.hasMore) return;
    final cursor = state.nextCursor;
    if (cursor == null) return;
    state = state.copyWith(isLoadingMore: true, clearError: true);
    try {
      final session = await ref.read(licensedDatabaseSessionProvider.future);
      final page = await session.read(
        (db) => BackendReadRepository(db).fetchDocumentHistory(
          documentType: 'purchase',
          cursor: cursor,
          limit: _pageSize,
        ),
      );
      state = state.copyWith(
        items: [...state.items, ...page.items],
        nextCursor: page.nextCursor,
        clearCursor: page.nextCursor == null,
        hasMore: page.hasMore,
        isLoadingMore: false,
      );
    } catch (error) {
      state = state.copyWith(isLoadingMore: false, error: error);
    }
  }
}

/// Presentation model for a saved purchase detail screen.
class PurchaseDetailViewModel {
  const PurchaseDetailViewModel({
    required this.detail,
    required this.productNames,
  });

  final ReturnSourceDetail detail;
  final Map<int, String> productNames;
}

final purchaseDetailProvider = FutureProvider.autoDispose
    .family<PurchaseDetailViewModel?, int>((ref, documentId) async {
      final session = await ref.watch(licensedDatabaseSessionProvider.future);
      return session.read((db) async {
        final detail = await ReturnsReadRepository(
          db,
        ).fetchPurchaseSourceDetail(documentId);
        if (detail == null) return null;
        final readRepo = BackendReadRepository(db);
        final names = <int, String>{};
        for (final line in detail.lines) {
          if (names.containsKey(line.productId)) continue;
          final product = await readRepo.fetchProductPriceSnapshot(
            line.productId,
          );
          if (product != null) {
            names[line.productId] = product.name;
          }
        }
        return PurchaseDetailViewModel(detail: detail, productNames: names);
      });
    });
