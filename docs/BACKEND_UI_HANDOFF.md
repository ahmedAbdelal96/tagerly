# Backend UI Handoff

Status: backend contracts audited at commit `63f0d04` plus the Phase 3.10
integration test. This document describes implemented code only. It does not
authorize UI or Phase 4 work.

## Boundary and lifecycle

The production flow is:

`app/bootstrap` → licensed session → feature controller → repository command or
read → Drift/SQLite transaction and projections.

The production database is opened by
`lib/data/database/production_database_bootstrap.dart` and the single managed
provider is `lib/app/bootstrap/app_providers.dart`.

Protected work must be executed through
`LicensedDatabaseSession` (`lib/services/security/licensed_database_session.dart`):

```dart
final session = await ref.read(licensedDatabaseSessionProvider.future);
final result = await session.write(
  (db) => SalePostingRepository(db).postSale(command),
);
```

The callback receives the live database only after
`ProtectedOperationGate.requireActive()` succeeds. Do not pass `AppDatabase`
to widgets, persist repositories in widget state, or construct a repository
outside the licensed session callback. Activation/recovery are separate from
ordinary financial reads and writes.

There are no production feature providers or UI screens in this phase. The
future composition layer must add them without changing repository policies.

## Public backend locations

- `lib/data/repositories/*_contracts.dart`: commands, results, cursors and
  presentation read models.
- `backend_read_repository.dart`: master data, bounded catalog/history reads
  and the latest commercial purchase-price projection.
- `opening_balance_repository.dart`: one-time cash, stock and party openings.
- `purchase_posting_repository.dart`: purchases, supplier payments and cash
  funding.
- `sale_posting_repository.dart`: sales and customer collections.
- `return_posting_repository.dart` and `returns_read_repository.dart`:
  source-linked full/partial purchase and sales returns.
- `reconciliation_read_repository.dart` and
  `reconciliation_posting_repository.dart`: count/cash review and explicit
  confirmation.
- `expense_posting_repository.dart`: expenses, categories and owner
  withdrawals.
- `correction_repository.dart`: supported cancellation/replacement only.
- `report_read_repository.dart` and `report_projection_repository.dart`:
  bounded reports and rebuildable daily projection.
- `lib/services/backup/encrypted_backup_service.dart`: automatic/manual
  encrypted backup and restore.
- `lib/services/security/activation_service.dart`: permanent offline signed
  activation.

## Common rules

Commands use exact `Money` minor units and `Quantity` milli-units. No UI code
calculates totals, COGS, weighted average cost, account balances or
reconciliation values. `null` actual stock quantity means blank/un-counted;
`Quantity.zero` is an explicit physical zero.

Every posting requires a stable unique `operationId`. Retrying the same
operation and identical payload returns the original result with `wasExisting`;
reusing the ID with a different payload throws `IdempotencyConflictFailure`.
Posting repositories own one durable SQLite transaction, including document,
lines, movements, sub-ledger, cash, journal and projections.

Stable failures are subclasses of `AppFailure` in
`lib/core/errors/app_error.dart`. The UI should map `code` to short Arabic copy
and must not show `debugDetail` or raw SQLite errors. Common codes/classes are
`ValidationFailure`, `insufficient_stock`, `insufficient_cash`,
`idempotency_conflict`, `sale_preview_stale`, `ReconciliationStaleFailure`,
`ReturnPolicyFailure`, `CorrectionBlockedFailure` and
`OpeningBalanceAlreadyRecordedFailure`.

## Master data and practical purchase price

`BackendReadRepository` methods:

```dart
Future<int> createProduct({required String code, required String name,
  required String baseUnitCode, int? defaultPurchasePriceMinor,
  int nowEpoch = 0});
Future<void> addProductUnit({required int productId, required String unitCode,
  required int conversionNumerator, required int conversionDenominator});
Future<void> setProductUnitActive({required int productId, required String unitCode,
  required bool active});
Future<void> setProductActive(int productId, bool active);
Future<int> createParty({required String code, required String name,
  required String kind, String? phone, String? address, int nowEpoch = 0});
Future<void> setPartyActive(int partyId, bool active);
Future<int> createStockLocation({required String code, required String name,
  bool isDefault = false});
Future<StockLocationSummary?> fetchDefaultStockLocation();
Future<void> setStockLocationActive(int locationId, bool active);
Future<int> createPriceList({required String code, required String name,
  required String kind, required String currencyCode});
Future<void> setPriceListEntry({required int priceListId, required int productId,
  required String unitCode, required int priceMinor});
Future<void> setPriceListActive(int priceListId, bool active);
Future<ProductSearchPage> searchProductsPage({String? query,
  ProductSearchCursor? cursor, int limit = 20});
Future<PartySearchPage> searchPartiesPage({String? query, String? kind,
  PartySearchCursor? cursor, int limit = 20});
Future<ProductPriceSnapshot?> fetchProductPriceSnapshot(int productId);
Future<StockBalanceSnapshot?> fetchStockBalance({required int productId,
  required int locationId});
Future<PartyBalanceSnapshot?> fetchPartyBalance(int partyId);
Future<DocumentHistoryPage> fetchDocumentHistory({DocumentHistoryCursor? cursor,
  int? partyId, int limit = 20});
```

