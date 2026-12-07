import 'package:drift/drift.dart';
import 'package:drift/native.dart';

part 'app_database.g.dart';

/// Product master data for the production database foundation.
@TableIndex(
  name: 'idx_catalog_products_search',
  columns: {#normalizedName, #id},
)
class CatalogProducts extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get code => text().unique()();
  TextColumn get name => text()();
  TextColumn get normalizedName => text()();
  TextColumn get baseUnitCode => text()();
  IntColumn get defaultPurchasePriceMinor => integer().nullable()();
  BoolColumn get active => boolean().withDefault(const Constant(true))();
  IntColumn get createdAtEpoch => integer()();

  @override
  List<String> get customConstraints => [
    'CHECK (default_purchase_price_minor IS NULL OR default_purchase_price_minor >= 0)',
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
  ];

  @override
  Set<Column> get primaryKey => {productId, unitCode};
}

/// Party master data. Financial effects are stored in immutable entries later.
@TableIndex(name: 'idx_catalog_parties_search', columns: {#normalizedName, #id})
class CatalogParties extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get code => text().unique()();
  TextColumn get name => text()();
  TextColumn get normalizedName => text()();
  TextColumn get kind => text()();
  TextColumn get phone => text().nullable()();
  TextColumn get address => text().nullable()();
  BoolColumn get active => boolean().withDefault(const Constant(true))();
  IntColumn get createdAtEpoch => integer()();
}

/// Stock locations are data even though V1 starts with one default vehicle.
class CatalogStockLocations extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get code => text().unique()();
  TextColumn get name => text()();
  BoolColumn get isDefault => boolean().withDefault(const Constant(false))();
  BoolColumn get active => boolean().withDefault(const Constant(true))();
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
}

/// Rebuildable party balance projection for future account screens.
class PartyBalances extends Table {
  IntColumn get partyId => integer().references(CatalogParties, #id)();
  IntColumn get receivableMinor => integer().withDefault(const Constant(0))();
  IntColumn get payableMinor => integer().withDefault(const Constant(0))();
  IntColumn get creditMinor => integer().withDefault(const Constant(0))();
  IntColumn get sourceSequence => integer()();

  @override
  Set<Column> get primaryKey => {partyId};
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
  TextColumn get sourceOperationId => text().unique()();
  TextColumn get sourceLineId => text().unique()();
  TextColumn get unitCode => text()();
  TextColumn get currencyCode => text()();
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
    'CHECK (actual_unit_price_minor >= 0)',
    'CHECK (line_net_amount_minor >= 0)',
    'CHECK (received_quantity_milli > 0)',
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
    'CHECK (posting_sequence >= 0)',
  ];

  @override
  Set<Column> get primaryKey => {productId};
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
    PurchasePriceEvents,
    LatestProductPurchasePrices,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  factory AppDatabase.inMemory() => AppDatabase(NativeDatabase.memory());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON;');
    },
  );
}

