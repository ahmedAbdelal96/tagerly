# Tagerly — Phase 3.3: Accounting, Costing & Purchase Engine

**Role:** Backend Engineering Agent ONLY
**Project:** `G:\projects\tagerly`
**Starting point:** local branch `codex/foundation-finalization`, Phase 3.2 commit `dc818a4` (verify actual HEAD and preserve newer legitimate changes).
**Goal:** deliver the first production-grade purchase posting slice, with exact costing, balanced financial entries and fast stock/supplier/cash reads. No UI work.

## 1. Mandatory instructions and skills

Read root `AGENTS.md`, `docs/BUSINESS_REQUIREMENTS.md`, `BUSINESS_DECISIONS.md`, `BUSINESS_RULES.md`, `ACCOUNTING_ENGINE.md`, `DATABASE_DESIGN.md`, `DATABASE_PERFORMANCE.md`, `IMPLEMENTATION_ROADMAP.md`, and the Phase 3.2 report (all documentation paths under `docs/` except AGENTS.md). Load the relevant skills:

- `$tagerly-engineering`
- `$tagerly-database`
- `$tagerly-business-engine`
- `$tagerly-performance`
- `$tagerly-data-safety`
- `$tagerly-testing`
- `$tagerly-delivery`

Inspect actual code, schema v2, generated Drift files, master-data services, read models, operation receipts and price-event adapter before making changes. Extend them; do not replace working infrastructure. Do not redo Phase 3.1/3.2. Keep code typed, feature-focused, well named, small enough to maintain; document invariants and reasons, not obvious statements. No unnecessary packages, interfaces, wrappers, or new architectural layers.

## 2. Owner-approved decisions — update existing decision records

The product owner approved the following explicitly in the conversation. Map them to the actual decision IDs and clauses in BUSINESS_DECISIONS.md, rather than guessing what each ID means. Record partial approvals where a decision contains other unresolved clauses.

- Goods are purchased and owned by the trader (Q-01); no consignment or commission model in V1.
- Moving weighted average (MWA) is the inventory cost method (Q-05). Calculate actual cost automatically; never substitute the latest quoted purchase price for historical COGS.
- Purchase and sale support cash, credit and partial payment. Anonymous sale is allowed for fully paid cash sales; credit or partial sale requires an identified customer. Customer collections and supplier payments may settle balances or represent advances. Opening balances are supported. Negative stock and negative available cash are prohibited; cash funding is supported (approved Q-02/Q-08/Q-11 aspects as applicable).
- One practical purchase price per product/unit is exposed to presentation, updated automatically from the latest valid commercial purchase. An initial/default price is only an internal fallback before the first actual purchase. Existing sales prices are not changed automatically.
- No mandatory day opening, separate loading receipt, approval step, or manual accounting entry for a normal purchase. One action records all effects.
- The trader must be able to operate without accounting knowledge or training. Minimize input and decisions; use known values and natural Arabic later. Technical fields and financial entries stay internal.

These approvals do not settle every clause of Q-03/Q-04/Q-06/Q-07/Q-09/Q-12/Q-13/Q-14 or any other remaining question. Do not silently approve supplier-return valuation, retroactive cost corrections, later rebates, taxes, shortage responsibility, or licensing policies. No sales posting, returns, rebates or other unrelated financial feature in this slice. If a legitimate purchase case depends on an unresolved policy, isolate and reject that case safely with a typed error; continue approved cases. Record exactly what is gated. No open policy may be bypassed via generic adjustment commands.

## 3. Exact monetary and inventory arithmetic

Use existing Money and Quantity primitives and fixed-point integers. No binary floating-point values for posted money, quantities, conversion, valuation or journal arithmetic. Use checked intermediates (BigInt or equivalent exact checked arithmetic where needed), explicitly validate the persisted signed 64-bit range, and reject overflow before any write. Keep currency scale and quantity scale explicit and centralized. Do not silently round unrepresentable base quantities.

