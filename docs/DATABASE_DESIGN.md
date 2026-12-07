# Tagerly production database design

**Status:** Phase 3.8 opening balances, safe corrections and rebuildable report projections implemented on schema v9 with encrypted host/integration evidence; backup/restore and Android acceptance remain gated.
**Database:** one managed encrypted Drift/SQLite database per local activity, using the existing `NativeDatabase`/SQLite3MultipleCiphers direction after Android verification.
**Authority:** business rules and decisions in the sibling Phase 2 documents.

## 1. Design goals and boundaries

- Preserve immutable economic history and rebuildable projections. A projection is never the only record of a sale, purchase, payment, return, count or correction.
- Keep the schema generic: products, units, suppliers, customers and stock locations are data, not hardcoded vehicle/factory concepts.
- Use stable text IDs (UUID/ULID generated locally), integer money minor units, fixed-point quantities and explicit currency/scale columns. SQLite `INTEGER` signed 64-bit bounds are validated in Dart before writes.
- Keep `operation_id` separate from user-facing document numbers. Document numbers are display identifiers and cannot provide idempotency.
- Q-01 is resolved to trader-owned purchases. Q-03–Q-09 and Q-11/Q-14 policy fields remain explicit and nullable/typed rather than guessed.
- The disposable `ProofDatabase` remains isolated. It is evidence for transaction/encryption shape, not this production schema.

## 1.1 Phase 3.1 through Phase 3.8 implementation boundary

The backend foundation now contains a small query-driven relational slice in
`lib/data/database/app_database.dart`. It is deliberately not wired to UI. Phase
3.2 had no live purchase/sale command. Phases 3.3–3.6 now add the approved
purchase, sale/collection, safe source-linked return and reconciliation snapshot
slices while keeping
unsupported corrections and unresolved exceptional variance policies out of scope:

- `catalog_products` and `product_units` hold product identity and exact unit
  conversion data. Product search uses the normalized-name/id index while the
  source name remains unchanged.
- `catalog_parties`, `catalog_stock_locations`, `stock_balances` and
  `party_balances` establish explicit foreign-keyed master/projection shapes.
- `document_summaries` provides a selected-column history projection with a
  stable keyset cursor `(effective_at_epoch, posting_sequence, id)`.
- `operation_receipts` owns whole-operation idempotency and payload identity.
  `purchase_price_events` keeps source-line uniqueness only, so one purchase
  operation can contain repeated products and multiple lines.
- `purchase_price_events` snapshots original unit, rational conversion and
  rational base-unit-equivalent price. `is_commercial` keeps gift-only facts
  historical without allowing them to replace the latest commercial price.
- `latest_product_purchase_prices` is a rebuildable one-row-per-product
  projection. It is refreshed from the newest non-reversed commercial event
  ordered by effective business time, posting sequence and stable event ID. A
  later valid purchase changes this projection only; it never updates an old
  fact or a historical price/cost snapshot. Reversal metadata is audited in
  `purchase_price_reversals` and facts are never deleted.
- Product and party masters have normalized code/name search keys and bounded
  cursor-page contracts. Price lists store unit-specific prices without
  rewriting purchase facts. Default-location activation is explicit.

The current contract calls `actual_unit_price_minor` the latest actual purchase
price: the agreed unit price on the most recent valid posted purchase line. It
does not dilute that value with an invoice-wide discount or free-quantity
allocation. `line_net_amount_minor` and `received_quantity_milli` are retained
beside it so a future presentation contract can expose a practical value while
internal costing remains exact. This distinction does not change historical
facts; Q-05 is selected and used for the production sale/COGS slice.