Search/history pages are bounded and use stable cursors with `hasMore`; pass the
returned cursor unchanged for the next page. The same page contract is used by
sale pickers, statements, return source lists and expense history.

`ProductPriceSnapshot` exposes only `purchasePriceMinor` and
`purchasePriceUnitCode`. The repository selects the latest valid commercial
price when present, otherwise the configured default. It does not expose
source-line IDs, allocation, average carrying cost or COGS through this
presentation model. Those immutable facts remain in the database and are used
internally by posting/reporting code.

## Opening balances

`OpeningBalanceRepository` exposes:

```dart
Future<OpeningBalanceResult> postCash(OpeningCashCommand command);
Future<OpeningBalanceResult> postStock(OpeningStockCommand command);
Future<OpeningBalanceResult> postParty(OpeningPartyCommand command);
```

Use one command per opening scope. Stock lines require product, entered unit,
quantity and unit cost; party directions are the enum values
`customerReceivable`, `customerCredit`, `supplierPayable` or `supplierAdvance`.
Opening entries are not sales, purchases or profit.

## Purchases and supplier settlement

`PurchasePostingRepository`:

```dart
Future<PurchasePostingResult> postPurchase(PurchasePostingCommand command);
Future<SupplierPaymentResult> postSupplierPayment(SupplierPaymentCommand command);
Future<CashFundingResult> postCashFunding(CashFundingCommand command);
```

`PurchaseLineInput` requires `sourceLineId`, product, unit, quantity and
commercial unit price; `bonusQuantity` defaults to zero. Purchase discounts
are `PurchaseDiscount.none()`, `.fixed(Money)` or `.percent(basisPoints)`.
`paidAmount`, default currency `EGP`, default cashbox `main`, and optional
location are command-level defaults. The repository calculates base quantity,
discount allocation, carrying value, supplier balance and latest actual price.

## Sales and collections

`SalePostingRepository`:

```dart
Future<SalePreview> previewSale(SalePostingCommand command);
Future<SalePostingResult> postSale(SalePostingCommand command);
Future<CustomerCollectionPreview> previewCustomerCollection(
  CustomerCollectionCommand command);
Future<CustomerCollectionResult> postCustomerCollection(
  CustomerCollectionCommand command);
```

Use `SaleLineInput` with source line ID, product, unit and quantity. Omit
`priceOverride` for the selected price list. Sale discounts are `.none()`,
`.fixed(Money)` or `.percent(basisPoints)`. A preview token must be passed back
unchanged to posting when a preview was used; stale stock/pricing fails closed.
The customer ID is optional only for fully paid sales. Collections reduce the
customer account and add cash; they do not create sales revenue.

`SalesReadRepository` provides `fetchSaleProductPicker`,
`fetchCustomerAccount`, `fetchCustomerStatement`, `fetchCurrentCash`,
`fetchSaleDetail` and `fetchSalesTotals`. Statement pages include opening and
closing practical balances; the UI must not calculate running balances.

## Returns

`ReturnsReadRepository` provides `searchSourceDocuments`,
`fetchPurchaseSourceDetail`, `fetchSaleSourceDetail`,
`fetchPurchaseReturnAllCandidates` and `fetchSaleReturnAllCandidates`.

`ReturnPostingRepository` provides:

```dart
Future<ReturnPreview> previewPurchaseReturn(PurchaseReturnCommand command);
Future<ReturnPreview> previewCustomerReturn(CustomerReturnCommand command);
Future<ReturnPostingResult> postPurchaseReturn(PurchaseReturnCommand command);
Future<ReturnPostingResult> postCustomerReturn(CustomerReturnCommand command);
```

Return lines contain only source line IDs and quantities (plus optional unit and
bonus quantity for supplier returns). Original prices, discounts, settlement
and historical COGS are resolved from immutable source lines. The UI must not
ask for a return price. `SupplierReturnSettlement` and
`CustomerReturnSettlement` select credit or cash refund; unsupported valuation
cases return a typed policy failure without writes.

## Reconciliation

Reads:

```dart
Future<ReconciliationProductPage> fetchPositiveStockProducts({
  required int locationId, int limit = 20,
});
Future<ReconciliationProductPage> searchProductsForInlineAdd({
  required int locationId, required String query, int limit = 20,
});
Future<CashReconciliationExpected> fetchCashExpected({
  String cashboxCode = 'main',
});
```

The first read returns positive on-hand products only. Inline search is bounded
and may add an existing zero-stock catalog product. Save creates a review
snapshot; confirmation is a separate explicit call in the same workflow:

```dart
Future<StockReconciliationResult> saveStockReconciliation(
  StockReconciliationCommand command);
Future<StockReconciliationResult> confirmStockReconciliation(
  StockReconciliationConfirmation command);
Future<CashReconciliationResult> saveCashReconciliation(
  CashReconciliationCommand command);
Future<CashReconciliationResult> confirmCashReconciliation(
  CashReconciliationConfirmation command);
```