For each defined inventory cost pool, maintain exact base quantity Q and integer carrying value V in minor currency units. For an inbound purchase of quantity q and allocated net acquisition cost c, Q' = Q + q and V' = V + c. Average cost is the ratio V'/Q', not a rounded stored price used in future calculations. Use the existing location model and document cost-pool scope explicitly; if policy is not approved for multi-location costing, support the single default location in this slice and do not invent transfer/cross-location rules.

Implement and test a reusable pure Dart MWA calculation for outbound valuation, without wiring a sale posting workflow in this phase: allocated cost is the defined deterministic rounding of V × issued quantity / Q; subtract that exact integer from V. When all remaining quantity is issued, consume all remaining carrying value. Preserve zero quantity / zero value invariant and conservation across partial issues. Never allow quantity below zero. Document tie-breaking, rounding and overflow rules and test repeated fractional transactions. Use approved policy where documented; choose and disclose deterministic technical rounding if not specified, not a new commercial policy.

For normal purchases, support existing confirmed invoice discount semantics and same-product bonus quantity (e.g. buy 100, receive 3 free) where no unresolved rule is needed. Include received bonus units in stock, distribute the paid net acquisition cost over the paid+bonus quantity, and do not treat gift-only zero-price lines as the latest commercial price. For invoice-level discounts spanning eligible lines, use exact deterministic proportional allocation with remainder reconciliation (stable line ordering); sum of allocated line amounts must exactly equal the invoice total. Reject invalid discounts, quantities, prices or unsupported mixed-product gifts/tax cases rather than guessing their valuation. Preserve original entered prices, units, conversion ratios, discounts, paid and bonus quantities, line amounts and cost allocations as immutable facts. Later supplier rebates are out of scope.

Latest commercial purchase price is the actual entered commercial unit price (not gift-adjusted cost or carrying average); use existing exact unit conversion and latest-price ordering/reversal infrastructure. Define behavior for repeated product lines using the documented deterministic order, including identical timestamps. Do not use a zero-price gift to overwrite it. Drafts, rejected transactions and failed retries must not change it. A newly created product may expose a single initial price before the first actual purchase, using the existing fallback model. Preserve source IDs and effective time. No historical invoice costs are recomputed because a new price arrives.

## 4. Production purchase command and financial integrity

Implement a focused typed purchase command using the existing repository/operation-receipt architecture. A purchase requires an active supplier, valid product/unit, valid quantities and prices, a valid stock location (default location may be resolved automatically), payment amount and operation ID. Do not ask for known internal data in future presentation contracts. Support multiple lines, repeated products and correct unit conversion. Cash, partial and credit are derived from actual paid amount, not redundant contradictory flags. Validate paid amount between zero and purchase total in this command; additional payments/advances are separate financial commands and must not be silently folded into an invoice. Apply available advances only by a documented deterministic rule or explicit intent; never auto-apply an advance by assumption. Preserve linkable settlement history.

Create or extend the minimum required production schema for purchase headers/lines, stock movements, inventory balances, financial journal/ledger and current cash/party balances as dictated by the existing design. Avoid parallel duplicate ledgers or duplicate authoritative invoice facts; reuse existing document identities and projections where appropriate. All money effects must be traceable back to operation and source line. Use proper foreign keys, CHECK/UNIQUE constraints, immutable posted facts, meaningful indexes and exact totals. Do not introduce destructive schema resets.

Use balanced double-entry posting internally (one documented chart of account roles, explicit sign conventions, balanced journal per posted operation, no floating point):

- Purchase: debit inventory for net acquisition cost; credit supplier payable for the purchase amount; if paying now, debit supplier payable and credit cash for the payment amount, in the same atomic transaction. A fully cash purchase leaves no new supplier debt. Partial purchase leaves only the unpaid difference. A credit purchase does not alter cash.
- Supplier payment: debit supplier payable and credit cash, including a supported supplier advance that produces a debit supplier balance or separately classified advance asset under the existing approved accounting design. No duplicate expense. Make this command available only as needed for the slice, with clear linkage and balance tests.
- Cash funding / opening balances: implement the minimum reusable, explicitly typed initialization/funding commands required to establish lawful starting cash and supplier balances, if supported by the documented approved rules. Use the correct balancing opening equity/clearing or funding account according to documented semantics; never invent revenue, expense, arbitrary debt or a generic journal editor. Distinguish owner capital, borrowing and transfers; support only approved sources and record remaining gates. Opening inventory requires quantity and acquisition value; if policy is not yet defined, defer that independent path rather than create zero-cost stock silently. Customer opening/collection/advance posting may remain in the later sales slice.

