import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/bootstrap/app_providers.dart';
import '../../core/money/money.dart';
import '../../data/repositories/backend_read_contracts.dart';
import '../../data/repositories/backend_read_repository.dart';

@immutable
final class ProductsListState {
  const ProductsListState({
    this.items = const [],
    this.query = '',
    this.nextCursor,
    this.hasMore = false,
    this.isLoading = true,
    this.isLoadingMore = false,
    this.error,
  });

  final List<ProductPriceSnapshot> items;
  final String query;
  final ProductSearchCursor? nextCursor;
  final bool hasMore;
  final bool isLoading;
  final bool isLoadingMore;
  final Object? error;

  ProductsListState copyWith({
    List<ProductPriceSnapshot>? items,
    String? query,
    ProductSearchCursor? nextCursor,
    bool clearCursor = false,
    bool? hasMore,
    bool? isLoading,
    bool? isLoadingMore,
    Object? error,
    bool clearError = false,
  }) {
    return ProductsListState(
      items: items ?? this.items,
      query: query ?? this.query,
      nextCursor: clearCursor ? null : (nextCursor ?? this.nextCursor),
      hasMore: hasMore ?? this.hasMore,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

final productsListProvider =
    NotifierProvider<ProductsListNotifier, ProductsListState>(
      ProductsListNotifier.new,
    );

final productDetailsProvider = FutureProvider.autoDispose
    .family<ProductDetails?, int>((ref, productId) async {
      final session = await ref.watch(licensedDatabaseSessionProvider.future);
      return session.read(
        (db) => BackendReadRepository(db).fetchProductDetails(productId),
      );
    });

class ProductsListNotifier extends Notifier<ProductsListState> {
  int _requestToken = 0;

  @override
  ProductsListState build() {
    Future.microtask(() => loadInitial());
    return const ProductsListState(isLoading: true);
  }

  Future<void> setQuery(String query) async {
    final trimmed = query.trim();
    if (trimmed == state.query && !state.isLoading) return;
    state = state.copyWith(query: trimmed);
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
        (db) =>
            BackendReadRepository(db)
                .searchProductsPage(query: state.query, limit: 20),
      );
      if (token != _requestToken) return;
      state = state.copyWith(
        items: page.items,
        nextCursor: page.nextCursor,
        hasMore: page.hasMore,
        isLoading: false,
      );
    } catch (e) {
      if (token != _requestToken) return;
      state = state.copyWith(isLoading: false, error: e);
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
        (db) => BackendReadRepository(db).searchProductsPage(
          query: state.query,
          cursor: state.nextCursor,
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
    } catch (e) {
      if (token != _requestToken) return;
      state = state.copyWith(isLoadingMore: false, error: e);
    }
  }

  /// Creates a product using [BackendReadRepository.createProduct] inside
  /// [LicensedDatabaseSession] and returns its [ProductPriceSnapshot].
  Future<ProductPriceSnapshot> createProduct({
    required String code,
    required String name,
    required String baseUnitCode,
    Money? defaultPurchasePrice,
  }) async {
    final session = await ref.read(licensedDatabaseSessionProvider.future);
    final nowEpoch = DateTime.now().millisecondsSinceEpoch;
    final snapshot = await session.write((db) async {
      final repo = BackendReadRepository(db);
      final defaultLoc = await repo.fetchDefaultStockLocation();
      if (defaultLoc == null) {
        await repo.createStockLocation(
          code: 'MAIN',
          name: 'المخزن الرئيسي',
          isDefault: true,
        );
      }
      final productId = await repo.createProduct(
        code: code,
        name: name,
        baseUnitCode: baseUnitCode,
        defaultPurchasePriceMinor: defaultPurchasePrice?.minorUnits,
        nowEpoch: nowEpoch,
      );
      final created = await repo.fetchProductPriceSnapshot(productId);
      return created ??
          ProductPriceSnapshot(
            productId: productId,
            code: code,
            name: name,
            baseUnitCode: baseUnitCode,
            purchasePriceMinor: defaultPurchasePrice?.minorUnits,
            purchasePriceUnitCode: baseUnitCode,
          );
    }, operationCode: 'product.create');

    await loadInitial();
    return snapshot;
  }

  Future<ProductPriceSnapshot> updateProduct({
    required ProductPriceSnapshot product,
    required String code,
    required String name,
    Money? defaultPurchasePrice,
  }) async {
    final session = await ref.read(licensedDatabaseSessionProvider.future);
    await session.write(
      (db) => BackendReadRepository(db).updateProduct(
        productId: product.productId,
        code: code,
        name: name,
        defaultPurchasePriceMinor: defaultPurchasePrice?.minorUnits,
      ),
      operationCode: 'product.update',
    );
    await loadInitial();
    return ProductPriceSnapshot(
      productId: product.productId,
      code: code.trim(),
      name: name.trim(),
      baseUnitCode: product.baseUnitCode,
      purchasePriceMinor:
          defaultPurchasePrice?.minorUnits ?? product.purchasePriceMinor,
      purchasePriceUnitCode: product.purchasePriceUnitCode,
      availableQuantityMilli: product.availableQuantityMilli,
    );
  }
}
