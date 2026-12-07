import 'package:drift/drift.dart';

import '../../core/errors/app_error.dart';
import '../../core/formatting/search_key.dart';
import '../database/app_database.dart';
import 'backend_read_contracts.dart';

/// Backend repository for non-UI master-data and read-model access.
///
/// It does not post a purchase or sale. The price-event writer is a narrow
/// projection adapter that a future approved purchase command must call inside
/// its own transaction, together with stock, document and ledger writes.
final class BackendReadRepository {
  BackendReadRepository(this.db);

  final AppDatabase db;

  Future<int> createProduct({
    required String code,
    required String name,
    required String baseUnitCode,
    int? defaultPurchasePriceMinor,
    int nowEpoch = 0,
  }) async {
    final normalizedCode = code.trim();
    final normalizedName = SearchKey.normalize(name);
    final unit = baseUnitCode.trim();
    if (normalizedCode.isEmpty || normalizedName.isEmpty || unit.isEmpty) {
      throw const ValidationFailure('product_identity_required');
    }
    if (defaultPurchasePriceMinor != null && defaultPurchasePriceMinor < 0) {
      throw const ValidationFailure('purchase_price_negative');
    }

    return db.transaction(() async {
      final productId = await db
          .into(db.catalogProducts)
          .insert(
            CatalogProductsCompanion.insert(
              code: normalizedCode,
              name: name.trim(),
              normalizedName: normalizedName,
              baseUnitCode: unit,
              defaultPurchasePriceMinor: Value(defaultPurchasePriceMinor),
              createdAtEpoch: nowEpoch,
            ),
          );
      await db
          .into(db.productUnits)
          .insert(
            ProductUnitsCompanion.insert(
              productId: productId,
              unitCode: unit,
              conversionNumerator: 1,
              conversionDenominator: 1,
              isBase: const Value(true),
            ),
          );
      return productId;
    });
  }

  Future<ProductPriceSnapshot?> fetchProductPriceSnapshot(int productId) async {
    final rows = await db
        .customSelect(
          '''
      SELECT p.id, p.code, p.name, p.base_unit_code,
             p.default_purchase_price_minor,
             l.source_line_id, l.unit_code, l.currency_code,
             l.actual_unit_price_minor, l.line_net_amount_minor,
             l.received_quantity_milli, l.business_date,
             l.effective_at_epoch, l.posting_sequence
      FROM catalog_products p
      LEFT JOIN latest_product_purchase_prices l ON l.product_id = p.id
      WHERE p.id = ? AND p.active = 1
      LIMIT 1;
      ''',
          variables: [Variable.withInt(productId)],
          readsFrom: {db.catalogProducts, db.latestProductPurchasePrices},
        )
        .get();
    if (rows.isEmpty) return null;
    final row = rows.single.data;
    final sourceLineId = row['source_line_id'] as String?;
    return ProductPriceSnapshot(
      productId: row['id'] as int,
      code: row['code'] as String,
      name: row['name'] as String,
      baseUnitCode: row['base_unit_code'] as String,
      defaultPurchasePriceMinor: row['default_purchase_price_minor'] as int?,
      latestActualPurchasePrice: sourceLineId == null
          ? null
          : LatestActualPurchasePrice(
              sourceLineId: sourceLineId,
              unitCode: row['unit_code'] as String,
              currencyCode: row['currency_code'] as String,
              actualUnitPriceMinor: row['actual_unit_price_minor'] as int,
              lineNetAmountMinor: row['line_net_amount_minor'] as int,
              receivedQuantityMilli: row['received_quantity_milli'] as int,
              businessDate: row['business_date'] as int,
              effectiveAtEpoch: row['effective_at_epoch'] as int,
              postingSequence: row['posting_sequence'] as int,
            ),
    );
  }

  Future<List<ProductPriceSnapshot>> searchProducts({
    String query = '',
    int limit = 20,
  }) async {
    _validateLimit(limit);
    final prefix = SearchKey.normalize(query);
    final upper = '$prefix\uFFFF';
    final rows = await db
        .customSelect(
          '''
      WITH candidates AS (
        SELECT id, code, name, normalized_name, base_unit_code,
               default_purchase_price_minor
        FROM catalog_products
        WHERE active = 1 AND normalized_name >= ? AND normalized_name < ?
        UNION
        SELECT id, code, name, normalized_name, base_unit_code,
               default_purchase_price_minor
        FROM catalog_products
        WHERE active = 1 AND code >= ? AND code < ?
      )
      SELECT c.id, c.code, c.name, c.base_unit_code,
             c.default_purchase_price_minor,
             l.source_line_id, l.unit_code, l.currency_code,
             l.actual_unit_price_minor, l.line_net_amount_minor,
             l.received_quantity_milli, l.business_date,
             l.effective_at_epoch, l.posting_sequence
      FROM candidates c
      LEFT JOIN latest_product_purchase_prices l ON l.product_id = c.id
      ORDER BY c.normalized_name ASC, c.id ASC
      LIMIT ?;
      ''',
          variables: [
            Variable.withString(prefix),
            Variable.withString(upper),
            Variable.withString(prefix),
            Variable.withString(upper),
            Variable.withInt(limit),
          ],
          readsFrom: {db.catalogProducts, db.latestProductPurchasePrices},
        )
        .get();
    return rows.map(_productSnapshotFromRow).toList(growable: false);
  }