Guard negative cash and stock at the actual serialized transaction boundary, not merely a UI pre-check. Resolve exact source balance before committing. Support ordinary purchases without requiring a day opening. Do not force every supplier payment to belong to a single invoice if the approved account model is running balance; retain allocation/link metadata only where supported by documented rules.

### Atomicity and retry behavior

One durable DB transaction must validate and write the operation receipt, document and lines, stock movements, stock quantity/value projections, journal/entries, cash and supplier balances, price events and latest-price projection. A failure at any step rolls back everything, including the receipt. Reuse and extend the existing receipt mechanism; never nest independent commits through a proof adapter. A successfully repeated operation ID with identical canonical semantic payload returns the original stable result; a different payload conflicts. Do not recompute defaults or current timestamps before checking retry identity in a way that changes the same intent. Cover simultaneous requests and insufficient funds race conditions. Never directly edit or delete posted facts. If reversal/correction of a posted purchase after subsequent stock activity depends on unresolved valuation/backdating policy, do not expose it in production; keep existing proof price reversals separate and test the gate.

Use a single documented posting order for MWA. Preserve business date separately from posting order. Do not let backdated insertion or edited old documents silently change historical COGS or projections; block unsupported historical cost-affecting corrections until policy is approved. Reuse ordering/cursors consistently, especially for equal timestamps.

## 5. Read contracts and database query design

Expose task-oriented typed read models for future UI: product picker (name/code/unit, practical purchase price, available quantity, appropriate sale prices), purchase details, bounded purchase history, current supplier amount owed or advance, supplier statement, available cash, and stock quantity. Provide accurate inventory value internally and in relevant simple summaries, not multiple confusing cost fields in normal product models. Never return database row classes to presentation or require SQL/valuation math in widgets. Define simple typed errors for insufficient cash, invalid input, duplicate conflict and unavailable product/unit; do not expose raw SQL errors or force accounting terminology on user. No presentation implementation now.

Build an access-pattern list first; use existing indexes and add only justified composite/unique indexes matching filters/order. Use row-value keyset pagination where appropriate with stable tie-breakers and bounded page sizes. Ensure supplier statements are chronologically consistent; current balance from projection, historical running balance via indexed opening/checkpoint strategy or explicit deferred contract, not repeated full-history sums per row. Avoid N+1, SELECT *, unbounded reads, deep OFFSET, and redundant indexes. Use EXPLAIN QUERY PLAN on real repository queries. A bounded index scan may be legitimate; do not require SEARCH for every query regardless of semantics. Current balances should not require scanning the ledger. Keep projections rebuildable from authoritative posted facts and test reconciliation for the implemented slice; no nightly rebuild required for normal reads. Where a full general rebuild is deferred, state scope clearly.

## 6. Persistence and performance gates

Use the existing encrypted file connection, native background executor where appropriate, FK/WAL/FULL, fail-closed key handling. Never relax durability or disable encryption for benchmark numbers. If schema changes, increment schema version only as needed, regenerate Drift code and test actual v2→new migration (and supported v1 upgrade path), preservation of identities and existing historical price facts; migrated proof data must not be misrepresented as actual posted financial data. No production key or secrets in code/tests/repository. Do not delete or recreate a user database on open/migration failure. Keep key lifecycle/backup implementation deferred unless necessary for this slice.

