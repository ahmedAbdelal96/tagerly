import 'package:drift/drift.dart';

import '../../core/errors/app_error.dart';
import '../../core/formatting/search_key.dart';
import '../database/app_database.dart';
import 'backend_read_contracts.dart';
import 'backend_write_contracts.dart';

/// Backend repository for master data and policy-independent read/projection
/// access. It intentionally does not expose a live purchase or sale command.
final class BackendReadRepository {
  BackendReadRepository(this.db);

  static const _maxSqliteInteger = 9223372036854775807;

  final AppDatabase db;

  Future<PartySummary?> fetchPartySummary(int partyId) async {
    final row =
        await (db.select(db.catalogParties)
              ..where((t) => t.id.equals(partyId) & t.active.equals(true)))
            .getSingleOrNull();
    if (row == null) return null;
    return PartySummary(
      id: row.id,
      code: row.code,
      name: row.name,
      kind: row.kind,
      phone: row.phone,
      active: row.active,
    );
  }

  Future<PartyDetails?> fetchPartyDetails(int partyId) async {
    final row = await (db.select(
      db.catalogParties,
    )..where((t) => t.id.equals(partyId))).getSingleOrNull();
    if (row == null) return null;
    return PartyDetails(
      party: PartySummary(
        id: row.id,
        code: row.code,
        name: row.name,
        kind: row.kind,
        phone: row.phone,
        active: row.active,
      ),
      address: row.address,
      balance: await fetchPartyBalance(partyId),
    );
  }

