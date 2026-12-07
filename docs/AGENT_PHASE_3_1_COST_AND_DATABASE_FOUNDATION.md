# Tagerly — Phase 3.1: Costing and Database Foundation

**Assigned agent:** Backend / Business & Data only. No UI implementation.
**Project:** `G:\projects\tagerly`
**Baseline:** Phase 2 engineering documentation; preserve existing Flutter foundation, Git history and approved architecture. Android build/runtime validation remains externally blocked and must not be reported as passed.

## 1. Scope and authority

Read `AGENTS.md`, `docs/BUSINESS_DECISIONS.md`, `BUSINESS_RULES.md`, `ACCOUNTING_ENGINE.md`, `DATABASE_DESIGN.md`, `DATABASE_PERFORMANCE.md`, `IMPLEMENTATION_ROADMAP.md` and existing source/tests. Reconcile the actual repository state before editing. Do not rewrite documentation from scratch. Owner-confirmed: the trader owns purchased goods, and each product must expose its most recent actual purchase price, automatically updated by purchase posting. This is a generic trading product; purchase and stock receipt are one user action.

Moving weighted average (MWA) is the recommended Q-05 policy, not explicitly approved in the latest owner message. Q-08 and other pending policies remain unresolved unless the repository contains subsequent explicit owner approval. Do not infer approval from this brief. Document the precise proposed policy and implement non-blocked schema/contracts, master-data operations and isolated pure-Dart costing tests; any unapproved costing implementation must remain experimental/test-only, not connected to live posting. Do not enable production sale/purchase posting until all applicable decisions and key/encryption requirements are approved and tested. Do not modify UI, routes, theme, localization or Stitch exports. No new dependency without concrete need and compatibility evidence.

## 2. Separate price concepts (mandatory)

- Last purchase price: the most recent valid posted purchase's actual agreed unit price, before invoice-wide discounts and free-quantity dilution; store explicit unit, currency, source purchase line, business date and deterministic ordering key. This interpretation is proposed; confirm whether user expects net price instead. If both are useful expose both in backend contracts, while UI will later choose clear labels. No manual price edit masquerades as historical purchase. Use a separate optional default purchase price when no posted purchase exists.
- Effective landed/net purchase cost: invoice net amount allocated to each line, including approved discounts/bonuses and approved cost adjustments. Free goods must not disappear from stock. A 100 paid + 3 free purchase at EGP 400 costs EGP 40,000 total, effective cost approximately EGP 388.35 per received unit before other adjustments. Retain exact total value, not rounded unit-cost times quantity.
- Current inventory carrying value and average unit cost: per product and stock location (or explicitly approved shared valuation scope), never an overwritten historical price. Proposed MWA state is exact total carrying value plus exact base-unit quantity; derive unit average when needed. Do not make rounded average a second authoritative source.
- Historical sale COGS: freeze allocated carrying cost in posted sale line/stock movement, along with quantity, price, discounts, net revenue, original references. A later purchase must never silently change prior sale COGS or profit. Corrections and rebates follow approved explicit adjustment policy.
- Sale price lists: wholesale, semi-wholesale, retail, extensible via existing design. No automatic changes when a purchase price changes. Store actual applied unit price and tier reference on sale lines.
- Multi-unit: preserve transaction-unit price and exact conversion snapshot; normalize comparable prices and stock to product base unit using checked fixed-point/rational conversions. Prevent invalid dimension conversion or zero/negative factors. Last price must clearly indicate its unit; never suggest a carton price as a piece price. Optional supplier-specific last price is a derived projection only if justified by workflows; avoid a duplicate authoritative record.
- Latest ordering: propose ordering by effective business date/time plus stable posting sequence, not wall-clock alone; define tie-breaking, backdated documents and void/reversal behavior explicitly. Drafts, failed transactions and purchase returns must not silently overwrite last purchase price. Corrections that invalidate the source line recompute from the latest eligible indexed record. Define behavior if all eligible purchases are reversed. Gate unapproved semantics.

## 3. Schema engineering — query-driven, not table-driven