  Future<StockBalanceSnapshot?> fetchStockBalance({
    required int productId,
    required int locationId,
  }) async {
    final row =
        await (db.select(db.stockBalances)..where(
              (t) =>
                  t.productId.equals(productId) &
                  t.locationId.equals(locationId),
            ))
            .getSingleOrNull();
    if (row == null) return null;
    return StockBalanceSnapshot(
      productId: row.productId,
      locationId: row.locationId,
      quantityMilli: row.quantityMilli,
      carryingCostMinor: row.carryingCostMinor,
      sourceSequence: row.sourceSequence,
    );
  }

  Future<PartyBalanceSnapshot?> fetchPartyBalance(int partyId) async {
    final row = await (db.select(
      db.partyBalances,
    )..where((t) => t.partyId.equals(partyId))).getSingleOrNull();
    if (row == null) return null;
    return PartyBalanceSnapshot(
      partyId: row.partyId,
      receivableMinor: row.receivableMinor,
      payableMinor: row.payableMinor,
      creditMinor: row.creditMinor,
      sourceSequence: row.sourceSequence,
    );
  }

  Future<DocumentHistoryPage> fetchDocumentHistory({
    DocumentHistoryCursor? cursor,
    int limit = 20,
  }) async {
    _validateLimit(limit);
    final variables = <Variable<Object>>[];
    final where = StringBuffer();
    if (cursor != null) {
      where.write(
        'WHERE effective_at_epoch < ? OR '
        '(effective_at_epoch = ? AND posting_sequence < ?) OR '
        '(effective_at_epoch = ? AND posting_sequence = ? AND id < ?)',
      );
      variables.addAll([
        Variable.withInt(cursor.effectiveAtEpoch),
        Variable.withInt(cursor.effectiveAtEpoch),
        Variable.withInt(cursor.postingSequence),
        Variable.withInt(cursor.effectiveAtEpoch),
        Variable.withInt(cursor.postingSequence),
        Variable.withInt(cursor.id),
      ]);
    }
    variables.add(Variable.withInt(limit + 1));
    final rows = await db
        .customSelect(
          '''
      SELECT id, external_id, document_type, business_date,
             effective_at_epoch, posting_sequence, party_id,
             total_minor, status
      FROM document_summaries
      ${where.toString()}
      ORDER BY effective_at_epoch DESC, posting_sequence DESC, id DESC
      LIMIT ?;
      ''',
          variables: variables,
          readsFrom: {db.documentSummaries},
        )
        .get();
    final hasMore = rows.length > limit;
    final pageRows = hasMore ? rows.take(limit).toList() : rows;
    final items = pageRows
        .map((row) {
          final data = row.data;
          return DocumentHistoryEntry(
            id: data['id'] as int,
            externalId: data['external_id'] as String,
            documentType: data['document_type'] as String,
            businessDate: data['business_date'] as int,
            effectiveAtEpoch: data['effective_at_epoch'] as int,
            postingSequence: data['posting_sequence'] as int,
            partyId: data['party_id'] as int?,
            totalMinor: data['total_minor'] as int,
            status: data['status'] as String,
          );
        })
        .toList(growable: false);
    final last = items.isEmpty ? null : items.last;
    return DocumentHistoryPage(
      items: items,
      hasMore: hasMore,
      nextCursor: hasMore && last != null
          ? DocumentHistoryCursor(
              effectiveAtEpoch: last.effectiveAtEpoch,
              postingSequence: last.postingSequence,
              id: last.id,
            )
          : null,
    );
  }