The schema uses local integer primary keys for compact joins, explicit source
line and operation keys, foreign keys enabled at open, and Drift `CHECK`
constraints for non-negative values, positive received quantities and valid
unit conversion. Schema version 7 has incremental migrations from the Phase
3.1/v1 shape, including operation receipts, historical conversion columns,
search keys and the production posting tables. `AppDatabase.encryptedFile` validates sqlite3mc, rejects wrong or
missing keys and configures WAL/FULL; Android key provisioning and packaging
  remain separate release gates. Production purchase, supplier payment and
  explicit cash funding, sale, customer collection, safe returns and
  reconciliation snapshots now use schema v9 and the same transaction
  boundary. Phase 3.6.1 adds adjustment references on reconciliation rows,
  reconciliation-linked inventory movements and dedicated journal roles.
  Phase 3.7 adds expense categories and immutable category snapshots, owner
  withdrawals, and a daily financial summary projection rebuilt from canonical
  documents, cash entries, journal lines and sale/return facts. Phase 3.8 adds
  opening-balance source tables, independent duplicate guards, correction
  lifecycle links, signed report adjustments and schema v9 migration support.

Schema v4 adds customer sale columns, `sale_lines`, `customer_entries`, signed
outbound inventory movements and customer journal roles. Schema v3 adds
`financial_documents`, `purchase_lines`,
`inventory_movements`, `supplier_entries`, `cash_entries`, `cash_balances`,
`journal_entries` and `journal_lines`, plus the operation receipt's result
document link. Schema v5 adds `purchase_return_lines`, `sale_return_lines`,
`document_links`, return-aware inventory movements and the `sales_returns`
journal role. Purchase and return lines are unique by both document/line
number and source line ID; repeated products therefore remain distinct events.
Schema v6 adds `stock_reconciliation_lines`, `cash_reconciliations`,
reconciliation document types and location stock/document-line indexes. Schema
v7 adds immutable valuation-source/cost snapshots and links from count lines to
stock adjustment documents, movements and journal entries; cash count links to
cash adjustment documents, entries and journals; and a reconciliation-line
movement index. The
canonical rows and projections are written atomically and never cascade-delete
posted history.

## 2. Proposed ERD

```mermaid
erDiagram
    ACTIVITIES ||--o{ PARTIES : owns
    ACTIVITIES ||--o{ PRODUCTS : owns
    ACTIVITIES ||--o{ STOCK_LOCATIONS : configures
    ACTIVITIES ||--o{ DOCUMENTS : records
    PARTIES ||--o{ DOCUMENTS : participates
    STOCK_LOCATIONS ||--o{ DOCUMENTS : source
    DOCUMENTS ||--o{ DOCUMENT_LINES : contains
    PRODUCTS ||--o{ DOCUMENT_LINES : referenced
    DOCUMENT_LINES ||--o{ INVENTORY_MOVEMENTS : creates
    DOCUMENTS ||--o{ CASH_ENTRIES : creates
    DOCUMENTS ||--o{ PARTY_ENTRIES : creates
    DOCUMENTS ||--o{ JOURNAL_ENTRIES : posts
    JOURNAL_ENTRIES ||--o{ JOURNAL_LINES : contains
    DOCUMENTS ||--o{ STOCK_COUNTS : records
    STOCK_COUNTS ||--o{ STOCK_COUNT_LINES : contains
    PRODUCTS ||--o{ STOCK_COUNT_LINES : counted
    PRODUCTS ||--o{ INVENTORY_BALANCES : projects
    STOCK_LOCATIONS ||--o{ INVENTORY_BALANCES : projects
    PARTIES ||--o{ PARTY_BALANCES : projects
    DOCUMENTS ||--o{ AUDIT_LINKS : links
    OPERATION_RECEIPTS ||--o| DOCUMENTS : resolves
```

## 3. Table dictionary

Types below are logical types mapped to Drift. `TEXT_ID` is a stable locally generated ID. `EPOCH_MS` is UTC epoch milliseconds; business dates additionally retain the local activity date.

### Configuration and masters