Before generating Drift tables, produce/update a compact query inventory in `docs/DATABASE_PERFORMANCE.md`: operation, filters, sort, returned columns, expected cardinality, index, frequency, read/write cost and test. Validate current schema against this inventory; reuse existing names where appropriate. Use compact integer local PKs and stable external/operation IDs only where required by identity, import or future sync. Choose explicit FK types, NOT NULL, UNIQUE, CHECK and deletion policies. No polymorphic FK shortcuts that undermine integrity; model references deliberately. Store money as integer minor units and quantities as bounded scaled integers; use BigInt or checked integer intermediates for multiplication/division and SQLite signed-64-bit bounds. Specify rounding, deterministic residual allocation and zero-stock handling. No REAL/double for authoritative financial amounts. Never use SQL AVG of purchase prices as inventory valuation.

Keep three logical categories:
1. Master data (products, units/conversions, prices, parties, stock locations).
2. Immutable posted documents/lines and stock/accounting movements, linked to source and operation ID. Corrections via explicit reversing/adjusting records; no hard deletion of posted history.
3. Rebuildable current-state projections (last purchase price and source per product, stock quantity/value per product/location, party balance, cash balance) and limited daily report aggregates only where demonstrated useful. Update relevant projections within the same transaction as source records. Avoid speculative duplicate tables, unnecessary triggers and JSON blobs for queryable financial fields. Rebuild/check projections from source in maintenance tools, never on every screen opening.

Example query/index candidates (adapt to actual schema and validate with EXPLAIN QUERY PLAN):

| Query | Candidate index / access path |
|---|---|
| Current product price and balances | product PK, product-price-tier unique key, stock projection PK (location_id, product_id) |
| Most recent eligible purchase for product | (product_id, effective_at DESC, posting_sequence DESC, id DESC) on source/projection with eligibility available; verify actual join cost; no unnecessary denormalization |
| Product movement history | (product_id, effective_at DESC, id DESC); location-specific variant only if required |
| Customer/supplier statement | (party_id, effective_at DESC, id DESC) |
| Unified document history | (effective_at DESC, id DESC), type/date variant only if justified |
| Invoice detail | (document_id, line_no) unique or appropriate composite key |
| Daily/monthly product summaries | (day, product_id) or (product_id, day) according to actual report query |
| Duplicate operation protection | unique operation_id with canonical payload fingerprint |

Use stable keyset pagination with matching order and tie-breaker. Search entire history, not loaded rows. Define normalized Arabic search and index-friendly prefix queries; arbitrary substring search requires a deliberate tested strategy, not an assumption ordinary B-tree supports it. Use date ranges with bound start/end rather than wrapping indexed dates in functions. Avoid SELECT *, N+1, giant OR filters and deep OFFSET for hot paths. Index FK columns when access patterns warrant. No blanket index on every column, duplicate prefix indexes or unmeasured covering indexes; account for insert/WAL overhead. Use prepared/bound statements. Query plan checks and realistic selectivity matter; full scans can be appropriate on tiny tables or full exports, not on frequent selective long-history queries. Maintain planner statistics appropriately after bulk loads/migrations; don't run expensive maintenance at every startup.

## 4. Atomicity and correctness

One long-lived managed encrypted Drift database; background execution, WAL and durable synchronous policy validated in foundation. No production plaintext fallback. Keep disposable proof isolated from real data. Real key lifecycle/recovery must be explicitly designed and gated; do not ship hard-coded test keys. Serialize financial writes via a clear transaction owner. Within a single transaction validate mutable stock and balances, idempotency fingerprint, document consistency and amount limits; insert document/lines and applicable movements, update projections and commit. Return success only after commit. Same operation ID + same canonical payload returns existing result; conflicting payload rejected. No separate transaction per repository/line. Never disable integrity for benchmark results.

If Q-05 MWA approved, use exact quantity Q and carrying value V. Purchase net allocated amount A, received base quantity q: Q'=Q+q; V'=V+A. Sale of s <= Q: allocate COGS from V*s/Q with checked deterministic rounding; Q'=Q-s; V'=V-COGS; full depletion allocates the entire remaining value. No divide by zero, negative stock, or stranded cost residual. Define policy for opening quantity/value, zero-cost gifts, returns after other purchases, backdated postings, corrections after later sales and supplier rebates BEFORE enabling those paths. Do not implement silent retroactive recosting or use last purchase price to value all stock. Explicitly decide whether historical corrections are current-period adjustments or require controlled revaluation/replay; avoid unbounded replay on ordinary save. Q-03/Q-04/Q-06/Q-07/Q-08 remain gated as applicable.