No stock or cash changes occur on save. Confirmations are atomic, stale
snapshots throw `ReconciliationStaleFailure`, and unsupported surplus
valuation throws `ReconciliationPolicyFailure` without inventing a cost.

## Expenses, corrections and reports

`ExpensePostingRepository` exposes category list/create/rename/activation plus
`postExpense(ExpensePostingCommand)` and
`postOwnerWithdrawal(OwnerWithdrawalCommand)`. Expense registration needs only
category and amount (cashbox defaults to `main`); owner withdrawal is separate
and does not reduce profit.

`CorrectionRepository` exposes `preview`, `cancel`, `replacePurchase`,
`replaceSale`, `replaceCustomerCollection`, `replaceSupplierPayment` and
`replaceExpense`. Corrections append reversal/link history and are blocked when
later dependent stock/cash/account activity makes a safe correction impossible.
They never delete or rewrite posted documents.

`ReportReadRepository` exposes `fetchProfitReport`, `fetchDashboard`,
`fetchOperationalTotals`, `fetchProductProfitPage`, `fetchExpenseReport`,
`fetchExpenseHistory`, `fetchCashFlowReport` and `fetchReconciliationReport`.
Reports read the incremental daily projection; `ReportProjectionRepository`
owns `applyDocument`, `applySignedCorrection` and `rebuild` for repair/tests.

## Backup and activation

`ActivationService.request()`, `activate(token)`, `status()` and
`requireActive()` implement permanent offline Ed25519 installation-bound
activation. Invalid activation never deletes business data.

`EncryptedBackupService` implements `createAutomatic`, `createManual`,
`automaticStatus`, `preview`, `previewAutomatic`, `restore` and
`restoreAutomatic`. Automatic backup is one validated file at local 02:00; the
previous file is retained until the replacement is validated. Manual backup
uses the configured recovery secret and returns a private file path for the
Android system share sheet. Restore requires explicit confirmation, validates
encrypted SQLite/FKs/schema, swaps atomically and reopens through the normal
database bootstrap. There is no cloud, backup history or WhatsApp API.

## Screen-to-backend map

| Future screen | Call | Inputs / outputs | Refresh after success |
|---|---|---|---|
| Dashboard | `ReportReadRepository.fetchDashboard` | date period → practical totals | dashboard, cash, party and stock reads |
| Products | master methods, `searchProductsPage` | simple product/unit fields → bounded page | product picker and latest purchase price |
| Customers | `searchPartiesPage`, `SalesReadRepository` | customer query/id → account/statement | customer account and history |
| Suppliers | `searchPartiesPage`, backend history/party balance | supplier query/id | supplier balance and history |
| New purchase | `postPurchase` | lines, optional discount, paid amount | stock, supplier, cash, history, price |
| New sale | `previewSale` then `postSale` | price list, lines, paid amount, optional customer | stock, customer, cash, reports |
| Customer collection | preview/post collection | customer and amount | customer account, cash, reports |
| Supplier payment | `postSupplierPayment` | supplier and amount | supplier account, cash, reports |
| Purchase returns | source reads, preview/post purchase return | source lines and quantity only | stock, supplier/cash, history |
| Sales returns | source reads, preview/post customer return | source lines and quantity only | stock, customer/cash, reports |
| Stock | stock balance/history reads | location/product | stock list |
| Stock reconciliation | reconciliation reads/save/confirm | actual quantities only | stock, reports, reconciliation history |
| Cash reconciliation | expected/save/confirm | actual cash only | cash, reports |
| Expenses | categories, `postExpense` | category and amount | cash, expense history, reports |
| Opening balances | `OpeningBalanceRepository` | one-time practical amounts/stock facts | balances and reports |
| Transaction history | `fetchDocumentHistory` | cursor, optional party | bounded page; invalidate after post |
| Details/corrections | detail reads, `CorrectionRepository` | document ID and supported replacement | all affected projections |
| Reports | `ReportReadRepository` | date/cursor/filter | report query only |
| Settings | master activation/category reads and backup status | settings values | affected list/read models |
| Activation | `ActivationService` | signed token | unlock session only after active |
| Backup/restore | `EncryptedBackupService` | confirmation/recovery secret | close, restore, reopen, invalidate all reads |

Unsupported actions must remain visibly unavailable: tax, consignment,
commission stock, arbitrary unsafe corrections, unvalued surplus, cloud sync,
online activation and configurable backup schedules are not UI responsibilities
in this handoff.

## UI responsibility boundary

The UI Agent owns Flutter screens, navigation, Arabic localization, form and
keyboard behavior, accessibility, loading/error states and presentation
performance. It must not access Drift, recalculate totals/balances/COGS,
implement costing, choose hidden accounting values or introduce schema changes.
Presentation should use one practical latest purchase price and task-oriented
Egyptian Arabic; internal journal, valuation and projection fields stay hidden.