| Table | Purpose and important columns | Keys/constraints/indexes | Mutability |
|---|---|---|---|
| `activities` | One local business context: `id`, name, currency code/scale, created time, active flag | PK `id`; one active activity for V1; currency scale checked | Name/settings mutable; ID immutable |
| `parties` | Customer/supplier identity: `id`, `activity_id`, stable code, name, kind (`customer`, `supplier`, `both`), phone/address/search key, active | PK; unique `(activity_id, code)`; indexed normalized name/phone; FK activity | Contact/active fields mutable; history snapshots preserve old values |
| `stock_locations` | Default vehicle/location and future locations: `id`, name, kind, active, default flag | PK; unique `(activity_id,name)`; at most one default enforced in command | Name/active mutable; ID immutable |
| `products` | Product master: `id`, code, name, normalized search key, base unit label/scale, active | PK; unique `(activity_id,code)`; index normalized search key and active | Descriptive fields mutable; referenced rows deactivated |
| `price_lists` / `product_prices` | Configurable price lists and effective product prices | PKs; unique `(price_list_id,product_id,effective_from)`; index product/list/effective date | New prices append; old effective prices retained |

### Canonical documents and operation safety

| Table | Purpose and important columns | Keys/constraints/indexes | Mutability |
|---|---|---|---|
| `operation_receipts` | Idempotency registry: `operation_id`, canonical payload hash/version, result document ID, status, created/finished time | PK `operation_id`; unique result document; hash conflict is a hard error | Append once; status can move pending→committed/failed by recovery contract |
| `financial_documents` | One posted purchase, supplier payment, cash funding, sale or customer collection with operation, party/location, business date, posting order, currency and exact totals | PK; unique operation/external ID; supplier/customer/location FKs; history and party-history indexes; conditional total checks | Posted fields immutable |
| `purchase_lines` | Historical purchase snapshot with source line, entered unit/conversion, paid and bonus quantity, base quantity, entered price, gross/discount/net amounts | PK; unique `(document_id,line_number)` and `source_line_id`; product/unit FKs and amount checks | Posted rows immutable |
| `purchase_return_lines` / `sale_return_lines` | Immutable source-linked return facts with original unit price/discount/net, entered conversion, remaining allocation, settlement and carrying/COGS value | PK; unique `(document_id,line_number)` and return ID; indexed source line; source-line FKs | Posted rows immutable |
| `document_links` | Source-to-return/correction relation used by history and future safe corrections | Unique `(source_document_id,related_document_id,link_kind)`; source/link index | Append-only |
| `audit_links` | Explicit relation for correction, return source, count resolution, rebate reference and rebuild reason | PK; unique relation where one-to-one; FKs to documents/counts | Append-only |

### Canonical movements and financial postings

| Table | Purpose and important columns | Keys/constraints/indexes | Mutability |
|---|---|---|---|
| `inventory_movements` | Immutable quantity/cost movement per purchase, sale, purchase-return or sale-return line: `id`, document/line, product/location, `quantity_delta_milli`, `carrying_value_delta_minor` | PK; exactly one of four line FKs; index `(product_id,location_id,id)`; unique source-line event ID | Append-only |
| `supplier_entries` | Canonical supplier payable/advance delta for the implemented purchase/payment slice | PK; document/party FKs; index `(party_id,id)` | Append-only |
| `cash_entries` | Canonical cash movement: `id`, document, cashbox/location, `delta_minor`, reason | PK; FK; index `(cashbox_id,business_date,id)` | Append-only |
| `accounts` | Small internal chart: `id`, activity, code, name key, account class, active | PK; unique `(activity,code)`; seeded, no manual journal UI | Definitions mutable only through migration/config policy |
| `journal_entries` / `journal_lines` | Balanced internal posting and its debit/credit lines; entry references document and posting timestamp; line references account/party when relevant | Entry PK; lines PK; FK; `debit >= 0`, `credit >= 0`, not both positive; command validates equal totals | Append-only; reversal is new entry |

### Counts and rebuildable projections