## 5. Required tests and benchmark evidence

Use pure Dart unit tests and disposable encrypted database integration tests. At minimum cover:
- First purchase, price change, two purchases at different prices, sale followed by new purchase, frozen historical COGS.
- Example: 100 x 400 plus 100 x 500, then sell 80 x 600; MWA candidate expected inventory quantity 120, inventory value 54,000, COGS 36,000, gross profit 12,000. Last purchase price 500, average 450; these are intentionally distinct.
- Bonus units, line/invoice discounts allocation, uneven division, fractional quantities, complete depletion and residual pennies, unit conversion, overflow boundaries, multiple price tiers.
- Draft/failed transaction does not update last price, idempotent replay, wrong-payload replay, rollback after each stage, FK violations, negative stock prevention.
- Backdated purchase/void/correction tests once policies approved; do not invent expected results for unresolved policies. Test rebuild of projections from source and exact equality with stored balances.
- Stable keyset page boundaries with equal timestamps and no missing/duplicated records, search/filter outside first page, current-state query independent of history size.
- Save schema snapshots and test migrations with realistic older data, preservation of source IDs/amounts and integrity checks. Never reset database or drop data to pass migration tests.

Benchmark representative *relational* schema, not only the existing synthetic flat table. Propose datasets with 10k/100k/1m document or movement rows (state exact counts for every table), then realistic 5–15 year distribution e.g. 150 invoices/day x 5 lines x 15 years = 821,250 invoices and 4,106,250 lines before movements, ledger and other transactions. Generate larger sets when feasible, report unrun sets explicitly. Measure cold/warm paths separately: product picker/current price, invoice detail, customer history first/deep page, product movement history, summary reports, atomic multi-line posting (only approved/synthetic), migration, DB/WAL sizes, peak RSS, and cost of indexes. Use enough samples, report median/P95/P99 if sample count supports it, plans, hardware and reproducible command. Initial goals P95 on agreed low-end Android: lookup <100 ms, first page <200 ms, ordinary invoice commit <200 ms, ordinary monthly summary <1 s. These are targets, not proof. Windows is not Android; do not claim ABI, runtime, UI/frame or actual phone performance. Keep Android TLS/device gates open. Avoid deleting historical data or resetting annually.

## 6. Deliverables and stop condition

- Update existing `BUSINESS_DECISIONS.md`, `ACCOUNTING_ENGINE.md`, `DATABASE_DESIGN.md`, `DATABASE_PERFORMANCE.md` and roadmap only where needed; record explicit owner decisions vs proposals.
- Implement only non-blocked production schema/master-data/read contracts and tests as permitted by repository gates; use isolated cost algorithm proof until Q-05 approved. If production encryption or schema gate blocks code, use disposable fixtures and report clearly, do not create an unsafe fallback.
- Provide backend contracts for future UI: product price snapshot, available stock, customer/supplier current balance, history cursor, typed validation errors; do not implement widgets or duplicate financial logic in presentation.
- Produce a concise `docs/PHASE_3_1_DATABASE_AND_COST_REPORT.md` with actual changed files, schema/index inventory, sample query plans, tests/measurements, remaining decisions and next slice. Keep report Markdown. Run format/analyze/test and report actual exit codes and existing deprecations. Preserve Git history and don't commit secrets/DBs/build artifacts; follow existing branch workflow.
- Stop before live financial workflows not approved, UI design or integration. Do not repeat the completed foundation benchmarks unless needed for new query evidence. Request the smallest necessary decision set before proceeding to live posting.

Official references for query planning and transaction/migration mechanics:
- https://www.sqlite.org/queryplanner.html
- https://www.sqlite.org/eqp.html
- https://drift.simonbinder.eu/dart_api/transactions/
- https://drift.simonbinder.eu/migrations/tests/

