import 'package:drift/drift.dart';

import '../../core/errors/app_error.dart';
import '../../core/formatting/search_key.dart';
import '../../core/money/money.dart';
import '../database/app_database.dart';
import 'reconciliation_read_contracts.dart';

/// Bounded read side for the single-screen stock/cash reconciliation flow.
final class ReconciliationReadRepository {
  ReconciliationReadRepository(this.db);

  final AppDatabase db;

  Future<ReconciliationProductPage> fetchPositiveStockProducts({
    required int locationId,
    int limit = 50,
  }) async {
    final location = await _location(locationId);
    final safeLimit = limit.clamp(1, 100);
    final rows = await db
        .customSelect(
          '''SELECT p.id, p.name, p.code, p.base_unit_code,
                s.quantity_milli
         FROM stock_balances s
         JOIN catalog_products p ON p.id = s.product_id
         WHERE s.location_id = ? AND s.quantity_milli > 0 AND p.active = 1
         ORDER BY p.normalized_name, p.id
         LIMIT ?''',
          variables: [
            Variable.withInt(location.id),
            Variable.withInt(safeLimit + 1),
          ],
          readsFrom: {db.stockBalances, db.catalogProducts},
        )
        .get();
    return ReconciliationProductPage(
      items: [
        for (final row in rows.take(safeLimit))
          ReconciliationProductOption(
            productId: row.read<int>('id'),
            name: row.read<String>('name'),
            code: row.read<String>('code'),
            unitCode: row.read<String>('base_unit_code'),
            expectedQuantity: Quantity(row.read<int>('quantity_milli')),
            isExistingPositiveStock: true,
          ),
      ],
      hasMore: rows.length > safeLimit,
    );
  }

  /// Searches indexed product masters only when the user asks to add a row.
  /// This can therefore find an active product with no stock projection row
  /// without loading the catalog into memory.
  Future<ReconciliationProductPage> searchProductsForInlineAdd({
    required int locationId,
    required String query,
    int limit = 30,
  }) async {
    final location = await _location(locationId);
    final normalized = SearchKey.normalize(query);
    if (normalized.isEmpty) {
      return const ReconciliationProductPage(items: [], hasMore: false);
    }
    final safeLimit = limit.clamp(1, 50);
    final pattern = '$normalized%';
    final rows = await db
        .customSelect(
          '''SELECT p.id, p.name, p.code, p.base_unit_code,
                COALESCE(s.quantity_milli, 0) AS quantity_milli
         FROM catalog_products p
         LEFT JOIN stock_balances s
           ON s.product_id = p.id AND s.location_id = ?
         WHERE p.active = 1
           AND (p.normalized_name LIKE ? OR p.normalized_code LIKE ?)
         ORDER BY p.normalized_name, p.id
         LIMIT ?''',
          variables: [
            Variable.withInt(location.id),
            Variable.withString(pattern),
            Variable.withString(pattern),
            Variable.withInt(safeLimit + 1),
          ],
          readsFrom: {db.catalogProducts, db.stockBalances},
        )
        .get();
    return ReconciliationProductPage(
      items: [
        for (final row in rows.take(safeLimit))
          ReconciliationProductOption(
            productId: row.read<int>('id'),
            name: row.read<String>('name'),
            code: row.read<String>('code'),
            unitCode: row.read<String>('base_unit_code'),
            expectedQuantity: Quantity(row.read<int>('quantity_milli')),
            isExistingPositiveStock: row.read<int>('quantity_milli') > 0,
          ),
      ],
      hasMore: rows.length > safeLimit,
    );
  }

  Future<CashReconciliationExpected> fetchCashExpected({
    String cashboxCode = 'main',
  }) async {
    final code = cashboxCode.trim();
    if (code.isEmpty) throw const ValidationFailure('cashbox_invalid');
    final row = await (db.select(
      db.cashBalances,
    )..where((t) => t.cashboxCode.equals(code))).getSingleOrNull();
    return CashReconciliationExpected(
      cashboxCode: code,
      expectedBalance: Money(row?.balanceMinor ?? 0),
      sourceSequence: row?.sourceSequence ?? 0,
    );
  }

  Future<LatestCashReconciliation?> fetchLatestCashReconciliation({
    String cashboxCode = 'main',
  }) async {
    final row =
        await (db.select(db.cashReconciliations).join([
                innerJoin(
                  db.financialDocuments,
                  db.financialDocuments.id.equalsExp(
                    db.cashReconciliations.documentId,
                  ),
                ),
              ])
              ..where(
                db.cashReconciliations.cashboxCode.equals(cashboxCode.trim()),
              )
              ..orderBy([OrderingTerm.desc(db.cashReconciliations.id)])
              ..limit(1))
            .getSingleOrNull();
    if (row == null) return null;
    final snapshot = row.readTable(db.cashReconciliations);
    final document = row.readTable(db.financialDocuments);
    return LatestCashReconciliation(
      businessDate: document.businessDate,
      expectedBalance: Money(snapshot.expectedBalanceMinor),
      actualBalance: Money(snapshot.actualBalanceMinor),
      variance: Money(snapshot.varianceMinor),
      status: snapshot.status,
    );
  }

  Future<CatalogStockLocation> _location(int id) async {
    final row = await (db.select(
      db.catalogStockLocations,
    )..where((t) => t.id.equals(id) & t.active.equals(true))).getSingleOrNull();
    if (row == null) throw const ValidationFailure('location_unavailable');
    return row;
  }
}