| Table | Purpose and important columns | Keys/constraints/indexes | Mutability |
|---|---|---|---|
| `stock_counts` | Immutable count header: location, cutoff time, expected snapshot version, actual status, review/resolution status | PK; unique `(location_id,counted_at,sequence)`; index date/status | Header status may advance; snapshot facts never rewrite |
| `stock_count_lines` | Expected quantity/cost snapshot and nullable actual quantity; blank distinct from zero; difference and source version | PK `(count_id,product_id)`; actual nullable; checks scale/bounds | Actual entry before save; after save immutable |
| `inventory_balances` | Current projection per product/location: quantity, carrying cost, source sequence/version | PK `(product_id,location_id)`; nonnegative policy checked by command; index product | Rebuilt/incrementally updated only in same transaction |
| `party_balances` | Current projection per party: receivable/payable/credit and supplier-advance buckets, last entry sequence | PK party; index kind/name for account screens | Rebuilt/incrementally updated atomically |
| `cash_balances` | Current balance per cashbox/location with last entry sequence | PK cashbox; index active/default | Rebuilt/incrementally updated atomically |
| `monthly_item_summaries` | Optional bounded report projection keyed by activity/month/product with net sales, COGS, quantity, returns and approved losses | PK `(activity_id,month,product_id)`; index month/product | Rebuildable; source remains canonical |
| `expense_categories` / `expense_entries` | Practical category master plus immutable code/name snapshot, amount, date and document link | Unique code; active/name index; date/category index; document FK | Category master may rename/deactivate; posted snapshot never changes |
| `owner_withdrawals` | Immutable owner cash/equity movement separate from business expenses | Unique document FK; date/id index; positive amount check | Append-only |
| `financial_daily_summaries` | Exact daily report facts for sales, historical COGS/returns, cash movements, expenses, withdrawals and reconciliation variances | PK business date; nonnegative contribution checks | Incremental in transaction; set-based rebuildable projection |

### Phase 3.8 opening and correction facts

| Table | Purpose and important columns | Keys/constraints/indexes | Mutability |
|---|---|---|---|
| `opening_balance_records` | Independent duplicate guard for cashbox, product/location or party opening scope | Unique `(scope_type,scope_key)`; document index | Append-only |
| `opening_cash_entries` / `opening_party_entries` | Immutable practical opening facts with amount, direction, currency and date snapshots | One row per document; party/cash indexes through source tables | Append-only |
| `opening_stock_lines` | Multiline initial quantity, exact conversion and trustworthy acquisition value | Unique source line, document line/product; product/location index | Append-only |
| `correction_records` | One safe cancellation/replacement per original with linked reversal/replacement IDs | Unique operation, original and reversal; original index; typed kind/status checks | Append-only |
| `financial_report_adjustments` | Signed report contribution for a correction, applied once and included by rebuild | Unique reversal document; business-date index; bounded signed fields | Append-only |

`inventory_movements` additionally allows exactly one opening-stock or
correction-document source and retains the signed quantity/carrying delta.
`financial_documents` schema v9 includes the three opening document types and
the correction reversal type. No status rewrite or hard delete is required;
the lifecycle is represented by the append-only correction record and links.

## 4. Constraints and lifecycle rules

- All business tables carry `activity_id` directly or through a parent and use foreign keys with `ON DELETE RESTRICT`. No posted row may be deleted by UI.
- `documents.status` distinguishes draft, posted, reversed/corrected and cancelled only where the approved policy allows it. A posted document's amount, date, party, line and cost snapshots are immutable.
- `documents.document_type`, movement kinds, account classes and count statuses use checked enums represented as stable strings/ints with migration coverage; unknown values fail closed.
- `operation_receipts` is reserved before expensive validation only if recovery can safely mark/resolve pending. The durable success is the document commit, not a button tap.
- `journal_entries` must have at least two lines, total debit = total credit, and a document reference. Projection updates and journal writes share one SQLite transaction.
- `stock_count_lines.actual_quantity` is nullable. `0` is an explicit value; null means not entered/not reviewed.
- User-facing numbers are not used as foreign keys. Source links use stable IDs and `audit_links`.
- `updated_at` is not a substitute for event history. Mutable master records may update it; economic rows use append-only events.

## 5. Transaction write sets and read sets