Measure actual command and query performance on realistic relational fixtures using the same encrypted schema/path where feasible. Report whether encryption was proved, transaction count, dataset, batch method, cold/warm results, sample count, P50/P95/max, DB/WAL sizes before/after checkpoint, and memory measurement method. Compare representative 10k/100k/1m documents or reuse existing fixtures where valid; keep stress generators outside production. If resource limits prevent largest run, report actual sizes and limitations rather than claiming completion. Include multi-line purchases, repeated products, multiple suppliers, long histories, fractional units, discounts and bonus units. Distinguish bulk fixture creation from per-invoice durable posting, native query time from repository/command latency, and Windows from Android. No need to re-run unrelated synthetic proof benchmarks. Check normal commits, bounded picker/history/statement reads, and projection consistency. Track WAL growth, safe checkpoint behavior, free disk requirements and future backup/migration needs. Goals remain ordinary invoice save P95 <200ms, frequent indexed reads/search <100ms, first page <200ms on target hardware; Windows numbers are not mobile acceptance evidence. Android/TLS remain external blockers; never disable TLS or bypass device security.

## 7. Required tests and acceptance

Use production repositories/commands and actual DB transactions in integration-style host tests, not just mocked calculation tests. At minimum:

- Cash, credit, partial purchase: correct stock, price, journal, supplier and cash effects; journal debits equal credits.
- Multiple lines and repeated products, different units/carton conversion, fixed or percentage discount where approved, bonus units, deterministic rounding and exact allocation.
- Purchases at different prices: stock carrying value and MWA exact; latest price independent; old line snapshots unchanged. Example 100 at EGP 400 + 100 at EGP 500 = 200 units worth EGP 90,000; latest EGP 500, average EGP 450. Pure outbound example: 80 units cost EGP 36,000, remaining 120 worth EGP 54,000; no sale command yet.
- Gift example: 100 units × EGP 400, 3 bonus units, EGP 700 discount → 103 units, EGP 39,300 net acquisition value, displayed commercial price EGP 400; quantity/value conservation on repeated fractional issues and final depletion.
- Supplier payment/advance and supported cash funding/opening command: balance signs and no fictitious sales/expenses. Negative-cash rejection, invalid inputs, overflow, inactive master data, unsupported policies.
- Same ID retry and conflicting payload, parallel/serialized requests, injection of failure after each major write group with no partial state, no extra price event or balance changes, successful retry after rollback.
- Persistence/reopen with correct key; wrong/missing key rejection; migration preserves data; projection-to-ledger reconciliation; history cursor correctness under equal timestamps and large data; query-plan regression.
- Regression: all existing tests still pass; no UI changes or accounting policy bypass.

Run format, required build_runner generation, targeted analyze, full flutter analyze and flutter test, git diff --check, and review the final diff against all selected skills. Existing analyzer deprecation infos must be reported honestly; do not suppress to obtain exit 0. Android verification if environment permits, otherwise record blocked. New public contracts must not expose advanced accounting fields unnecessarily. No financial workflow starts until applicable approval is recorded and tested.

## 8. Delivery and stopping point

Update existing BUSINESS_DECISIONS.md, ACCOUNTING_ENGINE.md, DATABASE_DESIGN.md, DATABASE_PERFORMANCE.md and IMPLEMENTATION_ROADMAP.md only as needed for actual changes. Produce one concise `docs/PHASE_3_3_ACCOUNTING_PURCHASE_REPORT.md` with decisions/remaining gates, changed files, schema/migration, actual tests, query plans, measured performance, open risks, scope exclusions, and UI handoff contract summary. No duplicate documentation or invented evidence.

Preserve all local work including existing unrelated untracked files. Review changes and create a focused local commit for Phase 3.3 if checks pass and scope is coherent (this prompt authorizes local commit only). Report actual HEAD and working tree status. No push without separate authorization; no force-push, reset, history rewrite or remote main changes. If a critical gate fails, stop and report it without claiming success.

Stop after the accounting/costing/purchase slice. Do not start Phase 3.4 sales/collections, supplier returns/rebates, stock/cash reconciliation, full financial reporting, licensing, backup UI or any screen work. The separate UI Agent receives the project only after backend implementation and explicit stage transfer.
