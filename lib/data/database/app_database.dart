import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite;

import '../../core/errors/app_error.dart';
import 'database_health.dart';

part 'app_database.g.dart';

/// Product master data for the production database foundation.
@TableIndex(
  name: 'idx_catalog_products_search',
  columns: {#normalizedName, #id},
)
@TableIndex(
  name: 'idx_catalog_products_code_search',
  columns: {#normalizedCode, #id},
)
class CatalogProducts extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get code => text().unique()();
  TextColumn get name => text()();
  TextColumn get normalizedName => text()();
  TextColumn get normalizedCode => text().withDefault(const Constant(''))();
  TextColumn get baseUnitCode => text()();
  IntColumn get defaultPurchasePriceMinor => integer().nullable()();
  BoolColumn get active => boolean().withDefault(const Constant(true))();
  IntColumn get createdAtEpoch => integer()();

  @override
  List<String> get customConstraints => [
    'CHECK (default_purchase_price_minor IS NULL OR default_purchase_price_minor >= 0)',
    'CHECK (length(trim(code)) > 0)',
    'CHECK (length(trim(name)) > 0)',
    'CHECK (length(trim(base_unit_code)) > 0)',
  ];
}

/// Exact product-unit conversions. The base unit is numerator/denominator 1/1.
class ProductUnits extends Table {
  IntColumn get productId => integer().references(CatalogProducts, #id)();
  TextColumn get unitCode => text()();
  IntColumn get conversionNumerator => integer()();
  IntColumn get conversionDenominator => integer()();
  BoolColumn get isBase => boolean().withDefault(const Constant(false))();
  BoolColumn get active => boolean().withDefault(const Constant(true))();

  @override
  List<String> get customConstraints => [
    'CHECK (conversion_numerator > 0)',
    'CHECK (conversion_denominator > 0)',
    'CHECK (is_base = 0 OR (conversion_numerator = 1 AND conversion_denominator = 1))',
    'CHECK (length(trim(unit_code)) > 0)',
  ];

  @override
  Set<Column> get primaryKey => {productId, unitCode};
}

/// Party master data. Financial effects are stored in immutable entries later.
@TableIndex(name: 'idx_catalog_parties_search', columns: {#normalizedName, #id})
@TableIndex(
  name: 'idx_catalog_parties_code_search',
  columns: {#normalizedCode, #id},
)
class CatalogParties extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get code => text().unique()();
  TextColumn get name => text()();
  TextColumn get normalizedName => text()();
  TextColumn get normalizedCode => text().withDefault(const Constant(''))();
  TextColumn get kind => text()();
  TextColumn get phone => text().nullable()();
  TextColumn get address => text().nullable()();
  BoolColumn get active => boolean().withDefault(const Constant(true))();
  IntColumn get createdAtEpoch => integer()();

  @override
  List<String> get customConstraints => [
    "CHECK (kind IN ('customer', 'supplier', 'both'))",
    'CHECK (length(trim(code)) > 0)',
    'CHECK (length(trim(name)) > 0)',
  ];
}

/// Stock locations are data even though V1 starts with one default vehicle.
class CatalogStockLocations extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get code => text().unique()();
  TextColumn get name => text()();
  BoolColumn get isDefault => boolean().withDefault(const Constant(false))();
  BoolColumn get active => boolean().withDefault(const Constant(true))();

  @override
  List<String> get customConstraints => [
    'CHECK (length(trim(code)) > 0)',
    'CHECK (length(trim(name)) > 0)',
  ];
}

/// Rebuildable current stock projection. It is not a source of posted history.
class StockBalances extends Table {
  IntColumn get productId => integer().references(CatalogProducts, #id)();
  IntColumn get locationId =>
      integer().references(CatalogStockLocations, #id)();
  IntColumn get quantityMilli => integer()();
  IntColumn get carryingCostMinor => integer()();
  IntColumn get sourceSequence => integer()();

  @override
  Set<Column> get primaryKey => {productId, locationId};

  @override
  List<String> get customConstraints => [
    'CHECK (quantity_milli >= 0)',
    'CHECK (carrying_cost_minor >= 0)',
  ];
}

/// Rebuildable party balance projection for future account screens.
class PartyBalances extends Table {
  IntColumn get partyId => integer().references(CatalogParties, #id)();
  IntColumn get receivableMinor => integer().withDefault(const Constant(0))();
  IntColumn get payableMinor => integer().withDefault(const Constant(0))();
  IntColumn get creditMinor => integer().withDefault(const Constant(0))();
  IntColumn get supplierAdvanceMinor =>
      integer().withDefault(const Constant(0))();
  IntColumn get sourceSequence => integer()();

  @override
  Set<Column> get primaryKey => {partyId};

  @override
  List<String> get customConstraints => [
    'CHECK (receivable_minor >= 0)',
    'CHECK (payable_minor >= 0)',
    'CHECK (credit_minor >= 0)',
    'CHECK (supplier_advance_minor >= 0)',
  ];
}

/// Small document read projection for history pages. It is not a posting API.
@TableIndex(
  name: 'idx_document_history_order',
  columns: {#effectiveAtEpoch, #postingSequence, #id},
)
@TableIndex(
  name: 'idx_document_party_history',
  columns: {#partyId, #effectiveAtEpoch, #postingSequence, #id},
)
class DocumentSummaries extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get externalId => text().unique()();
  TextColumn get documentType => text()();
  IntColumn get businessDate => integer()();
  IntColumn get effectiveAtEpoch => integer()();
  IntColumn get postingSequence => integer()();
  IntColumn get partyId =>
      integer().nullable().references(CatalogParties, #id)();
  IntColumn get totalMinor => integer()();
  TextColumn get status => text()();
}

/// Immutable posted purchase-price fact used to maintain the latest-price projection.
/// This table is a source-price contract only; a future purchase command must write
/// it in the same transaction as stock, document and ledger facts.
@TableIndex(
  name: 'idx_purchase_price_product_order',
  columns: {#productId, #effectiveAtEpoch, #postingSequence, #id},
)
class PurchasePriceEvents extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get productId => integer().references(CatalogProducts, #id)();
  TextColumn get sourceOperationId =>
      text().references(OperationReceipts, #operationId)();
  TextColumn get sourceLineId => text().unique()();
  TextColumn get unitCode => text()();
  TextColumn get currencyCode => text()();
  IntColumn get conversionNumerator =>
      integer().withDefault(const Constant(1))();
  IntColumn get conversionDenominator =>
      integer().withDefault(const Constant(1))();
  IntColumn get baseUnitPriceNumeratorMinor =>
      integer().withDefault(const Constant(0))();
  IntColumn get baseUnitPriceDenominator =>
      integer().withDefault(const Constant(1))();
  BoolColumn get isCommercial => boolean().withDefault(const Constant(true))();
  IntColumn get actualUnitPriceMinor => integer()();
  IntColumn get lineNetAmountMinor => integer()();
  IntColumn get receivedQuantityMilli => integer()();
  IntColumn get businessDate => integer()();
  IntColumn get effectiveAtEpoch => integer()();
  IntColumn get postingSequence => integer()();
  IntColumn get postedAtEpoch => integer()();
  IntColumn get reversedAtEpoch => integer().nullable()();

  @override
  List<String> get customConstraints => [
    'FOREIGN KEY (product_id, unit_code) REFERENCES product_units(product_id, unit_code)',
    'CHECK (actual_unit_price_minor >= 0)',
    'CHECK (line_net_amount_minor >= 0)',
    'CHECK (received_quantity_milli > 0)',
    'CHECK (conversion_numerator > 0)',
    'CHECK (conversion_denominator > 0)',
    'CHECK (base_unit_price_numerator_minor >= 0)',
    'CHECK (base_unit_price_denominator > 0)',
    'CHECK (posting_sequence >= 0)',
  ];
}

/// Rebuildable latest actual purchase-price projection, one row per product.
class LatestProductPurchasePrices extends Table {
  IntColumn get productId => integer().references(CatalogProducts, #id)();
  IntColumn get sourceEventId =>
      integer().unique().references(PurchasePriceEvents, #id)();
  TextColumn get sourceLineId => text()();
  TextColumn get unitCode => text()();
  TextColumn get currencyCode => text()();
  IntColumn get conversionNumerator =>
      integer().withDefault(const Constant(1))();
  IntColumn get conversionDenominator =>
      integer().withDefault(const Constant(1))();
  IntColumn get baseUnitPriceNumeratorMinor =>
      integer().withDefault(const Constant(0))();
  IntColumn get baseUnitPriceDenominator =>
      integer().withDefault(const Constant(1))();
  BoolColumn get isCommercial => boolean().withDefault(const Constant(true))();
  IntColumn get actualUnitPriceMinor => integer()();
  IntColumn get lineNetAmountMinor => integer()();
  IntColumn get receivedQuantityMilli => integer()();
  IntColumn get businessDate => integer()();
  IntColumn get effectiveAtEpoch => integer()();
  IntColumn get postingSequence => integer()();

  @override
  List<String> get customConstraints => [
    'CHECK (actual_unit_price_minor >= 0)',
    'CHECK (line_net_amount_minor >= 0)',
    'CHECK (received_quantity_milli > 0)',
    'CHECK (conversion_numerator > 0)',
    'CHECK (conversion_denominator > 0)',
    'CHECK (base_unit_price_numerator_minor >= 0)',
    'CHECK (base_unit_price_denominator > 0)',
    'CHECK (posting_sequence >= 0)',
  ];

  @override
  Set<Column> get primaryKey => {productId};
}

/// One durable operation receipt owns idempotency for a whole user command.
/// Purchase price lines reference this receipt but never make it line-unique.
class OperationReceipts extends Table {
  TextColumn get operationId => text()();
  TextColumn get payloadHash => text()();
  TextColumn get resultCode => text()();
  IntColumn get resultCount => integer()();
  TextColumn get status => text()();
  IntColumn get createdAtEpoch => integer()();
  IntColumn get committedAtEpoch => integer().nullable()();
  IntColumn get resultDocumentId => integer().nullable()();

  @override
  Set<Column> get primaryKey => {operationId};

  @override
  List<String> get customConstraints => [
    "CHECK (status IN ('pending', 'committed'))",
    'CHECK (result_count >= 0)',
  ];
}

/// Immutable header for a posted financial operation.
///
/// Purchase lines, stock movements, sub-ledger entries, cash entries and the
/// balanced journal all point back to this one document. Keeping the header
/// separate from [DocumentSummaries] makes the latter a disposable read
/// projection rather than a second source of truth.
@TableIndex(
  name: 'idx_financial_documents_history',
  columns: {#effectiveAtEpoch, #postingSequence, #id},
)
@TableIndex(
  name: 'idx_financial_documents_supplier_history',
  columns: {#supplierId, #effectiveAtEpoch, #postingSequence, #id},
)
class FinancialDocuments extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get externalId => text().unique()();
  TextColumn get operationId =>
      text().unique().references(OperationReceipts, #operationId)();
  TextColumn get documentType => text()();
  IntColumn get supplierId =>
      integer().nullable().references(CatalogParties, #id)();
  IntColumn get locationId =>
      integer().nullable().references(CatalogStockLocations, #id)();
  TextColumn get cashboxCode => text().nullable()();
  TextColumn get currencyCode => text()();
  IntColumn get businessDate => integer()();
  IntColumn get effectiveAtEpoch => integer()();
  IntColumn get postingSequence => integer()();
  IntColumn get grossTotalMinor => integer()();
  IntColumn get discountTotalMinor => integer()();
  IntColumn get netTotalMinor => integer()();
  IntColumn get paidTotalMinor => integer()();
  IntColumn get createdAtEpoch => integer()();
  IntColumn get postedAtEpoch => integer()();

  @override
  List<String> get customConstraints => [
    "CHECK (document_type IN ('purchase', 'supplier_payment', 'cash_funding'))",
    'CHECK (gross_total_minor >= 0)',
    'CHECK (discount_total_minor >= 0)',
    'CHECK (net_total_minor >= 0)',
    'CHECK (paid_total_minor >= 0)',
    'CHECK (discount_total_minor <= gross_total_minor)',
    "CHECK ((document_type = 'purchase' AND net_total_minor = gross_total_minor - discount_total_minor) OR (document_type <> 'purchase' AND gross_total_minor = 0 AND discount_total_minor = 0 AND net_total_minor = paid_total_minor))",
    'CHECK (paid_total_minor <= net_total_minor)',
    'CHECK (posting_sequence > 0)',
  ];
}

/// Historical purchase line facts, including the entered unit and bonus.
@TableIndex(name: 'idx_purchase_lines_product', columns: {#productId, #id})
class PurchaseLines extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get documentId => integer().references(FinancialDocuments, #id)();
  IntColumn get lineNumber => integer()();
  TextColumn get sourceLineId => text().unique()();
  IntColumn get productId => integer().references(CatalogProducts, #id)();
  TextColumn get unitCode => text()();
  IntColumn get conversionNumerator => integer()();
  IntColumn get conversionDenominator => integer()();
  IntColumn get quantityMilli => integer()();
  IntColumn get bonusQuantityMilli => integer()();
  IntColumn get baseQuantityMilli => integer()();
  IntColumn get unitPriceMinor => integer()();
  IntColumn get grossAmountMinor => integer()();
  IntColumn get discountMinor => integer()();
  IntColumn get netAmountMinor => integer()();
  TextColumn get currencyCode => text()();

  @override
  List<String> get customConstraints => [
    'UNIQUE (document_id, line_number)',
    'CHECK (line_number > 0)',
    'CHECK (quantity_milli > 0)',
    'CHECK (bonus_quantity_milli >= 0)',
    'CHECK (base_quantity_milli > 0)',
    'CHECK (unit_price_minor > 0)',
    'CHECK (gross_amount_minor >= 0)',
    'CHECK (discount_minor >= 0)',
    'CHECK (net_amount_minor = gross_amount_minor - discount_minor)',
    'CHECK (conversion_numerator > 0)',
    'CHECK (conversion_denominator > 0)',
  ];
}

/// Immutable inventory delta; value is the exact acquisition/carrying delta.
@TableIndex(
  name: 'idx_inventory_movements_product_location',
  columns: {#productId, #locationId, #id},
)
class InventoryMovements extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get documentId => integer().references(FinancialDocuments, #id)();
  IntColumn get purchaseLineId =>
      integer().nullable().references(PurchaseLines, #id)();
  TextColumn get sourceLineId => text().nullable().unique()();
  IntColumn get productId => integer().references(CatalogProducts, #id)();
  IntColumn get locationId =>
      integer().references(CatalogStockLocations, #id)();
  IntColumn get quantityDeltaMilli => integer()();
  IntColumn get carryingValueDeltaMinor => integer()();
  IntColumn get createdAtEpoch => integer()();

  @override
  List<String> get customConstraints => [
    'CHECK (quantity_delta_milli != 0)',
    'CHECK (carrying_value_delta_minor >= 0)',
  ];
}

/// Immutable supplier sub-ledger delta. Positive payable is owed to supplier;
/// positive advance is money held with the supplier.
@TableIndex(
  name: 'idx_supplier_entries_party_history',
  columns: {#partyId, #id},
)
class SupplierEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get documentId => integer().references(FinancialDocuments, #id)();
  IntColumn get partyId => integer().references(CatalogParties, #id)();
  IntColumn get payableDeltaMinor => integer()();
  IntColumn get advanceDeltaMinor => integer()();
  TextColumn get entryKind => text()();
  IntColumn get createdAtEpoch => integer()();

  @override
  List<String> get customConstraints => [
    'CHECK (payable_delta_minor != 0 OR advance_delta_minor != 0)',
    'CHECK (advance_delta_minor >= 0 OR entry_kind = \'supplier_payment\')',
  ];
}

/// Immutable cash movement for the default cashbox in this slice.
@TableIndex(
  name: 'idx_cash_entries_cashbox_history',
  columns: {#cashboxCode, #id},
)
class CashEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get documentId => integer().references(FinancialDocuments, #id)();
  TextColumn get cashboxCode => text()();
  IntColumn get deltaMinor => integer()();
  TextColumn get entryKind => text()();
  IntColumn get createdAtEpoch => integer()();

  @override
  List<String> get customConstraints => ['CHECK (delta_minor != 0)'];
}

/// Current cash projection; no history is derived by summing this table.
class CashBalances extends Table {
  TextColumn get cashboxCode => text()();
  IntColumn get balanceMinor => integer()();
  IntColumn get sourceSequence => integer()();

  @override
  Set<Column> get primaryKey => {cashboxCode};

  @override
  List<String> get customConstraints => ['CHECK (balance_minor >= 0)'];
}

/// One internally balanced journal posting per financial document.
class JournalEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get documentId =>
      integer().unique().references(FinancialDocuments, #id)();
  IntColumn get totalDebitMinor => integer()();
  IntColumn get totalCreditMinor => integer()();
  IntColumn get createdAtEpoch => integer()();

  @override
  List<String> get customConstraints => [
    'CHECK (total_debit_minor > 0)',
    'CHECK (total_debit_minor = total_credit_minor)',
  ];
}

class JournalLines extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get journalEntryId => integer().references(JournalEntries, #id)();
  IntColumn get lineNumber => integer()();
  TextColumn get accountRole => text()();
  IntColumn get partyId =>
      integer().nullable().references(CatalogParties, #id)();
  IntColumn get debitMinor => integer()();
  IntColumn get creditMinor => integer()();

  @override
  List<String> get customConstraints => [
    'UNIQUE (journal_entry_id, line_number)',
    "CHECK (account_role IN ('inventory', 'supplier_payable', 'supplier_advance', 'cash', 'owner_capital', 'borrowing'))",
    'CHECK (debit_minor >= 0)',
    'CHECK (credit_minor >= 0)',
    'CHECK ((debit_minor = 0) != (credit_minor = 0))',
  ];
}

/// Mutable lifecycle audit for an immutable price fact reversal.
class PurchasePriceReversals extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get sourceEventId =>
      integer().references(PurchasePriceEvents, #id)();
  IntColumn get reversedAtEpoch => integer()();
  TextColumn get reason => text().withDefault(const Constant(''))();

  @override
  List<String> get customConstraints => ['UNIQUE (source_event_id)'];
}

/// Configurable wholesale/semi-wholesale/retail price lists.
class PriceLists extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get code => text().unique()();
  TextColumn get name => text()();
  TextColumn get kind => text()();
  TextColumn get currencyCode => text()();
  BoolColumn get active => boolean().withDefault(const Constant(true))();
  IntColumn get createdAtEpoch => integer()();
}

class PriceListEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get priceListId => integer().references(PriceLists, #id)();
  IntColumn get productId => integer().references(CatalogProducts, #id)();
  TextColumn get unitCode => text()();
  IntColumn get priceMinor => integer()();
  BoolColumn get active => boolean().withDefault(const Constant(true))();
  IntColumn get createdAtEpoch => integer()();

  @override
  List<String> get customConstraints => [
    'UNIQUE (price_list_id, product_id, unit_code)',
    'FOREIGN KEY (product_id, unit_code) REFERENCES product_units(product_id, unit_code)',
    'CHECK (price_minor >= 0)',
  ];
}

@DriftDatabase(
  tables: [
    CatalogProducts,
    ProductUnits,
    CatalogParties,
    CatalogStockLocations,
    StockBalances,
    PartyBalances,
    DocumentSummaries,
    OperationReceipts,
    PurchasePriceEvents,
    PurchasePriceReversals,
    LatestProductPurchasePrices,
    PriceLists,
    PriceListEntries,
    FinancialDocuments,
    PurchaseLines,
    InventoryMovements,
    SupplierEntries,
    CashEntries,
    CashBalances,
    JournalEntries,
    JournalLines,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e, {this.isEncrypted = false});

  factory AppDatabase.inMemory() => AppDatabase(
    NativeDatabase.memory(
      setup: (rawDb) {
        rawDb.execute('PRAGMA foreign_keys = ON;');
      },
    ),
  );

  /// Opens the actual relational schema through sqlite3mc.
  ///
  /// This factory intentionally fails closed when the cipher is absent or the
  /// key is wrong. It never creates a plaintext or replacement database.
  factory AppDatabase.encryptedFile({
    required File file,
    required String passphrase,
    bool runInBackground = true,
  }) {
    if (passphrase.isEmpty) {
      throw const DatabaseFailure('empty_passphrase');
    }

    void configureRawDb(sqlite.Database rawDb) {
      final escaped = passphrase.replaceAll("'", "''");
      rawDb.execute("PRAGMA key = '$escaped';");
      final cipherRows = rawDb.select('PRAGMA cipher;');
      if (cipherRows.isEmpty || cipherRows.first.values.first == null) {
        throw const DatabaseFailure('encryption_unavailable');
      }
      rawDb.select('SELECT count(*) FROM sqlite_master;');
      rawDb.execute('PRAGMA foreign_keys = ON;');
      rawDb.execute('PRAGMA journal_mode = WAL;');
      rawDb.execute('PRAGMA synchronous = FULL;');
    }

    final executor = runInBackground
        ? NativeDatabase.createInBackground(file, setup: configureRawDb)
        : NativeDatabase(file, setup: configureRawDb);
    return AppDatabase(executor, isEncrypted: true);
  }

  final bool isEncrypted;

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await customStatement(
        'CREATE UNIQUE INDEX idx_product_units_one_base '
        'ON product_units(product_id) WHERE is_base = 1;',
      );
    },
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await _migrateToVersion2();
      }
      if (from < 3) {
        await _migrateToVersion3(m);
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON;');
    },
  );

  Future<void> _migrateToVersion2() async {
    await customStatement('PRAGMA foreign_keys = OFF;');
    await customStatement('''
      CREATE TABLE operation_receipts (
        operation_id TEXT NOT NULL PRIMARY KEY,
        payload_hash TEXT NOT NULL,
        result_code TEXT NOT NULL,
        result_count INTEGER NOT NULL,
        status TEXT NOT NULL,
        created_at_epoch INTEGER NOT NULL,
        committed_at_epoch INTEGER,
        CHECK (status IN ('pending', 'committed')),
        CHECK (result_count >= 0)
      );
    ''');
    await customStatement('''
      INSERT INTO operation_receipts
        (operation_id, payload_hash, result_code, result_count, status, created_at_epoch, committed_at_epoch)
      SELECT source_operation_id, 'legacy:' || source_operation_id,
             'legacy_price_event', 1, 'committed', posted_at_epoch, posted_at_epoch
      FROM purchase_price_events;
    ''');
    await customStatement(
      'ALTER TABLE catalog_products ADD COLUMN normalized_code TEXT NOT NULL DEFAULT \'\';',
    );
    await customStatement(
      'UPDATE catalog_products SET normalized_code = lower(trim(code)) WHERE normalized_code = \'\';',
    );
    await customStatement('''
      UPDATE catalog_products
      SET normalized_name = lower(trim(replace(replace(replace(replace(replace(name, 'أ', 'ا'), 'إ', 'ا'), 'آ', 'ا'), 'ى', 'ي'), 'ة', 'ه'))),
          normalized_code = lower(trim(replace(replace(replace(replace(replace(code, 'أ', 'ا'), 'إ', 'ا'), 'آ', 'ا'), 'ى', 'ي'), 'ة', 'ه')));
    ''');
    await customStatement(
      'ALTER TABLE catalog_parties ADD COLUMN normalized_code TEXT NOT NULL DEFAULT \'\';',
    );
    await customStatement(
      'UPDATE catalog_parties SET normalized_code = lower(trim(code)) WHERE normalized_code = \'\';',
    );
    await customStatement('''
      UPDATE catalog_parties
      SET normalized_name = lower(trim(replace(replace(replace(replace(replace(name, 'أ', 'ا'), 'إ', 'ا'), 'آ', 'ا'), 'ى', 'ي'), 'ة', 'ه'))),
          normalized_code = lower(trim(replace(replace(replace(replace(replace(code, 'أ', 'ا'), 'إ', 'ا'), 'آ', 'ا'), 'ى', 'ي'), 'ة', 'ه')));
    ''');

    await customStatement(
      'ALTER TABLE latest_product_purchase_prices RENAME TO latest_product_purchase_prices_old;',
    );
    await customStatement('DROP INDEX IF EXISTS idx_catalog_products_search;');
    await customStatement('DROP INDEX IF EXISTS idx_catalog_parties_search;');
    await customStatement(
      'DROP INDEX IF EXISTS idx_purchase_price_product_order;',
    );
    await customStatement('''
      CREATE TABLE purchase_price_events_v2 (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        product_id INTEGER NOT NULL REFERENCES catalog_products(id),
        source_operation_id TEXT NOT NULL REFERENCES operation_receipts(operation_id),
        source_line_id TEXT NOT NULL UNIQUE,
        unit_code TEXT NOT NULL,
        currency_code TEXT NOT NULL,
        conversion_numerator INTEGER NOT NULL,
        conversion_denominator INTEGER NOT NULL,
        base_unit_price_numerator_minor INTEGER NOT NULL,
        base_unit_price_denominator INTEGER NOT NULL,
        is_commercial INTEGER NOT NULL DEFAULT 1,
        actual_unit_price_minor INTEGER NOT NULL,
        line_net_amount_minor INTEGER NOT NULL,
        received_quantity_milli INTEGER NOT NULL,
        business_date INTEGER NOT NULL,
        effective_at_epoch INTEGER NOT NULL,
        posting_sequence INTEGER NOT NULL,
        posted_at_epoch INTEGER NOT NULL,
        reversed_at_epoch INTEGER,
        FOREIGN KEY (product_id, unit_code) REFERENCES product_units(product_id, unit_code),
        CHECK (actual_unit_price_minor >= 0),
        CHECK (line_net_amount_minor >= 0),
        CHECK (received_quantity_milli > 0),
        CHECK (conversion_numerator > 0),
        CHECK (conversion_denominator > 0),
        CHECK (base_unit_price_numerator_minor >= 0),
        CHECK (base_unit_price_denominator > 0),
        CHECK (posting_sequence >= 0)
      );
    ''');
    await customStatement('''
      INSERT INTO purchase_price_events_v2
        (id, product_id, source_operation_id, source_line_id, unit_code,
         currency_code, conversion_numerator, conversion_denominator,
         base_unit_price_numerator_minor, base_unit_price_denominator,
         is_commercial,
         actual_unit_price_minor, line_net_amount_minor, received_quantity_milli,
         business_date, effective_at_epoch, posting_sequence, posted_at_epoch,
         reversed_at_epoch)
      SELECT id, product_id, source_operation_id, source_line_id, unit_code,
             currency_code, 1, 1, actual_unit_price_minor, 1,
             1,
             actual_unit_price_minor, line_net_amount_minor, received_quantity_milli,
             business_date, effective_at_epoch, posting_sequence, posted_at_epoch,
             reversed_at_epoch
      FROM purchase_price_events;
    ''');
    await customStatement('DROP TABLE purchase_price_events;');
    await customStatement(
      'ALTER TABLE purchase_price_events_v2 RENAME TO purchase_price_events;',
    );
    await customStatement('''
      CREATE TABLE latest_product_purchase_prices (
        product_id INTEGER NOT NULL PRIMARY KEY REFERENCES catalog_products(id),
        source_event_id INTEGER NOT NULL UNIQUE REFERENCES purchase_price_events(id),
        source_line_id TEXT NOT NULL,
        unit_code TEXT NOT NULL,
        currency_code TEXT NOT NULL,
        conversion_numerator INTEGER NOT NULL,
        conversion_denominator INTEGER NOT NULL,
        base_unit_price_numerator_minor INTEGER NOT NULL,
        base_unit_price_denominator INTEGER NOT NULL,
        is_commercial INTEGER NOT NULL DEFAULT 1,
        actual_unit_price_minor INTEGER NOT NULL,
        line_net_amount_minor INTEGER NOT NULL,
        received_quantity_milli INTEGER NOT NULL,
        business_date INTEGER NOT NULL,
        effective_at_epoch INTEGER NOT NULL,
        posting_sequence INTEGER NOT NULL,
        CHECK (actual_unit_price_minor >= 0),
        CHECK (line_net_amount_minor >= 0),
        CHECK (received_quantity_milli > 0),
        CHECK (conversion_numerator > 0),
        CHECK (conversion_denominator > 0),
        CHECK (base_unit_price_numerator_minor >= 0),
        CHECK (base_unit_price_denominator > 0),
        CHECK (posting_sequence >= 0)
      );
    ''');
    await customStatement('''
      INSERT INTO latest_product_purchase_prices
        (product_id, source_event_id, source_line_id, unit_code, currency_code,
         conversion_numerator, conversion_denominator,
         base_unit_price_numerator_minor, base_unit_price_denominator,
         is_commercial,
         actual_unit_price_minor, line_net_amount_minor, received_quantity_milli,
         business_date, effective_at_epoch, posting_sequence)
      SELECT l.product_id, l.source_event_id, l.source_line_id, l.unit_code,
             l.currency_code, e.conversion_numerator, e.conversion_denominator,
             e.base_unit_price_numerator_minor, e.base_unit_price_denominator,
             e.is_commercial,
             l.actual_unit_price_minor, l.line_net_amount_minor,
             l.received_quantity_milli, l.business_date, l.effective_at_epoch,
             l.posting_sequence
      FROM (SELECT * FROM purchase_price_events WHERE reversed_at_epoch IS NULL) e
      JOIN (SELECT product_id, source_event_id, source_line_id, unit_code,
                   currency_code, actual_unit_price_minor, line_net_amount_minor,
                   received_quantity_milli, business_date, effective_at_epoch,
                   posting_sequence
            FROM latest_product_purchase_prices_old) l
        ON l.source_event_id = e.id;
    ''');
    await customStatement('DROP TABLE latest_product_purchase_prices_old;');
    await customStatement('''
      CREATE INDEX idx_purchase_price_product_order
        ON purchase_price_events(product_id, effective_at_epoch DESC, posting_sequence DESC, id DESC);
    ''');
    await customStatement('''
      CREATE INDEX idx_catalog_products_search
        ON catalog_products(normalized_name, id);
    ''');
    await customStatement('''
      CREATE INDEX idx_catalog_products_code_search
        ON catalog_products(normalized_code, id);
    ''');
    await customStatement('''
      CREATE INDEX idx_catalog_parties_code_search
        ON catalog_parties(normalized_code, id);
    ''');
    await customStatement('''
      CREATE TABLE purchase_price_reversals (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        source_event_id INTEGER NOT NULL UNIQUE REFERENCES purchase_price_events(id),
        reversed_at_epoch INTEGER NOT NULL,
        reason TEXT NOT NULL DEFAULT ''
      );
    ''');
    await customStatement('''
      CREATE TABLE price_lists (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        code TEXT NOT NULL UNIQUE,
        name TEXT NOT NULL,
        kind TEXT NOT NULL,
        currency_code TEXT NOT NULL,
        active INTEGER NOT NULL DEFAULT 1,
        created_at_epoch INTEGER NOT NULL
      );
    ''');
    await customStatement('''
      CREATE TABLE price_list_entries (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        price_list_id INTEGER NOT NULL REFERENCES price_lists(id),
        product_id INTEGER NOT NULL REFERENCES catalog_products(id),
        unit_code TEXT NOT NULL,
        price_minor INTEGER NOT NULL,
        active INTEGER NOT NULL DEFAULT 1,
        created_at_epoch INTEGER NOT NULL,
        UNIQUE (price_list_id, product_id, unit_code),
        FOREIGN KEY (product_id, unit_code) REFERENCES product_units(product_id, unit_code),
        CHECK (price_minor >= 0)
      );
    ''');
    await customStatement('PRAGMA foreign_keys = ON;');
    await customStatement(
      'CREATE UNIQUE INDEX idx_product_units_one_base '
      'ON product_units(product_id) WHERE is_base = 1;',
    );
  }

  Future<void> _migrateToVersion3(Migrator m) async {
    await m.addColumn(operationReceipts, operationReceipts.resultDocumentId);
    if (await _tableExists('catalog_stock_locations')) {
      // Legacy v1 fixtures did not always contain optional master/projection
      // tables. The normal v2 schema does, so only add the new column there.
    } else {
      await m.createTable(catalogStockLocations);
    }
    if (await _tableExists('stock_balances')) {
      // See the legacy-table note above.
    } else {
      await m.createTable(stockBalances);
    }
    if (await _tableExists('party_balances')) {
      await m.addColumn(partyBalances, partyBalances.supplierAdvanceMinor);
    } else {
      await m.createTable(partyBalances);
    }
    if (await _tableExists('document_summaries')) {
      // See the legacy-table note above.
    } else {
      await m.createTable(documentSummaries);
    }
    await m.createTable(financialDocuments);
    await m.createTable(purchaseLines);
    await m.createTable(inventoryMovements);
    await m.createTable(supplierEntries);
    await m.createTable(cashEntries);
    await m.createTable(cashBalances);
    await m.createTable(journalEntries);
    await m.createTable(journalLines);
  }

  Future<bool> _tableExists(String tableName) async {
    final row = await customSelect(
      'SELECT 1 FROM sqlite_master WHERE type = \'table\' AND name = ?',
      variables: [Variable.withString(tableName)],
    ).getSingleOrNull();
    return row != null;
  }

  Future<DatabaseHealthSnapshot> inspectHealth() async {
    try {
      final sqliteVersion = await customSelect(
        'SELECT sqlite_version() AS version',
      ).getSingle();
      final foreignKeys = await customSelect('PRAGMA foreign_keys').getSingle();
      final journalMode = await customSelect('PRAGMA journal_mode').getSingle();
      final synchronous = await customSelect('PRAGMA synchronous').getSingle();
      final schema = await customSelect('PRAGMA user_version').getSingle();
      var cipher = 'none';
      if (isEncrypted) {
        final cipherRow = await customSelect('PRAGMA cipher').getSingle();
        cipher = cipherRow.data.values.first?.toString() ?? 'unknown';
      }
      return DatabaseHealthSnapshot(
        isReady: true,
        schemaVersion: schema.data.values.first as int,
        sqliteVersion: sqliteVersion.read<String>('version'),
        cipherVersion: cipher,
        journalMode: journalMode.data.values.first.toString(),
        synchronousMode: synchronous.data.values.first as int,
        foreignKeysEnabled: (foreignKeys.data.values.first as int) == 1,
        isEncrypted: isEncrypted,
      );
    } catch (error) {
      return DatabaseHealthSnapshot(
        isReady: false,
        schemaVersion: 0,
        sqliteVersion: 'unknown',
        cipherVersion: 'unknown',
        journalMode: 'unknown',
        synchronousMode: -1,
        foreignKeysEnabled: false,
        isEncrypted: isEncrypted,
        errorDetail: error.toString(),
      );
    }
  }
}