| Command | Reads inside transaction | Writes in one transaction |
|---|---|---|
| Purchase | active supplier/products/location, price/discount input, operation receipt, current projections | receipt, document/lines, inventory movements/balance, party entry/balance, optional cash entry, journal, monthly projection |
| Sale | active customer/cash policy, products/price list, available stock, costing state, receipt | same document family plus stock release/COGS allocation, cash/party entries, journal, report projection |
| Collection/payment | party, cashbox, current balance, receipt | document, cash entry/balance, party entry/balance, journal |
| Return | source document/eligible quantities, current stock/return policy, party/cash state | linked return document/lines, inventory movement, party/cash entry, cost allocation, journal, audit link |
| Count save | projection version, visible product/location set, existing count conflict | count header/lines only, audit metadata |
| Approved adjustment | unchanged count, fresh projection version, Q-06 treatment, receipt | adjustment document, movement/party/cash/journal/projection rows, count resolution link |
| Correction | source document and all linked returns/payments, policy/period state, receipt | reverse/replacement documents and all effects atomically; affected projection rebuild marker |

Reads for lists/reports use selected projection/read-model columns and keyset pagination; screens never query DAOs or generated rows directly.

## 6. Index and query-shape contract

Material indexes are justified and measured in `docs/DATABASE_PERFORMANCE.md`. Initial candidates are:

- `(activity_id, normalized_name, id)` for product/party search.
- `(activity_id, business_date DESC, id DESC)` on documents and movements for stable history pages.
- `(party_id, business_date DESC, id DESC)` for statements.
- `(product_id, location_id, business_date DESC, id DESC)` for stock movements.
- `(document_type, business_date DESC, id DESC)` for operation filters.
- Projection primary keys for current balances, `(location_id, quantity_milli, product_id)` for positive stock pages, `(document_id, line_number)` for reconciliation lines, `stock_reconciliation_line_id` for adjustment-audit movement links, and `(activity_id, month, product_id)` for reports. Latest purchase-price projection uses its product primary key for bounded surplus valuation lookup.

Every index must have a visible query, selectivity rationale and query-plan test. Avoid indexes on every nullable/status column and avoid loading full history to calculate a screen.

## 7. Startup, migration and database lifecycle

The app owns one database lifetime through Riverpod composition. Startup opens the encrypted database, validates cipher/FK/WAL/FULL and schema version, then exposes readiness; it never creates a fresh empty database after a failed open. Migrations are sequential and transactional with a pre-migration backup according to `BACKUP_AND_MIGRATION.md`. The DB service is background-capable, but concurrency remains bounded because SQLite has one writer.

Schema v4 migration is incremental from v3 (and v1 through the existing v2/v3
steps), preserves price facts, rebuilds only the constrained financial and
movement tables to add customer/sale roles, and adds the sale/customer tables.
Schema v5 rebuilds the constrained document, movement and journal tables to add
return document types and roles, then creates source-linked purchase/sale
return lines and document links. Schema v6 creates immutable reconciliation
snapshot tables and indexes after rebuilding constrained document types;
existing canonical rows are copied before
foreign keys are restored; the migration adds no return effects to history.
Schema v7 rebuilds the constrained movement and journal tables while copying
all existing rows, then adds nullable reconciliation valuation and posting
  references. Schema v8 rebuilds document/journal enum constraints, creates
  expense/withdrawal/report tables, seeds practical default categories and
  backfills daily summaries from existing canonical v7 facts. The migration is
  forward-only and preserves Phase 3.6 snapshots,
price facts and prior movement/journal history.
Schema v9 rebuilds the constrained financial-document and inventory-movement
tables, permits opening document types and signed correction movements, updates
the supplier-entry reversal check, and creates opening/correction source and
signed report-adjustment tables. Existing rows are copied before foreign keys
are restored; no posted business data is deleted.
The
production encrypted-file factory still fails closed and must be verified on
Android before live customer data. No destructive reset, backup shortcut or
plaintext fallback is allowed.