  /// Writes only a posted-price fact and projection.
  ///
  /// A future approved purchase command must call the equivalent operation on
  /// its existing transaction, together with all purchase/stock/ledger writes.
  /// This method is not a purchase-posting API and is kept for backend proof.
  Future<int> recordPostedPurchasePrice({
    required int productId,
    required String sourceOperationId,
    required String sourceLineId,
    required String unitCode,
    required String currencyCode,
    required int actualUnitPriceMinor,
    required int lineNetAmountMinor,
    required int receivedQuantityMilli,
    required int businessDate,
    required int effectiveAtEpoch,
    required int postingSequence,
    required int postedAtEpoch,
  }) async {
    if (actualUnitPriceMinor < 0 || lineNetAmountMinor < 0) {
      throw const ValidationFailure('purchase_price_negative');
    }
    if (receivedQuantityMilli <= 0 || postingSequence < 0) {
      throw const ValidationFailure('purchase_price_quantity_invalid');
    }
    if (unitCode.trim().isEmpty || currencyCode.trim().isEmpty) {
      throw const ValidationFailure('purchase_price_unit_required');
    }

    return db.transaction(() async {
      final product = await (db.select(
        db.catalogProducts,
      )..where((t) => t.id.equals(productId))).getSingleOrNull();
      if (product == null) {
        throw const ValidationFailure('product_not_found');
      }
      final eventId = await db
          .into(db.purchasePriceEvents)
          .insert(
            PurchasePriceEventsCompanion.insert(
              productId: productId,
              sourceOperationId: sourceOperationId,
              sourceLineId: sourceLineId,
              unitCode: unitCode.trim(),
              currencyCode: currencyCode.trim(),
              actualUnitPriceMinor: actualUnitPriceMinor,
              lineNetAmountMinor: lineNetAmountMinor,
              receivedQuantityMilli: receivedQuantityMilli,
              businessDate: businessDate,
              effectiveAtEpoch: effectiveAtEpoch,
              postingSequence: postingSequence,
              postedAtEpoch: postedAtEpoch,
            ),
          );
      await _refreshLatestPurchasePrice(productId);
      return eventId;
    });
  }

  Future<void> reversePostedPurchasePrice(
    String sourceLineId,
    int epoch,
  ) async {
    await db.transaction(() async {
      final event = await (db.select(
        db.purchasePriceEvents,
      )..where((t) => t.sourceLineId.equals(sourceLineId))).getSingleOrNull();
      if (event == null) {
        throw const ValidationFailure('purchase_price_source_not_found');
      }
      if (event.reversedAtEpoch == null) {
        await (db.update(db.purchasePriceEvents)
              ..where((t) => t.id.equals(event.id)))
            .write(PurchasePriceEventsCompanion(reversedAtEpoch: Value(epoch)));
      }
      await _refreshLatestPurchasePrice(event.productId);
    });
  }

  Future<void> _refreshLatestPurchasePrice(int productId) async {
    final event =
        await (db.select(db.purchasePriceEvents)
              ..where(
                (t) =>
                    t.productId.equals(productId) & t.reversedAtEpoch.isNull(),
              )
              ..orderBy([
                (t) => OrderingTerm.desc(t.effectiveAtEpoch),
                (t) => OrderingTerm.desc(t.postingSequence),
                (t) => OrderingTerm.desc(t.id),
              ])
              ..limit(1))
            .getSingleOrNull();
    if (event == null) {
      await (db.delete(
        db.latestProductPurchasePrices,
      )..where((t) => t.productId.equals(productId))).go();
      return;
    }
    await db
        .into(db.latestProductPurchasePrices)
        .insertOnConflictUpdate(
          LatestProductPurchasePricesCompanion.insert(
            productId: Value(productId),
            sourceEventId: event.id,
            sourceLineId: event.sourceLineId,
            unitCode: event.unitCode,
            currencyCode: event.currencyCode,
            actualUnitPriceMinor: event.actualUnitPriceMinor,
            lineNetAmountMinor: event.lineNetAmountMinor,
            receivedQuantityMilli: event.receivedQuantityMilli,
            businessDate: event.businessDate,
            effectiveAtEpoch: event.effectiveAtEpoch,
            postingSequence: event.postingSequence,
          ),
        );
  }

  ProductPriceSnapshot _productSnapshotFromRow(QueryRow row) {
    final data = row.data;
    final sourceLineId = data['source_line_id'] as String?;
    return ProductPriceSnapshot(
      productId: data['id'] as int,
      code: data['code'] as String,
      name: data['name'] as String,
      baseUnitCode: data['base_unit_code'] as String,
      defaultPurchasePriceMinor: data['default_purchase_price_minor'] as int?,
      latestActualPurchasePrice: sourceLineId == null
          ? null
          : LatestActualPurchasePrice(
              sourceLineId: sourceLineId,
              unitCode: data['unit_code'] as String,
              currencyCode: data['currency_code'] as String,
              actualUnitPriceMinor: data['actual_unit_price_minor'] as int,
              lineNetAmountMinor: data['line_net_amount_minor'] as int,
              receivedQuantityMilli: data['received_quantity_milli'] as int,
              businessDate: data['business_date'] as int,
              effectiveAtEpoch: data['effective_at_epoch'] as int,
              postingSequence: data['posting_sequence'] as int,
            ),
    );
  }

  void _validateLimit(int limit) {
    if (limit < 1 || limit > 100) {
      throw const ValidationFailure('page_limit_invalid');
    }
  }
}

