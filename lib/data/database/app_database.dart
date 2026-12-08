import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite;

import '../../core/errors/app_error.dart';
import '../../services/diagnostics/diagnostic_log_service.dart';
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
@TableIndex(
  name: 'idx_stock_balances_location_quantity',
  columns: {#locationId, #quantityMilli, #productId},
)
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
@TableIndex(
  name: 'idx_financial_documents_customer_history',
  columns: {#customerId, #effectiveAtEpoch, #postingSequence, #id},
)
class FinancialDocuments extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get externalId => text().unique()();
  TextColumn get operationId =>
      text().unique().references(OperationReceipts, #operationId)();
  TextColumn get documentType => text()();
  IntColumn get supplierId =>
      integer().nullable().references(CatalogParties, #id)();
  IntColumn get customerId =>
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
  TextColumn get note => text().withDefault(const Constant(''))();

  @override
  List<String> get customConstraints => [
    "CHECK (document_type IN ('purchase', 'supplier_payment', 'cash_funding', 'sale', 'customer_collection', 'purchase_return', 'sale_return', 'return_correction', 'stock_reconciliation', 'stock_adjustment', 'cash_reconciliation', 'cash_adjustment', 'expense', 'owner_withdrawal', 'opening_cash', 'opening_stock', 'opening_party'))",
    'CHECK (gross_total_minor >= 0)',
    'CHECK (discount_total_minor >= 0)',
    'CHECK (net_total_minor >= 0)',
    'CHECK (paid_total_minor >= 0)',
    'CHECK (discount_total_minor <= gross_total_minor)',
    "CHECK ((document_type IN ('purchase', 'sale', 'purchase_return', 'sale_return', 'return_correction', 'stock_reconciliation', 'stock_adjustment', 'cash_reconciliation', 'cash_adjustment', 'expense', 'owner_withdrawal', 'opening_cash', 'opening_stock', 'opening_party') AND net_total_minor = gross_total_minor - discount_total_minor) OR (document_type IN ('supplier_payment', 'cash_funding', 'customer_collection') AND gross_total_minor = 0 AND discount_total_minor = 0 AND net_total_minor = paid_total_minor))",
    "CHECK (document_type IN ('sale', 'customer_collection') OR paid_total_minor <= net_total_minor)",
    "CHECK (document_type <> 'sale' OR customer_id IS NOT NULL OR paid_total_minor = net_total_minor)",
    'CHECK (posting_sequence > 0)',
  ];
}

/// Historical purchase line facts, including the entered unit and bonus.
@TableIndex(name: 'idx_purchase_lines_product', columns: {#productId, #id})
@TableIndex(
  name: 'idx_purchase_lines_document_product',
  columns: {#documentId, #productId, #id},
)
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

/// Immutable scope marker preventing a second opening balance for one entity.
@TableIndex(
  name: 'idx_opening_balance_records_document',
  columns: {#documentId},
)
class OpeningBalanceRecords extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get documentId => integer().references(FinancialDocuments, #id)();
  TextColumn get scopeType => text()();
  TextColumn get scopeKey => text()();

  @override
  List<String> get customConstraints => [
    'UNIQUE (scope_type, scope_key)',
    "CHECK (scope_type IN ('cash', 'stock', 'party'))",
    'CHECK (length(trim(scope_key)) > 0)',
  ];
}

class OpeningCashEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get documentId =>
      integer().unique().references(FinancialDocuments, #id)();
  TextColumn get cashboxCode => text()();
  IntColumn get amountMinor => integer()();
  TextColumn get currencyCode => text()();
  IntColumn get businessDate => integer()();
  IntColumn get effectiveAtEpoch => integer()();
  IntColumn get createdAtEpoch => integer()();

  @override
  List<String> get customConstraints => ['CHECK (amount_minor > 0)'];
}

class OpeningPartyEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get documentId =>
      integer().unique().references(FinancialDocuments, #id)();
  IntColumn get partyId => integer().references(CatalogParties, #id)();
  TextColumn get direction => text()();
  IntColumn get amountMinor => integer()();
  TextColumn get currencyCode => text()();
  IntColumn get businessDate => integer()();
  IntColumn get effectiveAtEpoch => integer()();
  IntColumn get createdAtEpoch => integer()();

  @override
  List<String> get customConstraints => [
    "CHECK (direction IN ('customer_receivable', 'customer_credit', 'supplier_payable', 'supplier_advance'))",
    'CHECK (amount_minor > 0)',
  ];
}

class OpeningStockLines extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get documentId => integer().references(FinancialDocuments, #id)();
  IntColumn get lineNumber => integer()();
  TextColumn get sourceLineId => text().unique()();
  IntColumn get productId => integer().references(CatalogProducts, #id)();
  IntColumn get locationId =>
      integer().references(CatalogStockLocations, #id)();
  TextColumn get unitCode => text()();
  IntColumn get conversionNumerator => integer()();
  IntColumn get conversionDenominator => integer()();
  IntColumn get quantityMilli => integer()();
  IntColumn get baseQuantityMilli => integer()();
  IntColumn get acquisitionValueMinor => integer()();
  TextColumn get currencyCode => text()();

  @override
  List<String> get customConstraints => [
    'UNIQUE (document_id, line_number)',
    'UNIQUE (document_id, product_id)',
    'CHECK (line_number > 0)',
    'CHECK (quantity_milli > 0)',
    'CHECK (base_quantity_milli > 0)',
    'CHECK (acquisition_value_minor > 0)',
    'CHECK (conversion_numerator > 0)',
    'CHECK (conversion_denominator > 0)',
  ];
}

/// Immutable historical sales facts, including resolved price and COGS.
@TableIndex(name: 'idx_sale_lines_product', columns: {#productId, #id})
@TableIndex(
  name: 'idx_sale_lines_document_product',
  columns: {#documentId, #productId, #id},
)
class SaleLines extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get documentId => integer().references(FinancialDocuments, #id)();
  IntColumn get lineNumber => integer()();
  TextColumn get sourceLineId => text().unique()();
  IntColumn get productId => integer().references(CatalogProducts, #id)();
  TextColumn get unitCode => text()();
  IntColumn get conversionNumerator => integer()();
  IntColumn get conversionDenominator => integer()();
  IntColumn get quantityMilli => integer()();
  IntColumn get baseQuantityMilli => integer()();
  IntColumn get unitPriceMinor => integer()();
  IntColumn get grossAmountMinor => integer()();
  IntColumn get discountMinor => integer()();
  IntColumn get netAmountMinor => integer()();
  IntColumn get costOfGoodsSoldMinor => integer()();
  IntColumn get priceListId =>
      integer().nullable().references(PriceLists, #id)();
  TextColumn get priceListCode => text().nullable()();
  TextColumn get priceListKind => text().nullable()();
  BoolColumn get isPriceOverride =>
      boolean().withDefault(const Constant(false))();
  TextColumn get currencyCode => text()();

  @override
  List<String> get customConstraints => [
    'UNIQUE (document_id, line_number)',
    'CHECK (line_number > 0)',
    'CHECK (quantity_milli > 0)',
    'CHECK (base_quantity_milli > 0)',
    'CHECK (unit_price_minor > 0)',
    'CHECK (gross_amount_minor >= 0)',
    'CHECK (discount_minor >= 0)',
    'CHECK (net_amount_minor = gross_amount_minor - discount_minor)',
    'CHECK (cost_of_goods_sold_minor >= 0)',
    'CHECK (conversion_numerator > 0)',
    'CHECK (conversion_denominator > 0)',
  ];
}

/// Immutable supplier-return line linked to its original purchase line.
@TableIndex(
  name: 'idx_purchase_return_lines_source',
  columns: {#sourcePurchaseLineId, #id},
)
class PurchaseReturnLines extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get documentId => integer().references(FinancialDocuments, #id)();
  IntColumn get lineNumber => integer()();
  TextColumn get returnLineId => text().unique()();
  TextColumn get sourcePurchaseLineId =>
      text().references(PurchaseLines, #sourceLineId)();
  IntColumn get productId => integer().references(CatalogProducts, #id)();
  TextColumn get unitCode => text()();
  IntColumn get conversionNumerator => integer()();
  IntColumn get conversionDenominator => integer()();
  IntColumn get quantityMilli => integer()();
  IntColumn get bonusQuantityMilli => integer()();
  IntColumn get baseQuantityMilli => integer()();
  IntColumn get originalUnitPriceMinor => integer()();
  IntColumn get originalDiscountMinor => integer()();
  IntColumn get originalNetAmountMinor => integer()();
  IntColumn get settlementMinor => integer()();
  IntColumn get carryingValueMinor => integer()();
  TextColumn get currencyCode => text()();

  @override
  List<String> get customConstraints => [
    'UNIQUE (document_id, line_number)',
    'CHECK (line_number > 0)',
    'CHECK (quantity_milli >= 0)',
    'CHECK (bonus_quantity_milli >= 0)',
    'CHECK (quantity_milli + bonus_quantity_milli > 0)',
    'CHECK (base_quantity_milli > 0)',
    'CHECK (original_unit_price_minor > 0)',
    'CHECK (original_discount_minor >= 0)',
    'CHECK (original_net_amount_minor >= 0)',
    'CHECK (settlement_minor >= 0)',
    'CHECK (carrying_value_minor >= 0)',
    'CHECK (conversion_numerator > 0)',
    'CHECK (conversion_denominator > 0)',
  ];
}

/// Immutable customer-return line linked to its original sale line.
@TableIndex(
  name: 'idx_sale_return_lines_source',
  columns: {#sourceSaleLineId, #id},
)
class SaleReturnLines extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get documentId => integer().references(FinancialDocuments, #id)();
  IntColumn get lineNumber => integer()();
  TextColumn get returnLineId => text().unique()();
  TextColumn get sourceSaleLineId =>
      text().references(SaleLines, #sourceLineId)();
  IntColumn get productId => integer().references(CatalogProducts, #id)();
  TextColumn get unitCode => text()();
  IntColumn get conversionNumerator => integer()();
  IntColumn get conversionDenominator => integer()();
  IntColumn get quantityMilli => integer()();
  IntColumn get baseQuantityMilli => integer()();
  IntColumn get originalUnitPriceMinor => integer()();
  IntColumn get originalDiscountMinor => integer()();
  IntColumn get originalNetAmountMinor => integer()();
  IntColumn get settlementMinor => integer()();
  IntColumn get reversedCostMinor => integer()();
  TextColumn get currencyCode => text()();

  @override
  List<String> get customConstraints => [
    'UNIQUE (document_id, line_number)',
    'CHECK (line_number > 0)',
    'CHECK (quantity_milli > 0)',
    'CHECK (base_quantity_milli > 0)',
    'CHECK (original_unit_price_minor > 0)',
    'CHECK (original_discount_minor >= 0)',
    'CHECK (original_net_amount_minor >= 0)',
    'CHECK (settlement_minor >= 0)',
    'CHECK (reversed_cost_minor >= 0)',
    'CHECK (conversion_numerator > 0)',
    'CHECK (conversion_denominator > 0)',
  ];
}

/// Append-only relation between a return/correction and its source document.
@TableIndex(
  name: 'idx_document_links_source',
  columns: {#sourceDocumentId, #linkKind, #id},
)
class DocumentLinks extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get sourceDocumentId =>
      integer().references(FinancialDocuments, #id)();
  IntColumn get relatedDocumentId =>
      integer().references(FinancialDocuments, #id)();
  TextColumn get linkKind => text()();

  @override
  List<String> get customConstraints => [
    'UNIQUE (source_document_id, related_document_id, link_kind)',
  ];
}

/// Lifecycle record for a safe cancellation or replacement of one posted document.
@TableIndex(
  name: 'idx_correction_records_original',
  columns: {#originalDocumentId},
)
class CorrectionRecords extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get operationId =>
      text().unique().references(OperationReceipts, #operationId)();
  IntColumn get originalDocumentId =>
      integer().unique().references(FinancialDocuments, #id)();
  IntColumn get reversalDocumentId =>
      integer().unique().references(FinancialDocuments, #id)();
  IntColumn get replacementDocumentId =>
      integer().nullable().references(FinancialDocuments, #id)();
  TextColumn get correctionKind => text()();
  TextColumn get status => text()();
  TextColumn get reason => text()();
  IntColumn get businessDate => integer()();
  IntColumn get createdAtEpoch => integer()();

  @override
  List<String> get customConstraints => [
    "CHECK (correction_kind IN ('cancel', 'replace'))",
    "CHECK (status = 'committed')",
    "CHECK (correction_kind = 'replace' OR replacement_document_id IS NULL)",
  ];
}

/// Immutable expected/actual snapshot for one product in a stock count.
@TableIndex(
  name: 'idx_stock_reconciliation_lines_product',
  columns: {#productId, #locationId, #id},
)
@TableIndex(
  name: 'idx_stock_reconciliation_lines_document',
  columns: {#documentId, #lineNumber},
)
class StockReconciliationLines extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get documentId => integer().references(FinancialDocuments, #id)();
  IntColumn get lineNumber => integer()();
  IntColumn get productId => integer().references(CatalogProducts, #id)();
  IntColumn get locationId =>
      integer().references(CatalogStockLocations, #id)();
  TextColumn get unitCode => text()();
  IntColumn get expectedQuantityMilli => integer()();
  IntColumn get actualQuantityMilli => integer().nullable()();
  IntColumn get varianceQuantityMilli => integer().nullable()();
  IntColumn get expectedCarryingValueMinor => integer()();
  IntColumn get expectedSourceSequence => integer()();
  TextColumn get status => text()();
  TextColumn get valuationSource => text().nullable()();
  IntColumn get valuationSourceEventId =>
      integer().nullable().references(PurchasePriceEvents, #id)();
  IntColumn get valuationCostMinor => integer().nullable()();
  IntColumn get adjustmentDocumentId =>
      integer().nullable().references(FinancialDocuments, #id)();
  IntColumn get adjustmentMovementId =>
      integer().nullable().references(InventoryMovements, #id)();
  IntColumn get adjustmentJournalEntryId =>
      integer().nullable().references(JournalEntries, #id)();

  @override
  List<String> get customConstraints => [
    'UNIQUE (document_id, line_number)',
    'UNIQUE (document_id, product_id)',
    'CHECK (line_number > 0)',
    'CHECK (expected_quantity_milli >= 0)',
    'CHECK (actual_quantity_milli IS NULL OR actual_quantity_milli >= 0)',
    'CHECK (variance_quantity_milli IS NULL OR variance_quantity_milli = actual_quantity_milli - expected_quantity_milli)',
    'CHECK (expected_carrying_value_minor >= 0)',
    'CHECK (expected_source_sequence >= 0)',
    'CHECK (valuation_cost_minor IS NULL OR valuation_cost_minor >= 0)',
    "CHECK (status IN ('uncounted', 'counted', 'confirmed', 'adjusted'))",
  ];
}

/// Immutable cash expected/actual snapshot. It has no cash effect by itself.
@TableIndex(
  name: 'idx_cash_reconciliations_cashbox',
  columns: {#cashboxCode, #id},
)
class CashReconciliations extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get documentId =>
      integer().unique().references(FinancialDocuments, #id)();
  TextColumn get cashboxCode => text()();
  IntColumn get expectedBalanceMinor => integer()();
  IntColumn get actualBalanceMinor => integer()();
  IntColumn get varianceMinor => integer()();
  IntColumn get expectedSourceSequence => integer()();
  TextColumn get status => text()();
  IntColumn get adjustmentDocumentId =>
      integer().nullable().references(FinancialDocuments, #id)();
  IntColumn get adjustmentCashEntryId =>
      integer().nullable().references(CashEntries, #id)();
  IntColumn get adjustmentJournalEntryId =>
      integer().nullable().references(JournalEntries, #id)();

  @override
  List<String> get customConstraints => [
    'CHECK (expected_balance_minor >= 0)',
    'CHECK (actual_balance_minor >= 0)',
    'CHECK (variance_minor = actual_balance_minor - expected_balance_minor)',
    'CHECK (expected_source_sequence >= 0)',
    "CHECK (status IN ('review', 'confirmed', 'adjusted'))",
  ];
}

/// Immutable inventory delta; value is the exact acquisition/carrying delta.
@TableIndex(
  name: 'idx_inventory_movements_product_location',
  columns: {#productId, #locationId, #id},
)
@TableIndex(
  name: 'idx_inventory_movements_reconciliation_line',
  columns: {#stockReconciliationLineId},
)
@TableIndex(
  name: 'idx_inventory_movements_opening_line',
  columns: {#openingStockLineId},
)
@TableIndex(
  name: 'idx_inventory_movements_correction_document',
  columns: {#correctionDocumentId},
)
class InventoryMovements extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get documentId => integer().references(FinancialDocuments, #id)();
  IntColumn get purchaseLineId =>
      integer().nullable().references(PurchaseLines, #id)();
  IntColumn get saleLineId => integer().nullable().references(SaleLines, #id)();
  IntColumn get purchaseReturnLineId =>
      integer().nullable().references(PurchaseReturnLines, #id)();
  IntColumn get saleReturnLineId =>
      integer().nullable().references(SaleReturnLines, #id)();
  IntColumn get stockReconciliationLineId =>
      integer().nullable().references(StockReconciliationLines, #id)();
  IntColumn get openingStockLineId =>
      integer().nullable().references(OpeningStockLines, #id)();
  IntColumn get correctionDocumentId =>
      integer().nullable().references(FinancialDocuments, #id)();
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
    'CHECK (stock_reconciliation_line_id IS NOT NULL OR opening_stock_line_id IS NOT NULL OR correction_document_id IS NOT NULL OR ((purchase_line_id IS NOT NULL OR sale_return_line_id IS NOT NULL) AND carrying_value_delta_minor >= 0) OR ((sale_line_id IS NOT NULL OR purchase_return_line_id IS NOT NULL) AND carrying_value_delta_minor <= 0))',
    'CHECK ((purchase_line_id IS NOT NULL) + (sale_line_id IS NOT NULL) + (purchase_return_line_id IS NOT NULL) + (sale_return_line_id IS NOT NULL) + (stock_reconciliation_line_id IS NOT NULL) + (opening_stock_line_id IS NOT NULL) + (correction_document_id IS NOT NULL) = 1)',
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
    "CHECK (advance_delta_minor >= 0 OR entry_kind IN ('supplier_payment', 'correction_reversal'))",
  ];
}

/// Immutable customer account movement. Positive receivable means the
/// customer owes the trader; positive credit means the trader owes value to
/// the identified customer.
@TableIndex(
  name: 'idx_customer_entries_party_history',
  columns: {#partyId, #effectiveAtEpoch, #postingSequence, #id},
)
class CustomerEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get documentId => integer().references(FinancialDocuments, #id)();
  IntColumn get partyId => integer().references(CatalogParties, #id)();
  IntColumn get receivableDeltaMinor => integer()();
  IntColumn get creditDeltaMinor => integer()();
  TextColumn get entryKind => text()();
  IntColumn get effectiveAtEpoch => integer()();
  IntColumn get postingSequence => integer()();
  IntColumn get createdAtEpoch => integer()();

  @override
  List<String> get customConstraints => [
    'CHECK (receivable_delta_minor != 0 OR credit_delta_minor != 0)',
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

/// Stable expense categories. Renaming never changes historical snapshots.
@TableIndex(
  name: 'idx_expense_categories_active_name',
  columns: {#active, #normalizedName, #id},
)
class ExpenseCategories extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get code => text().unique()();
  TextColumn get name => text()();
  TextColumn get normalizedName => text()();
  BoolColumn get active => boolean().withDefault(const Constant(true))();
  BoolColumn get isSystem => boolean().withDefault(const Constant(false))();
  IntColumn get createdAtEpoch => integer()();

  @override
  List<String> get customConstraints => [
    'CHECK (length(trim(code)) > 0)',
    'CHECK (length(trim(name)) > 0)',
  ];
}

/// Immutable business expense fact linked to one posted expense document.
@TableIndex(
  name: 'idx_expense_entries_date_category',
  columns: {#businessDate, #categoryId, #id},
)
class ExpenseEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get documentId =>
      integer().unique().references(FinancialDocuments, #id)();
  IntColumn get categoryId => integer().references(ExpenseCategories, #id)();
  TextColumn get categoryCodeSnapshot => text()();
  TextColumn get categoryNameSnapshot => text()();
  TextColumn get cashboxCode => text()();
  IntColumn get amountMinor => integer()();
  TextColumn get currencyCode => text()();
  IntColumn get businessDate => integer()();
  IntColumn get effectiveAtEpoch => integer()();
  TextColumn get note => text().withDefault(const Constant(''))();
  IntColumn get createdAtEpoch => integer()();

  @override
  List<String> get customConstraints => [
    'CHECK (amount_minor > 0)',
    'CHECK (length(trim(category_code_snapshot)) > 0)',
    'CHECK (length(trim(category_name_snapshot)) > 0)',
  ];
}

/// Immutable owner withdrawal fact. It is cash/equity movement, not expense.
@TableIndex(name: 'idx_owner_withdrawals_date', columns: {#businessDate, #id})
class OwnerWithdrawals extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get documentId =>
      integer().unique().references(FinancialDocuments, #id)();
  TextColumn get cashboxCode => text()();
  IntColumn get amountMinor => integer()();
  TextColumn get currencyCode => text()();
  IntColumn get businessDate => integer()();
  IntColumn get effectiveAtEpoch => integer()();
  TextColumn get note => text().withDefault(const Constant(''))();
  IntColumn get createdAtEpoch => integer()();

  @override
  List<String> get customConstraints => ['CHECK (amount_minor > 0)'];
}

/// Rebuildable exact daily contributions used by dashboard and profit reports.
class FinancialDailySummaries extends Table {
  IntColumn get businessDate => integer()();
  IntColumn get grossSalesMinor => integer().withDefault(const Constant(0))();
  IntColumn get salesDiscountMinor =>
      integer().withDefault(const Constant(0))();
  IntColumn get salesReturnMinor => integer().withDefault(const Constant(0))();
  IntColumn get netCogsMinor => integer().withDefault(const Constant(0))();
  IntColumn get cogsReversedMinor => integer().withDefault(const Constant(0))();
  IntColumn get purchaseNetMinor => integer().withDefault(const Constant(0))();
  IntColumn get purchaseReturnSettlementMinor =>
      integer().withDefault(const Constant(0))();
  IntColumn get salesCashInflowMinor =>
      integer().withDefault(const Constant(0))();
  IntColumn get customerCollectionMinor =>
      integer().withDefault(const Constant(0))();
  IntColumn get purchaseCashOutflowMinor =>
      integer().withDefault(const Constant(0))();
  IntColumn get supplierPaymentMinor =>
      integer().withDefault(const Constant(0))();
  IntColumn get saleReturnCashRefundMinor =>
      integer().withDefault(const Constant(0))();
  IntColumn get purchaseReturnCashRefundMinor =>
      integer().withDefault(const Constant(0))();
  IntColumn get cashFundingMinor => integer().withDefault(const Constant(0))();
  IntColumn get businessExpenseMinor =>
      integer().withDefault(const Constant(0))();
  IntColumn get ownerWithdrawalMinor =>
      integer().withDefault(const Constant(0))();
  IntColumn get stockShortageMinor =>
      integer().withDefault(const Constant(0))();
  IntColumn get stockSurplusMinor => integer().withDefault(const Constant(0))();
  IntColumn get cashShortageMinor => integer().withDefault(const Constant(0))();
  IntColumn get cashSurplusMinor => integer().withDefault(const Constant(0))();
  IntColumn get updatedAtEpoch => integer()();

  @override
  Set<Column> get primaryKey => {businessDate};

  @override
  List<String> get customConstraints => [
    'CHECK (gross_sales_minor >= 0)',
    'CHECK (sales_discount_minor >= 0)',
    'CHECK (sales_return_minor >= 0)',
    'CHECK (net_cogs_minor >= 0)',
    'CHECK (cogs_reversed_minor >= 0)',
    'CHECK (purchase_net_minor >= 0)',
    'CHECK (purchase_return_settlement_minor >= 0)',
    'CHECK (sales_cash_inflow_minor >= 0)',
    'CHECK (customer_collection_minor >= 0)',
    'CHECK (purchase_cash_outflow_minor >= 0)',
    'CHECK (supplier_payment_minor >= 0)',
    'CHECK (sale_return_cash_refund_minor >= 0)',
    'CHECK (purchase_return_cash_refund_minor >= 0)',
    'CHECK (cash_funding_minor >= 0)',
    'CHECK (business_expense_minor >= 0)',
    'CHECK (owner_withdrawal_minor >= 0)',
    'CHECK (stock_shortage_minor >= 0)',
    'CHECK (stock_surplus_minor >= 0)',
    'CHECK (cash_shortage_minor >= 0)',
    'CHECK (cash_surplus_minor >= 0)',
  ];
}

/// Signed, rebuildable report contribution produced by a correction.
class FinancialReportAdjustments extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get correctionDocumentId =>
      integer().unique().references(FinancialDocuments, #id)();
  IntColumn get businessDate => integer()();
  IntColumn get grossSalesMinor => integer().withDefault(const Constant(0))();
  IntColumn get salesDiscountMinor =>
      integer().withDefault(const Constant(0))();
  IntColumn get salesReturnMinor => integer().withDefault(const Constant(0))();
  IntColumn get netCogsMinor => integer().withDefault(const Constant(0))();
  IntColumn get cogsReversedMinor => integer().withDefault(const Constant(0))();
  IntColumn get purchaseNetMinor => integer().withDefault(const Constant(0))();
  IntColumn get purchaseReturnSettlementMinor =>
      integer().withDefault(const Constant(0))();
  IntColumn get salesCashInflowMinor =>
      integer().withDefault(const Constant(0))();
  IntColumn get customerCollectionMinor =>
      integer().withDefault(const Constant(0))();
  IntColumn get purchaseCashOutflowMinor =>
      integer().withDefault(const Constant(0))();
  IntColumn get supplierPaymentMinor =>
      integer().withDefault(const Constant(0))();
  IntColumn get saleReturnCashRefundMinor =>
      integer().withDefault(const Constant(0))();
  IntColumn get purchaseReturnCashRefundMinor =>
      integer().withDefault(const Constant(0))();
  IntColumn get cashFundingMinor => integer().withDefault(const Constant(0))();
  IntColumn get businessExpenseMinor =>
      integer().withDefault(const Constant(0))();
  IntColumn get ownerWithdrawalMinor =>
      integer().withDefault(const Constant(0))();
  IntColumn get stockShortageMinor =>
      integer().withDefault(const Constant(0))();
  IntColumn get stockSurplusMinor => integer().withDefault(const Constant(0))();
  IntColumn get cashShortageMinor => integer().withDefault(const Constant(0))();
  IntColumn get cashSurplusMinor => integer().withDefault(const Constant(0))();

  @override
  List<String> get customConstraints => [
    'CHECK (gross_sales_minor BETWEEN -900000000000000 AND 900000000000000)',
    'CHECK (sales_discount_minor BETWEEN -900000000000000 AND 900000000000000)',
    'CHECK (sales_return_minor BETWEEN -900000000000000 AND 900000000000000)',
    'CHECK (net_cogs_minor BETWEEN -900000000000000 AND 900000000000000)',
    'CHECK (cogs_reversed_minor BETWEEN -900000000000000 AND 900000000000000)',
    'CHECK (purchase_net_minor BETWEEN -900000000000000 AND 900000000000000)',
    'CHECK (purchase_return_settlement_minor BETWEEN -900000000000000 AND 900000000000000)',
    'CHECK (sales_cash_inflow_minor BETWEEN -900000000000000 AND 900000000000000)',
    'CHECK (customer_collection_minor BETWEEN -900000000000000 AND 900000000000000)',
    'CHECK (purchase_cash_outflow_minor BETWEEN -900000000000000 AND 900000000000000)',
    'CHECK (supplier_payment_minor BETWEEN -900000000000000 AND 900000000000000)',
    'CHECK (sale_return_cash_refund_minor BETWEEN -900000000000000 AND 900000000000000)',
    'CHECK (purchase_return_cash_refund_minor BETWEEN -900000000000000 AND 900000000000000)',
    'CHECK (cash_funding_minor BETWEEN -900000000000000 AND 900000000000000)',
    'CHECK (business_expense_minor BETWEEN -900000000000000 AND 900000000000000)',
    'CHECK (owner_withdrawal_minor BETWEEN -900000000000000 AND 900000000000000)',
    'CHECK (stock_shortage_minor BETWEEN -900000000000000 AND 900000000000000)',
    'CHECK (stock_surplus_minor BETWEEN -900000000000000 AND 900000000000000)',
    'CHECK (cash_shortage_minor BETWEEN -900000000000000 AND 900000000000000)',
    'CHECK (cash_surplus_minor BETWEEN -900000000000000 AND 900000000000000)',
  ];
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
    "CHECK (account_role IN ('inventory', 'supplier_payable', 'supplier_advance', 'cash', 'owner_capital', 'borrowing', 'sales_revenue', 'sales_returns', 'customer_receivable', 'customer_advance', 'cogs', 'stock_shortage_expense', 'stock_surplus_adjustment', 'cash_shortage_variance', 'cash_surplus_variance', 'business_expense', 'owner_withdrawal'))",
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
    OpeningBalanceRecords,
    OpeningCashEntries,
    OpeningPartyEntries,
    OpeningStockLines,
    InventoryMovements,
    PurchaseReturnLines,
    SaleReturnLines,
    DocumentLinks,
    CorrectionRecords,
    SupplierEntries,
    CashEntries,
    CashBalances,
    JournalEntries,
    JournalLines,
    SaleLines,
    CustomerEntries,
    StockReconciliationLines,
    CashReconciliations,
    ExpenseCategories,
    ExpenseEntries,
    OwnerWithdrawals,
    FinancialDailySummaries,
    FinancialReportAdjustments,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(
    super.e, {
    this.isEncrypted = false,
    this.backingFile,
    this.encryptionKey,
    this.diagnostics,
  });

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
    DiagnosticLogService? diagnostics,
  }) {
    if (passphrase.isEmpty) {
      throw const DatabaseFailure('empty_passphrase');
    }

    final executor = runInBackground
        ? NativeDatabase.createInBackground(
            file,
            setup: (rawDb) => _configureEncryptedRawDb(
              rawDb,
              passphrase,
              configureDurability: true,
            ),
          )
        : NativeDatabase(
            file,
            setup: (rawDb) => _configureEncryptedRawDb(
              rawDb,
              passphrase,
              configureDurability: true,
            ),
          );
    return AppDatabase(
      executor,
      isEncrypted: true,
      backingFile: file,
      encryptionKey: passphrase,
      diagnostics: diagnostics,
    );
  }

  final bool isEncrypted;

  /// Latest production schema. The Drift getter and backup manifest use the
  /// same value so app/database compatibility cannot drift silently.
  static const currentSchemaVersion = 9;

  /// Reads an existing encrypted file without constructing Drift or running
  /// migrations.
  static int readEncryptedSchemaVersion({
    required File file,
    required String passphrase,
  }) {
    sqlite.Database? rawDb;
    try {
      rawDb = sqlite.sqlite3.open(file.path, mode: sqlite.OpenMode.readOnly);
      _configureEncryptedRawDb(rawDb, passphrase, configureDurability: false);
      final value = rawDb.select('PRAGMA user_version').first.values.first;
      if (value is! int) {
        throw const DatabaseFailure('database_schema_version_invalid');
      }
      return value;
    } on DatabaseFailure {
      rethrow;
    } catch (_) {
      throw const DatabaseFailure('database_open_failed');
    } finally {
      rawDb?.close();
    }
  }

  /// The live file used by the production bootstrap, if this is file-backed.
  final File? backingFile;

  /// The key held only by the managed database lifetime.
  ///
  /// It is intentionally not serialized, logged or exposed through a
  /// presentation contract. Backup code uses it only to open a consistent
  /// SQLite snapshot.
  final String? encryptionKey;
  final DiagnosticLogService? diagnostics;

  /// Runs a bounded diagnostic operation without making logging a dependency
  /// of database correctness. Tests and isolated databases may omit logging.
  Future<T> runDiagnosticOperation<T>({
    required String module,
    required String eventCode,
    required Future<T> Function() action,
    Map<String, Object?> metadata = const {},
  }) {
    final logger = diagnostics;
    if (logger == null) return action();
    return logger.runOperation(
      module: module,
      eventCode: eventCode,
      action: action,
      metadata: metadata,
    );
  }

  @override
  int get schemaVersion => currentSchemaVersion;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await customStatement(
        'CREATE UNIQUE INDEX idx_product_units_one_base '
        'ON product_units(product_id) WHERE is_base = 1;',
      );
      await customStatement('''
        INSERT INTO expense_categories
          (code, name, normalized_name, active, is_system, created_at_epoch)
        VALUES
          ('fuel', 'Fuel', 'fuel', 1, 1, 0),
          ('transport_loading', 'Transport and loading', 'transport and loading', 1, 1, 0),
          ('vehicle_maintenance', 'Vehicle maintenance', 'vehicle maintenance', 1, 1, 0),
          ('work_meals', 'Work meals', 'work meals', 1, 1, 0),
          ('communications', 'Communications', 'communications', 1, 1, 0),
          ('other', 'Other', 'other', 1, 1, 0);
      ''');
    },
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await _migrateToVersion2();
      }
      if (from < 3) {
        await _migrateToVersion3(m);
      }
      if (from < 4) {
        await _migrateToVersion4();
      }
      if (from < 5) {
        await _migrateToVersion5();
      }
      if (from < 6) {
        await _migrateToVersion6();
      }
      if (from < 7) {
        await _migrateToVersion7();
      }
      if (from < 8) {
        await _migrateToVersion8();
      }
      if (from < 9) {
        await _migrateToVersion9();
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
        note TEXT NOT NULL DEFAULT '',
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

  Future<void> _migrateToVersion4() async {
    await customStatement('PRAGMA foreign_keys = OFF;');
    await customStatement('''
      CREATE TABLE financial_documents_v4 (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        external_id TEXT NOT NULL UNIQUE,
        operation_id TEXT NOT NULL UNIQUE REFERENCES operation_receipts(operation_id),
        document_type TEXT NOT NULL,
        supplier_id INTEGER REFERENCES catalog_parties(id),
        customer_id INTEGER REFERENCES catalog_parties(id),
        location_id INTEGER REFERENCES catalog_stock_locations(id),
        cashbox_code TEXT,
        currency_code TEXT NOT NULL,
        business_date INTEGER NOT NULL,
        effective_at_epoch INTEGER NOT NULL,
        posting_sequence INTEGER NOT NULL,
        gross_total_minor INTEGER NOT NULL,
        discount_total_minor INTEGER NOT NULL,
        net_total_minor INTEGER NOT NULL,
        paid_total_minor INTEGER NOT NULL,
        created_at_epoch INTEGER NOT NULL,
        posted_at_epoch INTEGER NOT NULL,
        note TEXT NOT NULL DEFAULT '',
        CHECK (document_type IN ('purchase', 'supplier_payment', 'cash_funding', 'sale', 'customer_collection')),
        CHECK (gross_total_minor >= 0),
        CHECK (discount_total_minor >= 0),
        CHECK (net_total_minor >= 0),
        CHECK (paid_total_minor >= 0),
        CHECK (discount_total_minor <= gross_total_minor),
        CHECK ((document_type IN ('purchase', 'sale') AND net_total_minor = gross_total_minor - discount_total_minor) OR (document_type IN ('supplier_payment', 'cash_funding', 'customer_collection') AND gross_total_minor = 0 AND discount_total_minor = 0 AND net_total_minor = paid_total_minor)),
        CHECK (document_type IN ('sale', 'customer_collection') OR paid_total_minor <= net_total_minor),
        CHECK (document_type <> 'sale' OR customer_id IS NOT NULL OR paid_total_minor = net_total_minor),
        CHECK (posting_sequence > 0)
      );
    ''');
    await customStatement('''
      INSERT INTO financial_documents_v4
        (id, external_id, operation_id, document_type, supplier_id, customer_id,
         location_id, cashbox_code, currency_code, business_date,
         effective_at_epoch, posting_sequence, gross_total_minor,
         discount_total_minor, net_total_minor, paid_total_minor,
         created_at_epoch, posted_at_epoch, note)
      SELECT id, external_id, operation_id, document_type, supplier_id, NULL,
             location_id, cashbox_code, currency_code, business_date,
             effective_at_epoch, posting_sequence, gross_total_minor,
             discount_total_minor, net_total_minor, paid_total_minor,
             created_at_epoch, posted_at_epoch, ''
      FROM financial_documents;
    ''');
    await customStatement('DROP TABLE financial_documents;');
    await customStatement(
      'ALTER TABLE financial_documents_v4 RENAME TO financial_documents;',
    );
    await customStatement(
      'CREATE INDEX idx_financial_documents_history ON financial_documents(effective_at_epoch, posting_sequence, id);',
    );
    await customStatement(
      'CREATE INDEX idx_financial_documents_supplier_history ON financial_documents(supplier_id, effective_at_epoch, posting_sequence, id);',
    );
    await customStatement(
      'CREATE INDEX idx_financial_documents_customer_history ON financial_documents(customer_id, effective_at_epoch, posting_sequence, id);',
    );

    await customStatement('''
      CREATE TABLE sale_lines (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        document_id INTEGER NOT NULL REFERENCES financial_documents(id),
        line_number INTEGER NOT NULL,
        source_line_id TEXT NOT NULL UNIQUE,
        product_id INTEGER NOT NULL REFERENCES catalog_products(id),
        unit_code TEXT NOT NULL,
        conversion_numerator INTEGER NOT NULL,
        conversion_denominator INTEGER NOT NULL,
        quantity_milli INTEGER NOT NULL,
        base_quantity_milli INTEGER NOT NULL,
        unit_price_minor INTEGER NOT NULL,
        gross_amount_minor INTEGER NOT NULL,
        discount_minor INTEGER NOT NULL,
        net_amount_minor INTEGER NOT NULL,
        cost_of_goods_sold_minor INTEGER NOT NULL,
        price_list_id INTEGER REFERENCES price_lists(id),
        price_list_code TEXT,
        price_list_kind TEXT,
        is_price_override INTEGER NOT NULL DEFAULT 0,
        currency_code TEXT NOT NULL,
        UNIQUE (document_id, line_number),
        CHECK (line_number > 0), CHECK (quantity_milli > 0),
        CHECK (base_quantity_milli > 0), CHECK (unit_price_minor > 0),
        CHECK (gross_amount_minor >= 0), CHECK (discount_minor >= 0),
        CHECK (net_amount_minor = gross_amount_minor - discount_minor),
        CHECK (cost_of_goods_sold_minor >= 0),
        CHECK (conversion_numerator > 0), CHECK (conversion_denominator > 0)
      );
    ''');
    await customStatement(
      'CREATE INDEX idx_sale_lines_product ON sale_lines(product_id, id);',
    );
    await customStatement('''
      CREATE TABLE customer_entries (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        document_id INTEGER NOT NULL REFERENCES financial_documents(id),
        party_id INTEGER NOT NULL REFERENCES catalog_parties(id),
        receivable_delta_minor INTEGER NOT NULL,
        credit_delta_minor INTEGER NOT NULL,
        entry_kind TEXT NOT NULL,
        effective_at_epoch INTEGER NOT NULL,
        posting_sequence INTEGER NOT NULL,
        created_at_epoch INTEGER NOT NULL,
        CHECK (receivable_delta_minor != 0 OR credit_delta_minor != 0)
      );
    ''');
    await customStatement(
      'CREATE INDEX idx_customer_entries_party_history ON customer_entries(party_id, effective_at_epoch, posting_sequence, id);',
    );

    await customStatement('''
      CREATE TABLE inventory_movements_v4 (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        document_id INTEGER NOT NULL REFERENCES financial_documents(id),
        purchase_line_id INTEGER REFERENCES purchase_lines(id),
        sale_line_id INTEGER REFERENCES sale_lines(id),
        source_line_id TEXT UNIQUE,
        product_id INTEGER NOT NULL REFERENCES catalog_products(id),
        location_id INTEGER NOT NULL REFERENCES catalog_stock_locations(id),
        quantity_delta_milli INTEGER NOT NULL,
        carrying_value_delta_minor INTEGER NOT NULL,
        created_at_epoch INTEGER NOT NULL,
        CHECK (quantity_delta_milli != 0),
        CHECK (purchase_line_id IS NOT NULL OR carrying_value_delta_minor <= 0),
        CHECK ((purchase_line_id IS NOT NULL) != (sale_line_id IS NOT NULL))
      );
    ''');
    await customStatement('''
      INSERT INTO inventory_movements_v4
        (id, document_id, purchase_line_id, sale_line_id, source_line_id,
         product_id, location_id, quantity_delta_milli,
         carrying_value_delta_minor, created_at_epoch)
      SELECT id, document_id, purchase_line_id, NULL, source_line_id,
             product_id, location_id, quantity_delta_milli,
             carrying_value_delta_minor, created_at_epoch
      FROM inventory_movements;
    ''');
    await customStatement('DROP TABLE inventory_movements;');
    await customStatement(
      'ALTER TABLE inventory_movements_v4 RENAME TO inventory_movements;',
    );
    await customStatement(
      'CREATE INDEX idx_inventory_movements_product_location ON inventory_movements(product_id, location_id, id);',
    );

    await customStatement('''
      CREATE TABLE journal_lines_v4 (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        journal_entry_id INTEGER NOT NULL REFERENCES journal_entries(id),
        line_number INTEGER NOT NULL,
        account_role TEXT NOT NULL,
        party_id INTEGER REFERENCES catalog_parties(id),
        debit_minor INTEGER NOT NULL,
        credit_minor INTEGER NOT NULL,
        UNIQUE (journal_entry_id, line_number),
        CHECK (account_role IN ('inventory', 'supplier_payable', 'supplier_advance', 'cash', 'owner_capital', 'borrowing', 'sales_revenue', 'customer_receivable', 'customer_advance', 'cogs')),
        CHECK (debit_minor >= 0), CHECK (credit_minor >= 0),
        CHECK ((debit_minor = 0) != (credit_minor = 0))
      );
    ''');
    await customStatement('''
      INSERT INTO journal_lines_v4
        (id, journal_entry_id, line_number, account_role, party_id,
         debit_minor, credit_minor)
      SELECT id, journal_entry_id, line_number, account_role, party_id,
             debit_minor, credit_minor
      FROM journal_lines;
    ''');
    await customStatement('DROP TABLE journal_lines;');
    await customStatement(
      'ALTER TABLE journal_lines_v4 RENAME TO journal_lines;',
    );
    await customStatement('PRAGMA foreign_keys = ON;');
  }

  Future<void> _migrateToVersion5() async {
    await customStatement('PRAGMA foreign_keys = OFF;');
    await customStatement('''
      CREATE TABLE financial_documents_v5 (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        external_id TEXT NOT NULL UNIQUE,
        operation_id TEXT NOT NULL UNIQUE REFERENCES operation_receipts(operation_id),
        document_type TEXT NOT NULL,
        supplier_id INTEGER REFERENCES catalog_parties(id),
        customer_id INTEGER REFERENCES catalog_parties(id),
        location_id INTEGER REFERENCES catalog_stock_locations(id),
        cashbox_code TEXT,
        currency_code TEXT NOT NULL,
        business_date INTEGER NOT NULL,
        effective_at_epoch INTEGER NOT NULL,
        posting_sequence INTEGER NOT NULL,
        gross_total_minor INTEGER NOT NULL,
        discount_total_minor INTEGER NOT NULL,
        net_total_minor INTEGER NOT NULL,
        paid_total_minor INTEGER NOT NULL,
        created_at_epoch INTEGER NOT NULL,
        posted_at_epoch INTEGER NOT NULL,
        note TEXT NOT NULL DEFAULT '',
        CHECK (document_type IN ('purchase', 'supplier_payment', 'cash_funding', 'sale', 'customer_collection', 'purchase_return', 'sale_return', 'return_correction')),
        CHECK (gross_total_minor >= 0), CHECK (discount_total_minor >= 0),
        CHECK (net_total_minor >= 0), CHECK (paid_total_minor >= 0),
        CHECK (discount_total_minor <= gross_total_minor),
        CHECK ((document_type IN ('purchase', 'sale', 'purchase_return', 'sale_return') AND net_total_minor = gross_total_minor - discount_total_minor) OR (document_type IN ('supplier_payment', 'cash_funding', 'customer_collection') AND gross_total_minor = 0 AND discount_total_minor = 0 AND net_total_minor = paid_total_minor)),
        CHECK (document_type IN ('sale', 'customer_collection', 'purchase_return', 'sale_return') OR paid_total_minor <= net_total_minor),
        CHECK (document_type <> 'sale' OR customer_id IS NOT NULL OR paid_total_minor = net_total_minor),
        CHECK (posting_sequence > 0)
      );
    ''');
    await customStatement('''
      INSERT INTO financial_documents_v5
        SELECT id, external_id, operation_id, document_type, supplier_id,
               customer_id, location_id, cashbox_code, currency_code,
               business_date, effective_at_epoch, posting_sequence,
               gross_total_minor, discount_total_minor, net_total_minor,
               paid_total_minor, created_at_epoch, posted_at_epoch, note
        FROM financial_documents;
    ''');
    await customStatement('DROP TABLE financial_documents;');
    await customStatement(
      'ALTER TABLE financial_documents_v5 RENAME TO financial_documents;',
    );
    await customStatement(
      'CREATE INDEX idx_financial_documents_history ON financial_documents(effective_at_epoch, posting_sequence, id);',
    );
    await customStatement(
      'CREATE INDEX idx_financial_documents_supplier_history ON financial_documents(supplier_id, effective_at_epoch, posting_sequence, id);',
    );
    await customStatement(
      'CREATE INDEX idx_financial_documents_customer_history ON financial_documents(customer_id, effective_at_epoch, posting_sequence, id);',
    );

    await customStatement('''
      CREATE TABLE purchase_return_lines (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        document_id INTEGER NOT NULL REFERENCES financial_documents(id),
        line_number INTEGER NOT NULL,
        return_line_id TEXT NOT NULL UNIQUE,
        source_purchase_line_id TEXT NOT NULL REFERENCES purchase_lines(source_line_id),
        product_id INTEGER NOT NULL REFERENCES catalog_products(id),
        unit_code TEXT NOT NULL,
        conversion_numerator INTEGER NOT NULL,
        conversion_denominator INTEGER NOT NULL,
        quantity_milli INTEGER NOT NULL,
        bonus_quantity_milli INTEGER NOT NULL,
        base_quantity_milli INTEGER NOT NULL,
        original_unit_price_minor INTEGER NOT NULL,
        original_discount_minor INTEGER NOT NULL,
        original_net_amount_minor INTEGER NOT NULL,
        settlement_minor INTEGER NOT NULL,
        carrying_value_minor INTEGER NOT NULL,
        currency_code TEXT NOT NULL,
        UNIQUE(document_id, line_number),
        CHECK(line_number > 0), CHECK(quantity_milli >= 0),
        CHECK(bonus_quantity_milli >= 0), CHECK(quantity_milli + bonus_quantity_milli > 0), CHECK(base_quantity_milli > 0),
        CHECK(original_unit_price_minor > 0), CHECK(original_discount_minor >= 0),
        CHECK(original_net_amount_minor >= 0), CHECK(settlement_minor >= 0),
        CHECK(carrying_value_minor >= 0), CHECK(conversion_numerator > 0),
        CHECK(conversion_denominator > 0)
      );
      CREATE INDEX idx_purchase_return_lines_source ON purchase_return_lines(source_purchase_line_id, id);
    ''');
    await customStatement('''
      CREATE TABLE sale_return_lines (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        document_id INTEGER NOT NULL REFERENCES financial_documents(id),
        line_number INTEGER NOT NULL,
        return_line_id TEXT NOT NULL UNIQUE,
        source_sale_line_id TEXT NOT NULL REFERENCES sale_lines(source_line_id),
        product_id INTEGER NOT NULL REFERENCES catalog_products(id),
        unit_code TEXT NOT NULL,
        conversion_numerator INTEGER NOT NULL,
        conversion_denominator INTEGER NOT NULL,
        quantity_milli INTEGER NOT NULL,
        base_quantity_milli INTEGER NOT NULL,
        original_unit_price_minor INTEGER NOT NULL,
        original_discount_minor INTEGER NOT NULL,
        original_net_amount_minor INTEGER NOT NULL,
        settlement_minor INTEGER NOT NULL,
        reversed_cost_minor INTEGER NOT NULL,
        currency_code TEXT NOT NULL,
        UNIQUE(document_id, line_number),
        CHECK(line_number > 0), CHECK(quantity_milli > 0), CHECK(base_quantity_milli > 0),
        CHECK(original_unit_price_minor > 0), CHECK(original_discount_minor >= 0),
        CHECK(original_net_amount_minor >= 0), CHECK(settlement_minor >= 0),
        CHECK(reversed_cost_minor >= 0), CHECK(conversion_numerator > 0),
        CHECK(conversion_denominator > 0)
      );
      CREATE INDEX idx_sale_return_lines_source ON sale_return_lines(source_sale_line_id, id);
    ''');
    await customStatement('''
      CREATE TABLE document_links (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        source_document_id INTEGER NOT NULL REFERENCES financial_documents(id),
        related_document_id INTEGER NOT NULL REFERENCES financial_documents(id),
        link_kind TEXT NOT NULL,
        UNIQUE(source_document_id, related_document_id, link_kind)
      );
      CREATE INDEX idx_document_links_source ON document_links(source_document_id, link_kind, id);
    ''');
    await customStatement('''
      CREATE TABLE inventory_movements_v5 (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        document_id INTEGER NOT NULL REFERENCES financial_documents(id),
        purchase_line_id INTEGER REFERENCES purchase_lines(id),
        sale_line_id INTEGER REFERENCES sale_lines(id),
        purchase_return_line_id INTEGER REFERENCES purchase_return_lines(id),
        sale_return_line_id INTEGER REFERENCES sale_return_lines(id),
        source_line_id TEXT UNIQUE,
        product_id INTEGER NOT NULL REFERENCES catalog_products(id),
        location_id INTEGER NOT NULL REFERENCES catalog_stock_locations(id),
        quantity_delta_milli INTEGER NOT NULL,
        carrying_value_delta_minor INTEGER NOT NULL,
        created_at_epoch INTEGER NOT NULL,
        CHECK(quantity_delta_milli != 0),
        CHECK(((purchase_line_id IS NOT NULL OR sale_return_line_id IS NOT NULL) AND carrying_value_delta_minor >= 0) OR ((sale_line_id IS NOT NULL OR purchase_return_line_id IS NOT NULL) AND carrying_value_delta_minor <= 0)),
        CHECK((purchase_line_id IS NOT NULL) + (sale_line_id IS NOT NULL) + (purchase_return_line_id IS NOT NULL) + (sale_return_line_id IS NOT NULL) = 1)
      );
      INSERT INTO inventory_movements_v5
        (id, document_id, purchase_line_id, sale_line_id, source_line_id,
         product_id, location_id, quantity_delta_milli, carrying_value_delta_minor,
         created_at_epoch)
      SELECT id, document_id, purchase_line_id, sale_line_id, source_line_id,
             product_id, location_id, quantity_delta_milli,
             carrying_value_delta_minor, created_at_epoch
      FROM inventory_movements;
      DROP TABLE inventory_movements;
      ALTER TABLE inventory_movements_v5 RENAME TO inventory_movements;
      CREATE INDEX idx_inventory_movements_product_location ON inventory_movements(product_id, location_id, id);
    ''');
    await customStatement('''
      CREATE TABLE journal_lines_v5 (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        journal_entry_id INTEGER NOT NULL REFERENCES journal_entries(id),
        line_number INTEGER NOT NULL,
        account_role TEXT NOT NULL,
        party_id INTEGER REFERENCES catalog_parties(id),
        debit_minor INTEGER NOT NULL,
        credit_minor INTEGER NOT NULL,
        UNIQUE(journal_entry_id, line_number),
        CHECK(account_role IN ('inventory', 'supplier_payable', 'supplier_advance', 'cash', 'owner_capital', 'borrowing', 'sales_revenue', 'sales_returns', 'customer_receivable', 'customer_advance', 'cogs')),
        CHECK(debit_minor >= 0), CHECK(credit_minor >= 0),
        CHECK((debit_minor = 0) != (credit_minor = 0))
      );
      INSERT INTO journal_lines_v5 SELECT * FROM journal_lines;
      DROP TABLE journal_lines;
      ALTER TABLE journal_lines_v5 RENAME TO journal_lines;
    ''');
    await customStatement('PRAGMA foreign_keys = ON;');
  }

  Future<void> _migrateToVersion6() async {
    await customStatement('PRAGMA foreign_keys = OFF;');
    await customStatement('''
      CREATE TABLE financial_documents_v6 (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        external_id TEXT NOT NULL UNIQUE,
        operation_id TEXT NOT NULL UNIQUE REFERENCES operation_receipts(operation_id),
        document_type TEXT NOT NULL,
        supplier_id INTEGER REFERENCES catalog_parties(id),
        customer_id INTEGER REFERENCES catalog_parties(id),
        location_id INTEGER REFERENCES catalog_stock_locations(id),
        cashbox_code TEXT,
        currency_code TEXT NOT NULL,
        business_date INTEGER NOT NULL,
        effective_at_epoch INTEGER NOT NULL,
        posting_sequence INTEGER NOT NULL,
        gross_total_minor INTEGER NOT NULL,
        discount_total_minor INTEGER NOT NULL,
        net_total_minor INTEGER NOT NULL,
        paid_total_minor INTEGER NOT NULL,
        created_at_epoch INTEGER NOT NULL,
        posted_at_epoch INTEGER NOT NULL,
        note TEXT NOT NULL DEFAULT '',
        CHECK (document_type IN ('purchase', 'supplier_payment', 'cash_funding', 'sale', 'customer_collection', 'purchase_return', 'sale_return', 'return_correction', 'stock_reconciliation', 'stock_adjustment', 'cash_reconciliation', 'cash_adjustment')),
        CHECK (gross_total_minor >= 0), CHECK (discount_total_minor >= 0),
        CHECK (net_total_minor >= 0), CHECK (paid_total_minor >= 0),
        CHECK (discount_total_minor <= gross_total_minor),
        CHECK ((document_type IN ('purchase', 'sale', 'purchase_return', 'sale_return', 'stock_reconciliation', 'stock_adjustment', 'cash_reconciliation', 'cash_adjustment') AND net_total_minor = gross_total_minor - discount_total_minor) OR (document_type IN ('supplier_payment', 'cash_funding', 'customer_collection') AND gross_total_minor = 0 AND discount_total_minor = 0 AND net_total_minor = paid_total_minor)),
        CHECK (document_type IN ('sale', 'customer_collection', 'purchase_return', 'sale_return') OR paid_total_minor <= net_total_minor),
        CHECK (document_type <> 'sale' OR customer_id IS NOT NULL OR paid_total_minor = net_total_minor),
        CHECK (posting_sequence > 0)
      );
      INSERT INTO financial_documents_v6
        SELECT id, external_id, operation_id, document_type, supplier_id,
               customer_id, location_id, cashbox_code, currency_code,
               business_date, effective_at_epoch, posting_sequence,
               gross_total_minor, discount_total_minor, net_total_minor,
               paid_total_minor, created_at_epoch, posted_at_epoch, note
        FROM financial_documents;
      DROP TABLE financial_documents;
      ALTER TABLE financial_documents_v6 RENAME TO financial_documents;
      CREATE INDEX idx_financial_documents_history ON financial_documents(effective_at_epoch, posting_sequence, id);
      CREATE INDEX idx_financial_documents_supplier_history ON financial_documents(supplier_id, effective_at_epoch, posting_sequence, id);
      CREATE INDEX idx_financial_documents_customer_history ON financial_documents(customer_id, effective_at_epoch, posting_sequence, id);
      CREATE INDEX idx_purchase_lines_document_product ON purchase_lines(document_id, product_id, id);
      CREATE INDEX idx_sale_lines_document_product ON sale_lines(document_id, product_id, id);
    ''');
    await customStatement('''
      CREATE INDEX idx_stock_balances_location_quantity
        ON stock_balances(location_id, quantity_milli, product_id);
    ''');
    await customStatement('''
      CREATE TABLE stock_reconciliation_lines (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        document_id INTEGER NOT NULL REFERENCES financial_documents(id),
        line_number INTEGER NOT NULL,
        product_id INTEGER NOT NULL REFERENCES catalog_products(id),
        location_id INTEGER NOT NULL REFERENCES catalog_stock_locations(id),
        unit_code TEXT NOT NULL,
        expected_quantity_milli INTEGER NOT NULL,
        actual_quantity_milli INTEGER,
        variance_quantity_milli INTEGER,
        expected_carrying_value_minor INTEGER NOT NULL,
        expected_source_sequence INTEGER NOT NULL,
        status TEXT NOT NULL,
        UNIQUE(document_id, line_number),
        UNIQUE(document_id, product_id),
        CHECK(line_number > 0), CHECK(expected_quantity_milli >= 0),
        CHECK(actual_quantity_milli IS NULL OR actual_quantity_milli >= 0),
        CHECK(variance_quantity_milli IS NULL OR variance_quantity_milli = actual_quantity_milli - expected_quantity_milli),
        CHECK(expected_carrying_value_minor >= 0), CHECK(expected_source_sequence >= 0),
        CHECK(status IN ('uncounted', 'counted', 'confirmed', 'adjusted'))
      );
      CREATE INDEX idx_stock_reconciliation_lines_product
        ON stock_reconciliation_lines(product_id, location_id, id);
      CREATE INDEX idx_stock_reconciliation_lines_document
        ON stock_reconciliation_lines(document_id, line_number);
    ''');
    await customStatement('''
      CREATE TABLE cash_reconciliations (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        document_id INTEGER NOT NULL UNIQUE REFERENCES financial_documents(id),
        cashbox_code TEXT NOT NULL,
        expected_balance_minor INTEGER NOT NULL,
        actual_balance_minor INTEGER NOT NULL,
        variance_minor INTEGER NOT NULL,
        expected_source_sequence INTEGER NOT NULL,
        status TEXT NOT NULL,
        CHECK(expected_balance_minor >= 0), CHECK(actual_balance_minor >= 0),
        CHECK(variance_minor = actual_balance_minor - expected_balance_minor),
        CHECK(expected_source_sequence >= 0),
        CHECK(status IN ('review', 'confirmed', 'adjusted'))
      );
      CREATE INDEX idx_cash_reconciliations_cashbox
        ON cash_reconciliations(cashbox_code, id);
    ''');
    await customStatement('PRAGMA foreign_keys = ON;');
  }

  Future<void> _migrateToVersion7() async {
    await customStatement('PRAGMA foreign_keys = OFF;');
    await customStatement('''
      CREATE TABLE inventory_movements_v7 (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        document_id INTEGER NOT NULL REFERENCES financial_documents(id),
        purchase_line_id INTEGER REFERENCES purchase_lines(id),
        sale_line_id INTEGER REFERENCES sale_lines(id),
        purchase_return_line_id INTEGER REFERENCES purchase_return_lines(id),
        sale_return_line_id INTEGER REFERENCES sale_return_lines(id),
        stock_reconciliation_line_id INTEGER REFERENCES stock_reconciliation_lines(id),
        source_line_id TEXT UNIQUE,
        product_id INTEGER NOT NULL REFERENCES catalog_products(id),
        location_id INTEGER NOT NULL REFERENCES catalog_stock_locations(id),
        quantity_delta_milli INTEGER NOT NULL,
        carrying_value_delta_minor INTEGER NOT NULL,
        created_at_epoch INTEGER NOT NULL,
        CHECK (quantity_delta_milli != 0),
        CHECK (stock_reconciliation_line_id IS NOT NULL OR ((purchase_line_id IS NOT NULL OR sale_return_line_id IS NOT NULL) AND carrying_value_delta_minor >= 0) OR ((sale_line_id IS NOT NULL OR purchase_return_line_id IS NOT NULL) AND carrying_value_delta_minor <= 0)),
        CHECK ((purchase_line_id IS NOT NULL) + (sale_line_id IS NOT NULL) + (purchase_return_line_id IS NOT NULL) + (sale_return_line_id IS NOT NULL) + (stock_reconciliation_line_id IS NOT NULL) = 1)
      );
      INSERT INTO inventory_movements_v7
        (id, document_id, purchase_line_id, sale_line_id,
         purchase_return_line_id, sale_return_line_id, source_line_id,
         product_id, location_id, quantity_delta_milli,
         carrying_value_delta_minor, created_at_epoch)
      SELECT id, document_id, purchase_line_id, sale_line_id,
             purchase_return_line_id, sale_return_line_id, source_line_id,
             product_id, location_id, quantity_delta_milli,
             carrying_value_delta_minor, created_at_epoch
      FROM inventory_movements;
      DROP TABLE inventory_movements;
      ALTER TABLE inventory_movements_v7 RENAME TO inventory_movements;
      CREATE INDEX idx_inventory_movements_product_location
        ON inventory_movements(product_id, location_id, id);
      CREATE INDEX idx_inventory_movements_reconciliation_line
        ON inventory_movements(stock_reconciliation_line_id);
    ''');
    await customStatement('''
      CREATE TABLE journal_lines_v7 (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        journal_entry_id INTEGER NOT NULL REFERENCES journal_entries(id),
        line_number INTEGER NOT NULL,
        account_role TEXT NOT NULL,
        party_id INTEGER REFERENCES catalog_parties(id),
        debit_minor INTEGER NOT NULL,
        credit_minor INTEGER NOT NULL,
        UNIQUE (journal_entry_id, line_number),
        CHECK (account_role IN ('inventory', 'supplier_payable', 'supplier_advance', 'cash', 'owner_capital', 'borrowing', 'sales_revenue', 'sales_returns', 'customer_receivable', 'customer_advance', 'cogs', 'stock_shortage_expense', 'stock_surplus_adjustment', 'cash_shortage_variance', 'cash_surplus_variance')),
        CHECK (debit_minor >= 0),
        CHECK (credit_minor >= 0),
        CHECK ((debit_minor = 0) != (credit_minor = 0))
      );
      INSERT INTO journal_lines_v7
        (id, journal_entry_id, line_number, account_role, party_id,
         debit_minor, credit_minor)
      SELECT id, journal_entry_id, line_number, account_role, party_id,
             debit_minor, credit_minor
      FROM journal_lines;
      DROP TABLE journal_lines;
      ALTER TABLE journal_lines_v7 RENAME TO journal_lines;
    ''');
    await customStatement('''
      ALTER TABLE stock_reconciliation_lines
        ADD COLUMN valuation_source TEXT;
    ''');
    await customStatement('''
      ALTER TABLE stock_reconciliation_lines
        ADD COLUMN valuation_source_event_id INTEGER REFERENCES purchase_price_events(id);
    ''');
    await customStatement('''
      ALTER TABLE stock_reconciliation_lines
        ADD COLUMN valuation_cost_minor INTEGER;
    ''');
    await customStatement('''
      ALTER TABLE stock_reconciliation_lines
        ADD COLUMN adjustment_document_id INTEGER REFERENCES financial_documents(id);
    ''');
    await customStatement('''
      ALTER TABLE stock_reconciliation_lines
        ADD COLUMN adjustment_movement_id INTEGER REFERENCES inventory_movements(id);
    ''');
    await customStatement('''
      ALTER TABLE stock_reconciliation_lines
        ADD COLUMN adjustment_journal_entry_id INTEGER REFERENCES journal_entries(id);
    ''');
    await customStatement('''
      ALTER TABLE cash_reconciliations
        ADD COLUMN adjustment_document_id INTEGER REFERENCES financial_documents(id);
    ''');
    await customStatement('''
      ALTER TABLE cash_reconciliations
        ADD COLUMN adjustment_cash_entry_id INTEGER REFERENCES cash_entries(id);
    ''');
    await customStatement('''
      ALTER TABLE cash_reconciliations
        ADD COLUMN adjustment_journal_entry_id INTEGER REFERENCES journal_entries(id);
    ''');
    await customStatement('PRAGMA foreign_keys = ON;');
  }

  Future<void> _migrateToVersion8() async {
    await customStatement('PRAGMA foreign_keys = OFF;');
    await customStatement('''
      CREATE TABLE financial_documents_v8 (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        external_id TEXT NOT NULL UNIQUE,
        operation_id TEXT NOT NULL UNIQUE REFERENCES operation_receipts(operation_id),
        document_type TEXT NOT NULL,
        supplier_id INTEGER REFERENCES catalog_parties(id),
        customer_id INTEGER REFERENCES catalog_parties(id),
        location_id INTEGER REFERENCES catalog_stock_locations(id),
        cashbox_code TEXT,
        currency_code TEXT NOT NULL,
        business_date INTEGER NOT NULL,
        effective_at_epoch INTEGER NOT NULL,
        posting_sequence INTEGER NOT NULL,
        gross_total_minor INTEGER NOT NULL,
        discount_total_minor INTEGER NOT NULL,
        net_total_minor INTEGER NOT NULL,
        paid_total_minor INTEGER NOT NULL,
        created_at_epoch INTEGER NOT NULL,
        posted_at_epoch INTEGER NOT NULL,
        note TEXT NOT NULL DEFAULT '',
        CHECK (document_type IN ('purchase', 'supplier_payment', 'cash_funding', 'sale', 'customer_collection', 'purchase_return', 'sale_return', 'return_correction', 'stock_reconciliation', 'stock_adjustment', 'cash_reconciliation', 'cash_adjustment', 'expense', 'owner_withdrawal')),
        CHECK (gross_total_minor >= 0), CHECK (discount_total_minor >= 0),
        CHECK (net_total_minor >= 0), CHECK (paid_total_minor >= 0),
        CHECK (discount_total_minor <= gross_total_minor),
        CHECK ((document_type IN ('purchase', 'sale', 'purchase_return', 'sale_return', 'stock_reconciliation', 'stock_adjustment', 'cash_reconciliation', 'cash_adjustment', 'expense', 'owner_withdrawal') AND net_total_minor = gross_total_minor - discount_total_minor) OR (document_type IN ('supplier_payment', 'cash_funding', 'customer_collection') AND gross_total_minor = 0 AND discount_total_minor = 0 AND net_total_minor = paid_total_minor)),
        CHECK (document_type IN ('sale', 'customer_collection') OR paid_total_minor <= net_total_minor),
        CHECK (document_type <> 'sale' OR customer_id IS NOT NULL OR paid_total_minor = net_total_minor),
        CHECK (posting_sequence > 0)
      );
      INSERT INTO financial_documents_v8 SELECT * FROM financial_documents;
      DROP TABLE financial_documents;
      ALTER TABLE financial_documents_v8 RENAME TO financial_documents;
      CREATE INDEX idx_financial_documents_history ON financial_documents(effective_at_epoch, posting_sequence, id);
      CREATE INDEX idx_financial_documents_supplier_history ON financial_documents(supplier_id, effective_at_epoch, posting_sequence, id);
      CREATE INDEX idx_financial_documents_customer_history ON financial_documents(customer_id, effective_at_epoch, posting_sequence, id);
    ''');
    await customStatement('''
      CREATE TABLE journal_lines_v8 (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        journal_entry_id INTEGER NOT NULL REFERENCES journal_entries(id),
        line_number INTEGER NOT NULL,
        account_role TEXT NOT NULL,
        party_id INTEGER REFERENCES catalog_parties(id),
        debit_minor INTEGER NOT NULL,
        credit_minor INTEGER NOT NULL,
        UNIQUE (journal_entry_id, line_number),
        CHECK (account_role IN ('inventory', 'supplier_payable', 'supplier_advance', 'cash', 'owner_capital', 'borrowing', 'sales_revenue', 'sales_returns', 'customer_receivable', 'customer_advance', 'cogs', 'stock_shortage_expense', 'stock_surplus_adjustment', 'cash_shortage_variance', 'cash_surplus_variance', 'business_expense', 'owner_withdrawal')),
        CHECK (debit_minor >= 0), CHECK (credit_minor >= 0),
        CHECK ((debit_minor = 0) != (credit_minor = 0))
      );
      INSERT INTO journal_lines_v8 SELECT * FROM journal_lines;
      DROP TABLE journal_lines;
      ALTER TABLE journal_lines_v8 RENAME TO journal_lines;
    ''');
    await customStatement('''
      CREATE TABLE expense_categories (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        code TEXT NOT NULL UNIQUE,
        name TEXT NOT NULL,
        normalized_name TEXT NOT NULL,
        active INTEGER NOT NULL DEFAULT 1,
        is_system INTEGER NOT NULL DEFAULT 0,
        created_at_epoch INTEGER NOT NULL,
        CHECK (length(trim(code)) > 0), CHECK (length(trim(name)) > 0)
      );
      CREATE INDEX idx_expense_categories_active_name
        ON expense_categories(active, normalized_name, id);
      INSERT INTO expense_categories (code, name, normalized_name, active, is_system, created_at_epoch)
      VALUES
        ('fuel', 'Fuel', 'fuel', 1, 1, 0),
        ('transport_loading', 'Transport and loading', 'transport and loading', 1, 1, 0),
        ('vehicle_maintenance', 'Vehicle maintenance', 'vehicle maintenance', 1, 1, 0),
        ('work_meals', 'Work meals', 'work meals', 1, 1, 0),
        ('communications', 'Communications', 'communications', 1, 1, 0),
        ('other', 'Other', 'other', 1, 1, 0);
    ''');
    await customStatement('''
      CREATE TABLE expense_entries (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        document_id INTEGER NOT NULL UNIQUE REFERENCES financial_documents(id),
        category_id INTEGER NOT NULL REFERENCES expense_categories(id),
        category_code_snapshot TEXT NOT NULL,
        category_name_snapshot TEXT NOT NULL,
        cashbox_code TEXT NOT NULL,
        amount_minor INTEGER NOT NULL,
        currency_code TEXT NOT NULL,
        business_date INTEGER NOT NULL,
        effective_at_epoch INTEGER NOT NULL,
        note TEXT NOT NULL DEFAULT '',
        created_at_epoch INTEGER NOT NULL,
        CHECK (amount_minor > 0),
        CHECK (length(trim(category_code_snapshot)) > 0),
        CHECK (length(trim(category_name_snapshot)) > 0)
      );
      CREATE INDEX idx_expense_entries_date_category
        ON expense_entries(business_date, category_id, id);
      CREATE TABLE owner_withdrawals (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        document_id INTEGER NOT NULL UNIQUE REFERENCES financial_documents(id),
        cashbox_code TEXT NOT NULL,
        amount_minor INTEGER NOT NULL,
        currency_code TEXT NOT NULL,
        business_date INTEGER NOT NULL,
        effective_at_epoch INTEGER NOT NULL,
        note TEXT NOT NULL DEFAULT '',
        created_at_epoch INTEGER NOT NULL,
        CHECK (amount_minor > 0)
      );
      CREATE INDEX idx_owner_withdrawals_date
        ON owner_withdrawals(business_date, id);
    ''');
    await customStatement('''
      CREATE TABLE financial_daily_summaries (
        business_date INTEGER PRIMARY KEY,
        gross_sales_minor INTEGER NOT NULL DEFAULT 0,
        sales_discount_minor INTEGER NOT NULL DEFAULT 0,
        sales_return_minor INTEGER NOT NULL DEFAULT 0,
        net_cogs_minor INTEGER NOT NULL DEFAULT 0,
        cogs_reversed_minor INTEGER NOT NULL DEFAULT 0,
        purchase_net_minor INTEGER NOT NULL DEFAULT 0,
        purchase_return_settlement_minor INTEGER NOT NULL DEFAULT 0,
        sales_cash_inflow_minor INTEGER NOT NULL DEFAULT 0,
        customer_collection_minor INTEGER NOT NULL DEFAULT 0,
        purchase_cash_outflow_minor INTEGER NOT NULL DEFAULT 0,
        supplier_payment_minor INTEGER NOT NULL DEFAULT 0,
        sale_return_cash_refund_minor INTEGER NOT NULL DEFAULT 0,
        purchase_return_cash_refund_minor INTEGER NOT NULL DEFAULT 0,
        cash_funding_minor INTEGER NOT NULL DEFAULT 0,
        business_expense_minor INTEGER NOT NULL DEFAULT 0,
        owner_withdrawal_minor INTEGER NOT NULL DEFAULT 0,
        stock_shortage_minor INTEGER NOT NULL DEFAULT 0,
        stock_surplus_minor INTEGER NOT NULL DEFAULT 0,
        cash_shortage_minor INTEGER NOT NULL DEFAULT 0,
        cash_surplus_minor INTEGER NOT NULL DEFAULT 0,
        updated_at_epoch INTEGER NOT NULL,
        CHECK (gross_sales_minor >= 0),
        CHECK (sales_discount_minor >= 0),
        CHECK (sales_return_minor >= 0),
        CHECK (net_cogs_minor >= 0),
        CHECK (cogs_reversed_minor >= 0),
        CHECK (purchase_net_minor >= 0),
        CHECK (purchase_return_settlement_minor >= 0),
        CHECK (sales_cash_inflow_minor >= 0),
        CHECK (customer_collection_minor >= 0),
        CHECK (purchase_cash_outflow_minor >= 0),
        CHECK (supplier_payment_minor >= 0),
        CHECK (sale_return_cash_refund_minor >= 0),
        CHECK (purchase_return_cash_refund_minor >= 0),
        CHECK (cash_funding_minor >= 0),
        CHECK (business_expense_minor >= 0),
        CHECK (owner_withdrawal_minor >= 0),
        CHECK (stock_shortage_minor >= 0),
        CHECK (stock_surplus_minor >= 0),
        CHECK (cash_shortage_minor >= 0),
        CHECK (cash_surplus_minor >= 0)
      );
    ''');
    await _backfillFinancialDailySummaries();
    await customStatement('PRAGMA foreign_keys = ON;');
  }

  Future<void> _migrateToVersion9() async {
    await customStatement('PRAGMA foreign_keys = OFF;');
    await customStatement('''
      CREATE TABLE financial_documents_v9 (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        external_id TEXT NOT NULL UNIQUE,
        operation_id TEXT NOT NULL UNIQUE REFERENCES operation_receipts(operation_id),
        document_type TEXT NOT NULL,
        supplier_id INTEGER REFERENCES catalog_parties(id),
        customer_id INTEGER REFERENCES catalog_parties(id),
        location_id INTEGER REFERENCES catalog_stock_locations(id),
        cashbox_code TEXT,
        currency_code TEXT NOT NULL,
        business_date INTEGER NOT NULL,
        effective_at_epoch INTEGER NOT NULL,
        posting_sequence INTEGER NOT NULL,
        gross_total_minor INTEGER NOT NULL,
        discount_total_minor INTEGER NOT NULL,
        net_total_minor INTEGER NOT NULL,
        paid_total_minor INTEGER NOT NULL,
        created_at_epoch INTEGER NOT NULL,
        posted_at_epoch INTEGER NOT NULL,
        note TEXT NOT NULL DEFAULT '',
        CHECK (document_type IN ('purchase', 'supplier_payment', 'cash_funding', 'sale', 'customer_collection', 'purchase_return', 'sale_return', 'return_correction', 'stock_reconciliation', 'stock_adjustment', 'cash_reconciliation', 'cash_adjustment', 'expense', 'owner_withdrawal', 'opening_cash', 'opening_stock', 'opening_party')),
        CHECK (gross_total_minor >= 0), CHECK (discount_total_minor >= 0),
        CHECK (net_total_minor >= 0), CHECK (paid_total_minor >= 0),
        CHECK (discount_total_minor <= gross_total_minor),
        CHECK ((document_type IN ('purchase', 'sale', 'purchase_return', 'sale_return', 'return_correction', 'stock_reconciliation', 'stock_adjustment', 'cash_reconciliation', 'cash_adjustment', 'expense', 'owner_withdrawal', 'opening_cash', 'opening_stock', 'opening_party') AND net_total_minor = gross_total_minor - discount_total_minor) OR (document_type IN ('supplier_payment', 'cash_funding', 'customer_collection') AND gross_total_minor = 0 AND discount_total_minor = 0 AND net_total_minor = paid_total_minor)),
        CHECK (document_type IN ('sale', 'customer_collection') OR paid_total_minor <= net_total_minor),
        CHECK (document_type <> 'sale' OR customer_id IS NOT NULL OR paid_total_minor = net_total_minor),
        CHECK (posting_sequence > 0)
      );
      INSERT INTO financial_documents_v9 SELECT * FROM financial_documents;
      DROP TABLE financial_documents;
      ALTER TABLE financial_documents_v9 RENAME TO financial_documents;
      CREATE INDEX idx_financial_documents_history ON financial_documents(effective_at_epoch, posting_sequence, id);
      CREATE INDEX idx_financial_documents_supplier_history ON financial_documents(supplier_id, effective_at_epoch, posting_sequence, id);
      CREATE INDEX idx_financial_documents_customer_history ON financial_documents(customer_id, effective_at_epoch, posting_sequence, id);
    ''');
    await customStatement('''
      CREATE TABLE opening_balance_records (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        document_id INTEGER NOT NULL REFERENCES financial_documents(id),
        scope_type TEXT NOT NULL,
        scope_key TEXT NOT NULL,
        UNIQUE(scope_type, scope_key),
        CHECK(scope_type IN ('cash', 'stock', 'party')),
        CHECK(length(trim(scope_key)) > 0)
      );
      CREATE INDEX idx_opening_balance_records_document ON opening_balance_records(document_id);
      CREATE TABLE opening_cash_entries (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        document_id INTEGER NOT NULL UNIQUE REFERENCES financial_documents(id),
        cashbox_code TEXT NOT NULL,
        amount_minor INTEGER NOT NULL,
        currency_code TEXT NOT NULL,
        business_date INTEGER NOT NULL,
        effective_at_epoch INTEGER NOT NULL,
        created_at_epoch INTEGER NOT NULL,
        CHECK(amount_minor > 0)
      );
      CREATE TABLE opening_party_entries (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        document_id INTEGER NOT NULL UNIQUE REFERENCES financial_documents(id),
        party_id INTEGER NOT NULL REFERENCES catalog_parties(id),
        direction TEXT NOT NULL,
        amount_minor INTEGER NOT NULL,
        currency_code TEXT NOT NULL,
        business_date INTEGER NOT NULL,
        effective_at_epoch INTEGER NOT NULL,
        created_at_epoch INTEGER NOT NULL,
        CHECK(direction IN ('customer_receivable', 'customer_credit', 'supplier_payable', 'supplier_advance')),
        CHECK(amount_minor > 0)
      );
      CREATE TABLE opening_stock_lines (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        document_id INTEGER NOT NULL REFERENCES financial_documents(id),
        line_number INTEGER NOT NULL,
        source_line_id TEXT NOT NULL UNIQUE,
        product_id INTEGER NOT NULL REFERENCES catalog_products(id),
        location_id INTEGER NOT NULL REFERENCES catalog_stock_locations(id),
        unit_code TEXT NOT NULL,
        conversion_numerator INTEGER NOT NULL,
        conversion_denominator INTEGER NOT NULL,
        quantity_milli INTEGER NOT NULL,
        base_quantity_milli INTEGER NOT NULL,
        acquisition_value_minor INTEGER NOT NULL,
        currency_code TEXT NOT NULL,
        UNIQUE(document_id, line_number), UNIQUE(document_id, product_id),
        CHECK(line_number > 0), CHECK(quantity_milli > 0), CHECK(base_quantity_milli > 0),
        CHECK(acquisition_value_minor > 0), CHECK(conversion_numerator > 0), CHECK(conversion_denominator > 0)
      );
      CREATE INDEX idx_opening_stock_lines_product_location ON opening_stock_lines(product_id, location_id, id);
    ''');
    await customStatement('''
      CREATE TABLE inventory_movements_v9 (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        document_id INTEGER NOT NULL REFERENCES financial_documents(id),
        purchase_line_id INTEGER REFERENCES purchase_lines(id),
        sale_line_id INTEGER REFERENCES sale_lines(id),
        purchase_return_line_id INTEGER REFERENCES purchase_return_lines(id),
        sale_return_line_id INTEGER REFERENCES sale_return_lines(id),
        stock_reconciliation_line_id INTEGER REFERENCES stock_reconciliation_lines(id),
        opening_stock_line_id INTEGER REFERENCES opening_stock_lines(id),
        correction_document_id INTEGER REFERENCES financial_documents(id),
        source_line_id TEXT UNIQUE,
        product_id INTEGER NOT NULL REFERENCES catalog_products(id),
        location_id INTEGER NOT NULL REFERENCES catalog_stock_locations(id),
        quantity_delta_milli INTEGER NOT NULL,
        carrying_value_delta_minor INTEGER NOT NULL,
        created_at_epoch INTEGER NOT NULL,
        CHECK(quantity_delta_milli != 0),
        CHECK(stock_reconciliation_line_id IS NOT NULL OR opening_stock_line_id IS NOT NULL OR correction_document_id IS NOT NULL OR ((purchase_line_id IS NOT NULL OR sale_return_line_id IS NOT NULL) AND carrying_value_delta_minor >= 0) OR ((sale_line_id IS NOT NULL OR purchase_return_line_id IS NOT NULL) AND carrying_value_delta_minor <= 0)),
        CHECK((purchase_line_id IS NOT NULL) + (sale_line_id IS NOT NULL) + (purchase_return_line_id IS NOT NULL) + (sale_return_line_id IS NOT NULL) + (stock_reconciliation_line_id IS NOT NULL) + (opening_stock_line_id IS NOT NULL) + (correction_document_id IS NOT NULL) = 1)
      );
      INSERT INTO inventory_movements_v9
        (id, document_id, purchase_line_id, sale_line_id, purchase_return_line_id,
         sale_return_line_id, stock_reconciliation_line_id, source_line_id,
         product_id, location_id, quantity_delta_milli, carrying_value_delta_minor,
         created_at_epoch)
      SELECT id, document_id, purchase_line_id, sale_line_id, purchase_return_line_id,
         sale_return_line_id, stock_reconciliation_line_id, source_line_id,
         product_id, location_id, quantity_delta_milli, carrying_value_delta_minor,
         created_at_epoch
      FROM inventory_movements;
      DROP TABLE inventory_movements;
      ALTER TABLE inventory_movements_v9 RENAME TO inventory_movements;
      CREATE INDEX idx_inventory_movements_product_location ON inventory_movements(product_id, location_id, id);
      CREATE INDEX idx_inventory_movements_reconciliation_line ON inventory_movements(stock_reconciliation_line_id);
      CREATE INDEX idx_inventory_movements_opening_line ON inventory_movements(opening_stock_line_id);
      CREATE INDEX idx_inventory_movements_correction_document ON inventory_movements(correction_document_id);
    ''');
    await customStatement('''
      CREATE TABLE supplier_entries_v9 (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        document_id INTEGER NOT NULL REFERENCES financial_documents(id),
        party_id INTEGER NOT NULL REFERENCES catalog_parties(id),
        payable_delta_minor INTEGER NOT NULL,
        advance_delta_minor INTEGER NOT NULL,
        entry_kind TEXT NOT NULL,
        created_at_epoch INTEGER NOT NULL,
        CHECK(payable_delta_minor != 0 OR advance_delta_minor != 0),
        CHECK(advance_delta_minor >= 0 OR entry_kind IN ('supplier_payment', 'correction_reversal'))
      );
      INSERT INTO supplier_entries_v9 SELECT * FROM supplier_entries;
      DROP TABLE supplier_entries;
      ALTER TABLE supplier_entries_v9 RENAME TO supplier_entries;
      CREATE INDEX idx_supplier_entries_party_history ON supplier_entries(party_id, id);
    ''');
    await customStatement('''
      CREATE TABLE correction_records (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        operation_id TEXT NOT NULL UNIQUE REFERENCES operation_receipts(operation_id),
        original_document_id INTEGER NOT NULL UNIQUE REFERENCES financial_documents(id),
        reversal_document_id INTEGER NOT NULL UNIQUE REFERENCES financial_documents(id),
        replacement_document_id INTEGER REFERENCES financial_documents(id),
        correction_kind TEXT NOT NULL,
        status TEXT NOT NULL,
        reason TEXT NOT NULL,
        business_date INTEGER NOT NULL,
        created_at_epoch INTEGER NOT NULL,
        CHECK(correction_kind IN ('cancel', 'replace')),
        CHECK(status = 'committed'),
        CHECK(correction_kind = 'replace' OR replacement_document_id IS NULL)
      );
      CREATE INDEX idx_correction_records_original ON correction_records(original_document_id);
      CREATE TABLE financial_report_adjustments (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        correction_document_id INTEGER NOT NULL UNIQUE REFERENCES financial_documents(id),
        business_date INTEGER NOT NULL,
        gross_sales_minor INTEGER NOT NULL DEFAULT 0,
        sales_discount_minor INTEGER NOT NULL DEFAULT 0,
        sales_return_minor INTEGER NOT NULL DEFAULT 0,
        net_cogs_minor INTEGER NOT NULL DEFAULT 0,
        cogs_reversed_minor INTEGER NOT NULL DEFAULT 0,
        purchase_net_minor INTEGER NOT NULL DEFAULT 0,
        purchase_return_settlement_minor INTEGER NOT NULL DEFAULT 0,
        sales_cash_inflow_minor INTEGER NOT NULL DEFAULT 0,
        customer_collection_minor INTEGER NOT NULL DEFAULT 0,
        purchase_cash_outflow_minor INTEGER NOT NULL DEFAULT 0,
        supplier_payment_minor INTEGER NOT NULL DEFAULT 0,
        sale_return_cash_refund_minor INTEGER NOT NULL DEFAULT 0,
        purchase_return_cash_refund_minor INTEGER NOT NULL DEFAULT 0,
        cash_funding_minor INTEGER NOT NULL DEFAULT 0,
        business_expense_minor INTEGER NOT NULL DEFAULT 0,
        owner_withdrawal_minor INTEGER NOT NULL DEFAULT 0,
        stock_shortage_minor INTEGER NOT NULL DEFAULT 0,
        stock_surplus_minor INTEGER NOT NULL DEFAULT 0,
        cash_shortage_minor INTEGER NOT NULL DEFAULT 0,
        cash_surplus_minor INTEGER NOT NULL DEFAULT 0
      );
      CREATE INDEX idx_financial_report_adjustments_date ON financial_report_adjustments(business_date, id);
    ''');
    await customStatement('PRAGMA foreign_keys = ON;');
  }

  Future<void> _backfillFinancialDailySummaries() async {
    await customStatement('''
      INSERT INTO financial_daily_summaries (
        business_date, gross_sales_minor, sales_discount_minor,
        sales_return_minor, net_cogs_minor, cogs_reversed_minor,
        purchase_net_minor, purchase_return_settlement_minor,
        sales_cash_inflow_minor, customer_collection_minor,
        purchase_cash_outflow_minor, supplier_payment_minor,
        sale_return_cash_refund_minor, purchase_return_cash_refund_minor,
        cash_funding_minor, business_expense_minor, owner_withdrawal_minor,
        stock_shortage_minor, stock_surplus_minor, cash_shortage_minor,
        cash_surplus_minor, updated_at_epoch
      )
      SELECT business_date, SUM(gross_sales_minor), SUM(sales_discount_minor),
        SUM(sales_return_minor), SUM(net_cogs_minor), SUM(cogs_reversed_minor),
        SUM(purchase_net_minor), SUM(purchase_return_settlement_minor),
        SUM(sales_cash_inflow_minor), SUM(customer_collection_minor),
        SUM(purchase_cash_outflow_minor), SUM(supplier_payment_minor),
        SUM(sale_return_cash_refund_minor), SUM(purchase_return_cash_refund_minor),
        SUM(cash_funding_minor), 0, 0, SUM(stock_shortage_minor),
        SUM(stock_surplus_minor), SUM(cash_shortage_minor), SUM(cash_surplus_minor),
        strftime('%s', 'now') * 1000
      FROM (
        SELECT d.business_date,
          CASE WHEN d.document_type = 'sale' THEN d.gross_total_minor ELSE 0 END AS gross_sales_minor,
          CASE WHEN d.document_type = 'sale' THEN d.discount_total_minor ELSE 0 END AS sales_discount_minor,
          CASE WHEN d.document_type = 'sale_return' THEN COALESCE((SELECT SUM(settlement_minor) FROM sale_return_lines WHERE document_id = d.id), 0) ELSE 0 END AS sales_return_minor,
          CASE WHEN d.document_type = 'sale' THEN COALESCE((SELECT SUM(cost_of_goods_sold_minor) FROM sale_lines WHERE document_id = d.id), 0) ELSE 0 END AS net_cogs_minor,
          CASE WHEN d.document_type = 'sale_return' THEN COALESCE((SELECT SUM(reversed_cost_minor) FROM sale_return_lines WHERE document_id = d.id), 0) ELSE 0 END AS cogs_reversed_minor,
          CASE WHEN d.document_type = 'purchase' THEN d.net_total_minor ELSE 0 END AS purchase_net_minor,
          CASE WHEN d.document_type = 'purchase_return' THEN COALESCE((SELECT SUM(settlement_minor) FROM purchase_return_lines WHERE document_id = d.id), 0) ELSE 0 END AS purchase_return_settlement_minor,
          COALESCE((SELECT SUM(CASE WHEN entry_kind = 'sale_receipt' AND delta_minor > 0 THEN delta_minor ELSE 0 END) FROM cash_entries WHERE document_id = d.id), 0) AS sales_cash_inflow_minor,
          COALESCE((SELECT SUM(CASE WHEN entry_kind = 'customer_collection' AND delta_minor > 0 THEN delta_minor ELSE 0 END) FROM cash_entries WHERE document_id = d.id), 0) AS customer_collection_minor,
          COALESCE((SELECT SUM(CASE WHEN entry_kind = 'purchase_payment' AND delta_minor < 0 THEN -delta_minor ELSE 0 END) FROM cash_entries WHERE document_id = d.id), 0) AS purchase_cash_outflow_minor,
          COALESCE((SELECT SUM(CASE WHEN entry_kind = 'supplier_payment' AND delta_minor < 0 THEN -delta_minor ELSE 0 END) FROM cash_entries WHERE document_id = d.id), 0) AS supplier_payment_minor,
          COALESCE((SELECT SUM(CASE WHEN entry_kind = 'customer_return_cash_refund' AND delta_minor < 0 THEN -delta_minor ELSE 0 END) FROM cash_entries WHERE document_id = d.id), 0) AS sale_return_cash_refund_minor,
          COALESCE((SELECT SUM(CASE WHEN entry_kind = 'supplier_return_cash_refund' AND delta_minor < 0 THEN -delta_minor ELSE 0 END) FROM cash_entries WHERE document_id = d.id), 0) AS purchase_return_cash_refund_minor,
          COALESCE((SELECT SUM(CASE WHEN entry_kind = 'cash_funding' AND delta_minor > 0 THEN delta_minor ELSE 0 END) FROM cash_entries WHERE document_id = d.id), 0) AS cash_funding_minor,
          COALESCE((SELECT SUM(CASE WHEN account_role = 'stock_shortage_expense' THEN CASE WHEN debit_minor > 0 THEN debit_minor ELSE credit_minor END ELSE 0 END) FROM journal_lines WHERE journal_entry_id IN (SELECT id FROM journal_entries WHERE document_id = d.id)), 0) AS stock_shortage_minor,
          COALESCE((SELECT SUM(CASE WHEN account_role = 'stock_surplus_adjustment' THEN CASE WHEN debit_minor > 0 THEN debit_minor ELSE credit_minor END ELSE 0 END) FROM journal_lines WHERE journal_entry_id IN (SELECT id FROM journal_entries WHERE document_id = d.id)), 0) AS stock_surplus_minor,
          COALESCE((SELECT SUM(CASE WHEN account_role = 'cash_shortage_variance' THEN CASE WHEN debit_minor > 0 THEN debit_minor ELSE credit_minor END ELSE 0 END) FROM journal_lines WHERE journal_entry_id IN (SELECT id FROM journal_entries WHERE document_id = d.id)), 0) AS cash_shortage_minor,
          COALESCE((SELECT SUM(CASE WHEN account_role = 'cash_surplus_variance' THEN CASE WHEN debit_minor > 0 THEN debit_minor ELSE credit_minor END ELSE 0 END) FROM journal_lines WHERE journal_entry_id IN (SELECT id FROM journal_entries WHERE document_id = d.id)), 0) AS cash_surplus_minor
        FROM financial_documents d
      ) GROUP BY business_date;
    ''');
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

void _configureEncryptedRawDb(
  sqlite.Database rawDb,
  String passphrase, {
  required bool configureDurability,
}) {
  final escaped = passphrase.replaceAll("'", "''");
  rawDb.execute("PRAGMA key = '$escaped';");
  final cipherRows = rawDb.select('PRAGMA cipher;');
  if (cipherRows.isEmpty || cipherRows.first.values.first == null) {
    throw const DatabaseFailure('encryption_unavailable');
  }
  rawDb.select('SELECT count(*) FROM sqlite_master;');
  if (configureDurability) {
    rawDb.execute('PRAGMA foreign_keys = ON;');
    rawDb.execute('PRAGMA journal_mode = WAL;');
    rawDb.execute('PRAGMA synchronous = FULL;');
  }
}