  Future<int> createProduct({
    required String code,
    required String name,
    required String baseUnitCode,
    int? defaultPurchasePriceMinor,
    int nowEpoch = 0,
  }) async {
    final normalizedCode = SearchKey.normalize(code);
    final displayCode = code.trim();
    final normalizedName = SearchKey.normalize(name);
    final displayName = name.trim();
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
              code: displayCode,
              name: displayName,
              normalizedName: normalizedName,
              normalizedCode: Value(normalizedCode),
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

  Future<void> addProductUnit({
    required int productId,
    required String unitCode,
    required int conversionNumerator,
    required int conversionDenominator,
  }) async {
    final unit = unitCode.trim();
    if (unit.isEmpty ||
        conversionNumerator <= 0 ||
        conversionDenominator <= 0) {
      throw const ValidationFailure('unit_conversion_invalid');
    }
    if (conversionNumerator > _maxSqliteInteger ||
        conversionDenominator > _maxSqliteInteger) {
      throw const ValidationFailure('unit_conversion_overflow');
    }
    final product = await (db.select(
      db.catalogProducts,
    )..where((t) => t.id.equals(productId))).getSingleOrNull();
    if (product == null) throw const ValidationFailure('product_not_found');
    if (unit == product.baseUnitCode) {
      throw const ValidationFailure('base_unit_already_exists');
    }
    await db
        .into(db.productUnits)
        .insert(
          ProductUnitsCompanion.insert(
            productId: productId,
            unitCode: unit,
            conversionNumerator: conversionNumerator,
            conversionDenominator: conversionDenominator,
          ),
        );
  }

  Future<void> setProductUnitActive({
    required int productId,
    required String unitCode,
    required bool active,
  }) async {
    final product = await (db.select(
      db.catalogProducts,
    )..where((t) => t.id.equals(productId))).getSingleOrNull();
    if (product == null) throw const ValidationFailure('product_not_found');
    if (!active && product.baseUnitCode == unitCode.trim()) {
      throw const ValidationFailure('base_unit_cannot_deactivate');
    }
    final changed =
        await (db.update(db.productUnits)..where(
              (t) =>
                  t.productId.equals(productId) & t.unitCode.equals(unitCode),
            ))
            .write(ProductUnitsCompanion(active: Value(active)));
    if (changed == 0) throw const ValidationFailure('unit_not_found');
  }

  Future<void> setProductActive(int productId, bool active) async {
    final changed =
        await (db.update(db.catalogProducts)
              ..where((t) => t.id.equals(productId)))
            .write(CatalogProductsCompanion(active: Value(active)));
    if (changed == 0) throw const ValidationFailure('product_not_found');
  }

  Future<void> updateProduct({
    required int productId,
    required String code,
    required String name,
    int? defaultPurchasePriceMinor,
  }) async {
    final displayCode = code.trim();
    final displayName = name.trim();
    final normalizedCode = SearchKey.normalize(displayCode);
    final normalizedName = SearchKey.normalize(displayName);
    if (normalizedCode.isEmpty || normalizedName.isEmpty) {
      throw const ValidationFailure('product_identity_required');
    }
    if (defaultPurchasePriceMinor != null && defaultPurchasePriceMinor < 0) {
      throw const ValidationFailure('purchase_price_negative');
    }
    final changed =
        await (db.update(
          db.catalogProducts,
        )..where((t) => t.id.equals(productId))).write(
          CatalogProductsCompanion(
            code: Value(displayCode),
            name: Value(displayName),
            normalizedCode: Value(normalizedCode),
            normalizedName: Value(normalizedName),
            defaultPurchasePriceMinor: Value(defaultPurchasePriceMinor),
          ),
        );
    if (changed == 0) throw const ValidationFailure('product_not_found');
  }

  Future<int> createParty({
    required String code,
    required String name,
    required String kind,
    String? phone,
    String? address,
    int nowEpoch = 0,
  }) async {
    final displayCode = code.trim();
    final displayName = name.trim();
    final normalizedCode = SearchKey.normalize(displayCode);
    final normalizedName = SearchKey.normalize(displayName);
    final normalizedKind = kind.trim().toLowerCase();
    if (normalizedCode.isEmpty || normalizedName.isEmpty) {
      throw const ValidationFailure('party_identity_required');
    }
    if (!{'customer', 'supplier', 'both'}.contains(normalizedKind)) {
      throw const ValidationFailure('party_kind_invalid');
    }
    return db
        .into(db.catalogParties)
        .insert(
          CatalogPartiesCompanion.insert(
            code: displayCode,
            name: displayName,
            normalizedName: normalizedName,
            normalizedCode: Value(normalizedCode),
            kind: normalizedKind,
            phone: Value(_optionalTrim(phone)),
            address: Value(_optionalTrim(address)),
            createdAtEpoch: nowEpoch,
          ),
        );
  }

  Future<void> setPartyActive(int partyId, bool active) async {
    final changed =
        await (db.update(db.catalogParties)..where((t) => t.id.equals(partyId)))
            .write(CatalogPartiesCompanion(active: Value(active)));
    if (changed == 0) throw const ValidationFailure('party_not_found');
  }

  Future<void> updateParty({
    required int partyId,
    required String name,
    String? phone,
    String? address,
  }) async {
    final displayName = name.trim();
    final normalizedName = SearchKey.normalize(displayName);
    if (normalizedName.isEmpty) {
      throw const ValidationFailure('party_identity_required');
    }
    final changed =
        await (db.update(
          db.catalogParties,
        )..where((t) => t.id.equals(partyId))).write(
          CatalogPartiesCompanion(
            name: Value(displayName),
            normalizedName: Value(normalizedName),
            phone: Value(_optionalTrim(phone)),
            address: Value(_optionalTrim(address)),
          ),
        );
    if (changed == 0) throw const ValidationFailure('party_not_found');
  }

  Future<int> createStockLocation({
    required String code,
    required String name,
    bool isDefault = false,
  }) async {
    final displayCode = code.trim();
    final displayName = name.trim();
    if (displayCode.isEmpty || displayName.isEmpty) {
      throw const ValidationFailure('location_identity_required');
    }
    return db.transaction(() async {
      if (isDefault) {
        await (db.update(
          db.catalogStockLocations,
        )).write(const CatalogStockLocationsCompanion(isDefault: Value(false)));
      }
      return db
          .into(db.catalogStockLocations)
          .insert(
            CatalogStockLocationsCompanion.insert(
              code: displayCode,
              name: displayName,
              isDefault: Value(isDefault),
            ),
          );
    });
  }

  Future<StockLocationSummary?> fetchDefaultStockLocation() async {
    final row =
        await (db.select(db.catalogStockLocations)
              ..where((t) => t.isDefault.equals(true) & t.active.equals(true))
              ..limit(1))
            .getSingleOrNull();
    if (row == null) return null;
    return StockLocationSummary(
      id: row.id,
      code: row.code,
      name: row.name,
      isDefault: row.isDefault,
      active: row.active,
    );
  }

  Future<void> setStockLocationActive(int locationId, bool active) async {
    final row = await (db.select(
      db.catalogStockLocations,
    )..where((t) => t.id.equals(locationId))).getSingleOrNull();
    if (row == null) throw const ValidationFailure('location_not_found');
    if (!active && row.isDefault) {
      throw const ValidationFailure('default_location_cannot_deactivate');
    }
    await (db.update(db.catalogStockLocations)
          ..where((t) => t.id.equals(locationId)))
        .write(CatalogStockLocationsCompanion(active: Value(active)));
  }

  Future<int> createPriceList({
    required String code,
    required String name,
    required String kind,
    required String currencyCode,
    int nowEpoch = 0,
  }) async {
    final displayCode = code.trim();
    final displayName = name.trim();
    final currency = currencyCode.trim().toUpperCase();
    if (displayCode.isEmpty || displayName.isEmpty || currency.isEmpty) {
      throw const ValidationFailure('price_list_identity_required');
    }
    return db
        .into(db.priceLists)
        .insert(
          PriceListsCompanion.insert(
            code: displayCode,
            name: displayName,
            kind: kind.trim(),
            currencyCode: currency,
            createdAtEpoch: nowEpoch,
          ),
        );
  }

  Future<void> setPriceListEntry({
    required int priceListId,
    required int productId,
    required String unitCode,
    required int priceMinor,
    int nowEpoch = 0,
  }) async {
    final unit = unitCode.trim();
    if (priceMinor < 0 || unit.isEmpty) {
      throw const ValidationFailure('price_list_value_invalid');
    }
    final priceList =
        await (db.select(db.priceLists)
              ..where((t) => t.id.equals(priceListId) & t.active.equals(true)))
            .getSingleOrNull();
    if (priceList == null) {
      throw const ValidationFailure('price_list_not_found');
    }
    final productUnit =
        await (db.select(db.productUnits)..where(
              (t) =>
                  t.productId.equals(productId) &
                  t.unitCode.equals(unit) &
                  t.active.equals(true),
            ))
            .getSingleOrNull();
    if (productUnit == null) throw const ValidationFailure('unit_not_found');
    await db
        .into(db.priceListEntries)
        .insertOnConflictUpdate(
          PriceListEntriesCompanion.insert(
            priceListId: priceListId,
            productId: productId,
            unitCode: unit,
            priceMinor: priceMinor,
            createdAtEpoch: nowEpoch,
          ),
        );
  }

  Future<void> setPriceListActive(int priceListId, bool active) async {
    final changed =
        await (db.update(db.priceLists)..where((t) => t.id.equals(priceListId)))
            .write(PriceListsCompanion(active: Value(active)));
    if (changed == 0) throw const ValidationFailure('price_list_not_found');
  }

  Future<ProductPriceSnapshot?> fetchProductPriceSnapshot(int productId) async {
    final rows = await db
        .customSelect(
          '''
      SELECT p.id, p.code, p.name, p.base_unit_code,
             p.default_purchase_price_minor,
             l.source_line_id, l.unit_code, l.currency_code,
             l.conversion_numerator, l.conversion_denominator,
             l.base_unit_price_numerator_minor,
             l.base_unit_price_denominator,
             l.actual_unit_price_minor, l.line_net_amount_minor,
             l.received_quantity_milli, l.business_date,
             l.effective_at_epoch, l.posting_sequence,
             COALESCE((SELECT sb.quantity_milli FROM stock_balances sb
               JOIN catalog_stock_locations sl ON sl.id = sb.location_id
               WHERE sb.product_id = p.id AND sl.active = 1 AND sl.is_default = 1
               LIMIT 1), 0) AS available_quantity_milli
      FROM catalog_products p
      LEFT JOIN latest_product_purchase_prices l ON l.product_id = p.id
      WHERE p.id = ? AND p.active = 1
      LIMIT 1;
      ''',
          variables: [Variable.withInt(productId)],
          readsFrom: {
            db.catalogProducts,
            db.latestProductPurchasePrices,
            db.stockBalances,
            db.catalogStockLocations,
          },
        )
        .get();
    if (rows.isEmpty) return null;
    return _productSnapshotFromRow(rows.single);
  }

  /// Quick picker compatibility API: returns only the first bounded page.
  Future<List<ProductPriceSnapshot>> searchProducts({
    String query = '',
    int limit = 20,
  }) async {
    return (await searchProductsPage(query: query, limit: limit)).items;
  }

  Future<ProductSearchPage> searchProductsPage({
    String query = '',
    ProductSearchCursor? cursor,
    int limit = 20,
  }) async {
    _validateLimit(limit);
    final prefix = SearchKey.normalize(query);
    final upper = '$prefix\uFFFF';
    final variables = <Variable<Object>>[
      Variable.withString(prefix),
      Variable.withString(upper),
      Variable.withString(prefix),
      Variable.withString(upper),
    ];
    final cursorWhere = cursor == null
        ? ''
        : 'WHERE c.normalized_name > ? OR '
              '(c.normalized_name = ? AND c.id > ?)';
    if (cursor != null) {
      variables.addAll([
        Variable.withString(cursor.normalizedName),
        Variable.withString(cursor.normalizedName),
        Variable.withInt(cursor.id),
      ]);
    }
    variables.add(Variable.withInt(limit + 1));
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
        WHERE active = 1 AND normalized_code >= ? AND normalized_code < ?
      )
      SELECT c.id, c.code, c.name, c.normalized_name, c.base_unit_code,
             c.default_purchase_price_minor,
             l.source_line_id, l.unit_code, l.currency_code,
             l.conversion_numerator, l.conversion_denominator,
             l.base_unit_price_numerator_minor,
             l.base_unit_price_denominator,
             l.actual_unit_price_minor, l.line_net_amount_minor,
             l.received_quantity_milli, l.business_date,
             l.effective_at_epoch, l.posting_sequence,
             COALESCE((SELECT sb.quantity_milli FROM stock_balances sb
               JOIN catalog_stock_locations sl ON sl.id = sb.location_id
               WHERE sb.product_id = c.id AND sl.active = 1 AND sl.is_default = 1
               LIMIT 1), 0) AS available_quantity_milli
      FROM candidates c
      LEFT JOIN latest_product_purchase_prices l ON l.product_id = c.id
      $cursorWhere
      ORDER BY c.normalized_name ASC, c.id ASC
      LIMIT ?;
      ''',
          variables: variables,
          readsFrom: {
            db.catalogProducts,
            db.latestProductPurchasePrices,
            db.stockBalances,
            db.catalogStockLocations,
          },
        )
        .get();
    final hasMore = rows.length > limit;
    final pageRows = hasMore ? rows.take(limit).toList() : rows;
    final items = pageRows.map(_productSnapshotFromRow).toList(growable: false);
    ProductSearchCursor? nextCursor;
    if (hasMore && pageRows.isNotEmpty) {
      final data = pageRows.last.data;
      nextCursor = ProductSearchCursor(
        normalizedName: data['normalized_name'] as String,
        id: data['id'] as int,
      );
    }
    return ProductSearchPage(
      items: items,
      nextCursor: nextCursor,
      hasMore: hasMore,
    );
  }

  Future<PartySearchPage> searchPartiesPage({
    String query = '',
    PartySearchCursor? cursor,
    String? kind,
    String? balanceFilter,
    int limit = 20,
  }) async {
    _validateLimit(limit);
    if (kind != null && kind != 'customer' && kind != 'supplier') {
      throw ArgumentError.value(kind, 'kind');
    }
    if (balanceFilter != null &&
        balanceFilter != 'outstanding' &&
        balanceFilter != 'zero') {
      throw ArgumentError.value(balanceFilter, 'balanceFilter');
    }
    final prefix = SearchKey.normalize(query);
    final upper = '$prefix\uFFFF';
    final variables = <Variable<Object>>[
      Variable.withString(prefix),
      Variable.withString(upper),
      Variable.withString(prefix),
      Variable.withString(upper),
    ];
    final where = <String>[];
    if (cursor != null) {
      where.add(
        '(c.normalized_name > ? OR '
        '(c.normalized_name = ? AND c.id > ?))',
      );
    }
    if (kind != null) {
      where.add("(c.kind = '$kind' OR c.kind = 'both')");
    }
    if (balanceFilter == 'outstanding') {
      where.add(
        "CASE WHEN c.kind = 'customer' OR c.kind = 'both' "
        'THEN COALESCE(b.receivable_minor, 0) '
        'ELSE COALESCE(b.payable_minor, 0) END > 0',
      );
    } else if (balanceFilter == 'zero') {
      where.add(
        "CASE WHEN c.kind = 'customer' OR c.kind = 'both' "
        'THEN COALESCE(b.receivable_minor, 0) '
        'ELSE COALESCE(b.payable_minor, 0) END = 0',
      );
    }
    final cursorWhere = where.isEmpty ? '' : 'WHERE ${where.join(' AND ')}';
    if (cursor != null) {
      variables.addAll([
        Variable.withString(cursor.normalizedName),
        Variable.withString(cursor.normalizedName),
        Variable.withInt(cursor.id),
      ]);
    }
    variables.add(Variable.withInt(limit + 1));
    final rows = await db
        .customSelect(
          '''
      WITH candidates AS (
        SELECT id, code, name, normalized_name, kind, phone, active
        FROM catalog_parties
        WHERE active = 1 AND normalized_name >= ? AND normalized_name < ?
        UNION
        SELECT id, code, name, normalized_name, kind, phone, active
        FROM catalog_parties
        WHERE active = 1 AND normalized_code >= ? AND normalized_code < ?
      )
      SELECT c.id, c.code, c.name, c.normalized_name, c.kind, c.phone, c.active
      FROM candidates c
      LEFT JOIN party_balances b ON b.party_id = c.id
      $cursorWhere
      ORDER BY c.normalized_name ASC, c.id ASC
      LIMIT ?;
      ''',
          variables: variables,
          readsFrom: {db.catalogParties, db.partyBalances},
        )
        .get();
    final hasMore = rows.length > limit;
    final pageRows = hasMore ? rows.take(limit).toList() : rows;
    final items = pageRows
        .map(
          (row) => PartySummary(
            id: row.data['id'] as int,
            code: row.data['code'] as String,
            name: row.data['name'] as String,
            kind: row.data['kind'] as String,
            phone: row.data['phone'] as String?,
            active: (row.data['active'] as int) == 1,
          ),
        )
        .toList(growable: false);
    final last = pageRows.isEmpty ? null : pageRows.last.data;
    return PartySearchPage(
      items: items,
      hasMore: hasMore,
      nextCursor: hasMore && last != null
          ? PartySearchCursor(
              normalizedName: last['normalized_name'] as String,
              id: last['id'] as int,
            )
          : null,
    );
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

  Future<ProductDetails?> fetchProductDetails(int productId) async {
    final row = await (db.select(
      db.catalogProducts,
    )..where((t) => t.id.equals(productId))).getSingleOrNull();
    if (row == null) return null;
    final snapshot = await fetchProductPriceSnapshot(productId);
    if (snapshot == null) return null;
    final units =
        await (db.select(db.productUnits)
              ..where((t) => t.productId.equals(productId))
              ..orderBy([(t) => OrderingTerm.asc(t.unitCode)]))
            .get();
    final tiers = await db
        .customSelect(
          '''
      SELECT e.price_list_id, p.name, p.kind, e.unit_code,
             e.price_minor, e.active
      FROM price_list_entries e
      JOIN price_lists p ON p.id = e.price_list_id
      WHERE e.product_id = ?
      ORDER BY p.name ASC, e.unit_code ASC;
      ''',
          variables: [Variable.withInt(productId)],
          readsFrom: {db.priceListEntries, db.priceLists},
        )
        .get();
    final movements = await db
        .customSelect(
          '''
      SELECT d.document_type, d.external_id, d.business_date,
             m.quantity_delta_milli, m.carrying_value_delta_minor
      FROM inventory_movements m
      JOIN financial_documents d ON d.id = m.document_id
      WHERE m.product_id = ?
      ORDER BY m.id DESC
      LIMIT 20;
      ''',
          variables: [Variable.withInt(productId)],
          readsFrom: {db.inventoryMovements, db.financialDocuments},
        )
        .get();
    return ProductDetails(
      product: snapshot,
      active: row.active,
      defaultPurchasePriceMinor: row.defaultPurchasePriceMinor,
      units: [
        for (final unit in units)
          ProductUnitSummary(
            unitCode: unit.unitCode,
            conversionNumerator: unit.conversionNumerator,
            conversionDenominator: unit.conversionDenominator,
            isBase: unit.isBase,
            active: unit.active,
          ),
      ],
      priceTiers: [
        for (final tier in tiers)
          ProductPriceTierSummary(
            priceListId: tier.data['price_list_id'] as int,
            priceListName: tier.data['name'] as String,
            priceListKind: tier.data['kind'] as String,
            unitCode: tier.data['unit_code'] as String,
            priceMinor: tier.data['price_minor'] as int,
            active: (tier.data['active'] as int) == 1,
          ),
      ],
      movements: [
        for (final movement in movements)
          ProductMovementSummary(
            documentType: movement.data['document_type'] as String,
            externalId: movement.data['external_id'] as String,
            businessDate: movement.data['business_date'] as int,
            quantityDeltaMilli: movement.data['quantity_delta_milli'] as int,
            carryingValueDeltaMinor:
                movement.data['carrying_value_delta_minor'] as int,
          ),
      ],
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
      supplierAdvanceMinor: row.supplierAdvanceMinor,
      sourceSequence: row.sourceSequence,
    );
  }

  Future<DocumentHistoryPage> fetchDocumentHistory({
    DocumentHistoryCursor? cursor,
    String? documentType,
    int? partyId,
    String query = '',
    int? fromBusinessDate,
    int? toBusinessDateInclusive,
    int limit = 20,
  }) async {
    _validateLimit(limit);
    if (fromBusinessDate != null &&
        toBusinessDateInclusive != null &&
        fromBusinessDate > toBusinessDateInclusive) {
      throw const ValidationFailure('history_range_invalid');
    }
    final conditions = <String>[];
    final variables = <Variable<Object>>[];
    if (cursor != null) {
      conditions.add(
        '(d.effective_at_epoch, d.posting_sequence, d.id) < (?, ?, ?)',
      );
      variables.addAll([
        Variable.withInt(cursor.effectiveAtEpoch),
        Variable.withInt(cursor.postingSequence),
        Variable.withInt(cursor.id),
      ]);
    }
    if (documentType != null) {
      conditions.add('d.document_type = ?');
      variables.add(Variable.withString(documentType));
    }
    if (partyId != null) {
      conditions.add('d.party_id = ?');
      variables.add(Variable.withInt(partyId));
    }
    if (fromBusinessDate != null) {
      conditions.add('d.business_date >= ?');
      variables.add(Variable.withInt(fromBusinessDate));
    }
    if (toBusinessDateInclusive != null) {
      conditions.add('d.business_date <= ?');
      variables.add(Variable.withInt(toBusinessDateInclusive));
    }
    final normalizedQuery = SearchKey.normalize(query);
    if (normalizedQuery.isNotEmpty) {
      final pattern = '%$normalizedQuery%';
      conditions.add(
        '(LOWER(d.external_id) LIKE ? OR p.normalized_name LIKE ? OR '
        'p.normalized_code LIKE ?)',
      );
      variables.addAll([
        Variable.withString('%${query.trim().toLowerCase()}%'),
        Variable.withString(pattern),
        Variable.withString(pattern),
      ]);
    }
    variables.add(Variable.withInt(limit + 1));
    final rows = await db
        .customSelect(
          '''
      SELECT d.id, d.external_id, d.document_type, d.business_date,
             d.effective_at_epoch, d.posting_sequence, d.party_id,
             d.total_minor, d.status
      FROM document_summaries d
      LEFT JOIN catalog_parties p ON p.id = d.party_id
      ${conditions.isEmpty ? '' : 'WHERE ${conditions.join(' AND ')}'}
      ORDER BY d.effective_at_epoch DESC, d.posting_sequence DESC, d.id DESC
      LIMIT ?;
      ''',
          variables: variables,
          readsFrom: {db.documentSummaries, db.catalogParties},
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

  /// Writes multiple posted price facts under one operation receipt.
  /// This is an adapter for backend proof and later command integration, not a
  /// public purchase-posting workflow.
  Future<PostedPurchasePriceResult> recordPostedPurchasePriceBatch({
    required String operationId,
    required String payloadHash,
    required List<PostedPurchasePriceLine> lines,
    int createdAtEpoch = 0,
  }) async {
    final normalizedOperationId = operationId.trim();
    if (normalizedOperationId.isEmpty || payloadHash.isEmpty || lines.isEmpty) {
      throw const ValidationFailure('operation_identity_required');
    }
    final sourceLines = lines.map((line) => line.sourceLineId.trim()).toList();
    if (sourceLines.any((line) => line.isEmpty) ||
        sourceLines.toSet().length != sourceLines.length) {
      throw const ValidationFailure('purchase_price_source_line_invalid');
    }

    return db.transaction(() async {
      final existing =
          await (db.select(db.operationReceipts)
                ..where((t) => t.operationId.equals(normalizedOperationId)))
              .getSingleOrNull();
      if (existing != null) {
        if (existing.payloadHash != payloadHash) {
          throw IdempotencyConflictFailure(normalizedOperationId);
        }
        final existingEvents =
            await (db.select(db.purchasePriceEvents)
                  ..where(
                    (t) => t.sourceOperationId.equals(normalizedOperationId),
                  )
                  ..orderBy([(t) => OrderingTerm.asc(t.id)]))
                .get();
        return PostedPurchasePriceResult(
          operationId: normalizedOperationId,
          eventIds: existingEvents
              .map((event) => event.id)
              .toList(growable: false),
          wasExisting: true,
        );
      }

      final productIds = lines.map((line) => line.productId).toSet().toList();
      final placeholders = List.filled(productIds.length, '?').join(', ');
      final unitRows = await db
          .customSelect(
            '''
        SELECT u.product_id, u.unit_code, u.conversion_numerator,
               u.conversion_denominator
        FROM product_units u
        JOIN catalog_products p ON p.id = u.product_id
        WHERE u.active = 1 AND p.active = 1 AND u.product_id IN ($placeholders);
        ''',
            variables: productIds.map(Variable.withInt).toList(),
            readsFrom: {db.productUnits, db.catalogProducts},
          )
          .get();
      final unitMap = <String, (int, int)>{};
      for (final row in unitRows) {
        unitMap['${row.data['product_id']}:${row.data['unit_code']}'] = (
          row.data['conversion_numerator'] as int,
          row.data['conversion_denominator'] as int,
        );
      }

      await db
          .into(db.operationReceipts)
          .insert(
            OperationReceiptsCompanion.insert(
              operationId: normalizedOperationId,
              payloadHash: payloadHash,
              resultCode: 'posted_purchase_price_batch',
              resultCount: lines.length,
              status: 'pending',
              createdAtEpoch: createdAtEpoch,
            ),
          );

      final eventIds = <int>[];
      for (final line in lines) {
        _validatePostedPriceLine(line);
        final conversion = unitMap['${line.productId}:${line.unitCode.trim()}'];
        if (conversion == null) throw const ValidationFailure('unit_not_found');
        final basePrice = _baseUnitPrice(
          line.actualUnitPriceMinor,
          conversion.$1,
          conversion.$2,
        );
        final eventId = await db
            .into(db.purchasePriceEvents)
            .insert(
              PurchasePriceEventsCompanion.insert(
                productId: line.productId,
                sourceOperationId: normalizedOperationId,
                sourceLineId: line.sourceLineId.trim(),
                unitCode: line.unitCode.trim(),
                currencyCode: line.currencyCode.trim().toUpperCase(),
                conversionNumerator: Value(conversion.$1),
                conversionDenominator: Value(conversion.$2),
                baseUnitPriceNumeratorMinor: Value(basePrice.numeratorMinor),
                baseUnitPriceDenominator: Value(basePrice.denominator),
                actualUnitPriceMinor: line.actualUnitPriceMinor,
                lineNetAmountMinor: line.lineNetAmountMinor,
                receivedQuantityMilli: line.receivedQuantityMilli,
                businessDate: line.businessDate,
                effectiveAtEpoch: line.effectiveAtEpoch,
                postingSequence: line.postingSequence,
                postedAtEpoch: line.postedAtEpoch,
                isCommercial: Value(line.isCommercial),
              ),
            );
        eventIds.add(eventId);
      }
      for (final productId in lines.map((line) => line.productId).toSet()) {
        await _refreshLatestPurchasePrice(productId);
      }
      await (db.update(
        db.operationReceipts,
      )..where((t) => t.operationId.equals(normalizedOperationId))).write(
        OperationReceiptsCompanion(
          status: const Value('committed'),
          committedAtEpoch: Value(createdAtEpoch),
        ),
      );
      return PostedPurchasePriceResult(
        operationId: normalizedOperationId,
        eventIds: eventIds,
        wasExisting: false,
      );
    });
  }

  /// Backward-compatible single-line adapter. New callers should use the
  /// batch method so one operation receipt represents the whole action.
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
    bool isCommercial = true,
  }) async {
    final line = PostedPurchasePriceLine(
      productId: productId,
      sourceLineId: sourceLineId,
      unitCode: unitCode,
      currencyCode: currencyCode,
      actualUnitPriceMinor: actualUnitPriceMinor,
      lineNetAmountMinor: lineNetAmountMinor,
      receivedQuantityMilli: receivedQuantityMilli,
      businessDate: businessDate,
      effectiveAtEpoch: effectiveAtEpoch,
      postingSequence: postingSequence,
      postedAtEpoch: postedAtEpoch,
      isCommercial: isCommercial,
    );
    final result = await recordPostedPurchasePriceBatch(
      operationId: sourceOperationId,
      payloadHash: _linePayload(line),
      lines: [line],
      createdAtEpoch: postedAtEpoch,
    );
    return result.eventIds.single;
  }

  Future<void> reversePostedPurchasePrice(
    String sourceLineId,
    int epoch, {
    String reason = 'reversed',
  }) async {
    if (epoch < 0) throw const ValidationFailure('reversal_time_invalid');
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
        await db
            .into(db.purchasePriceReversals)
            .insert(
              PurchasePriceReversalsCompanion.insert(
                sourceEventId: event.id,
                reversedAtEpoch: epoch,
                reason: Value(reason),
              ),
            );
      }
      await _refreshLatestPurchasePrice(event.productId);
    });
  }

  /// Rebuilds selected latest-price projection rows from canonical facts.
  ///
  /// The caller supplies a bounded repair scope; normal screens must not call
  /// this with an unbounded history scan.
  Future<void> rebuildLatestPurchasePriceProjectionForProducts(
    Iterable<int> productIds,
  ) async {
    final ids = productIds.toSet();
    if (ids.isEmpty) return;
    await db.transaction(() async {
      for (final productId in ids) {
        await _refreshLatestPurchasePrice(productId);
      }
    });
  }

  /// Refreshes one latest-price projection row inside an existing caller
  /// transaction. Posting commands use this instead of duplicating the
  /// ordering/reversal rule.
  Future<void> refreshLatestPurchasePriceProjection(int productId) async {
    await _refreshLatestPurchasePrice(productId);
  }

  Future<void> _refreshLatestPurchasePrice(int productId) async {
    final event =
        await (db.select(db.purchasePriceEvents)
              ..where(
                (t) =>
                    t.productId.equals(productId) &
                    t.reversedAtEpoch.isNull() &
                    t.isCommercial.equals(true) &
                    t.actualUnitPriceMinor.isBiggerThanValue(0),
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
            conversionNumerator: Value(event.conversionNumerator),
            conversionDenominator: Value(event.conversionDenominator),
            baseUnitPriceNumeratorMinor: Value(
              event.baseUnitPriceNumeratorMinor,
            ),
            baseUnitPriceDenominator: Value(event.baseUnitPriceDenominator),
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
      purchasePriceMinor: sourceLineId == null
          ? data['default_purchase_price_minor'] as int?
          : data['actual_unit_price_minor'] as int,
      purchasePriceUnitCode: sourceLineId == null
          ? data['base_unit_code'] as String
          : data['unit_code'] as String,
      availableQuantityMilli: (data['available_quantity_milli'] as int?) ?? 0,
    );
  }

  static void _validatePostedPriceLine(PostedPurchasePriceLine line) {
    if (line.actualUnitPriceMinor < 0 || line.lineNetAmountMinor < 0) {
      throw const ValidationFailure('purchase_price_negative');
    }
    if (line.actualUnitPriceMinor > _maxSqliteInteger ||
        line.lineNetAmountMinor > _maxSqliteInteger ||
        line.receivedQuantityMilli > _maxSqliteInteger) {
      throw const ValidationFailure('purchase_price_overflow');
    }
    if (line.receivedQuantityMilli <= 0 || line.postingSequence < 0) {
      throw const ValidationFailure('purchase_price_quantity_invalid');
    }
    if (line.isCommercial && line.actualUnitPriceMinor == 0) {
      throw const ValidationFailure('purchase_price_commercial_cost_invalid');
    }
    if (line.unitCode.trim().isEmpty || line.currencyCode.trim().isEmpty) {
      throw const ValidationFailure('purchase_price_unit_required');
    }
  }

  static BaseUnitPrice _baseUnitPrice(
    int actualUnitPriceMinor,
    int conversionNumerator,
    int conversionDenominator,
  ) {
    final numerator =
        BigInt.from(actualUnitPriceMinor) * BigInt.from(conversionDenominator);
    final denominator = BigInt.from(conversionNumerator);
    if (numerator > BigInt.from(_maxSqliteInteger) ||
        denominator > BigInt.from(_maxSqliteInteger)) {
      throw const ValidationFailure('purchase_price_overflow');
    }
    return BaseUnitPrice(
      numeratorMinor: numerator.toInt(),
      denominator: denominator.toInt(),
    );
  }

  static String _linePayload(PostedPurchasePriceLine line) {
    return [
      line.productId,
      line.sourceLineId.trim(),
      line.unitCode.trim(),
      line.currencyCode.trim().toUpperCase(),
      line.actualUnitPriceMinor,
      line.lineNetAmountMinor,
      line.receivedQuantityMilli,
      line.businessDate,
      line.effectiveAtEpoch,
      line.postingSequence,
      line.postedAtEpoch,
      line.isCommercial,
    ].join('|');
  }

  static String? _optionalTrim(String? value) {
    final trimmed = value?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }

  void _validateLimit(int limit) {
    if (limit < 1 || limit > 100) {
      throw const ValidationFailure('page_limit_invalid');
    }
  }
}
