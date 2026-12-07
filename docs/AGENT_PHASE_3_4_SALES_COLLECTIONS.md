# TAGERLY — Phase 3.4: Sales, Collections & Customer Accounts

**Role:** Backend Engineering Agent ONLY
**Project:** `G:\projects\tagerly`
**Baseline:** Phase 3.3 local commit `1770410` (verify ancestry and current branch before editing)
**Goal:** Implement the production sale and customer collection slice using the existing purchase, stock, accounting, cash and MWA engine. No UI changes.

## 1. Read and reuse

Read root `AGENTS.md`, the latest `PROJECT_CONTEXT.md`, `BUSINESS_DECISIONS.md`, `BUSINESS_RULES.md`, `ACCOUNTING_ENGINE.md`, `DATABASE_DESIGN.md`, `DATABASE_PERFORMANCE.md`, `IMPLEMENTATION_ROADMAP.md`, and the Phase 3.3 report. Inspect actual Phase 3.3 code, migrations, tests and transaction boundaries. Reuse existing money/quantity types, units, master data, journal posting, cash funding, stock balances, operation receipts, encrypted database and query contracts. Do not replace working code with a new architecture.

Load `$tagerly-engineering`, `$tagerly-database`, `$tagerly-business-engine`, `$tagerly-performance`, `$tagerly-data-safety`, `$tagerly-testing`, `$tagerly-delivery`. Respect the Product Simplicity Principle. All technical names and meaningful comments in English; presentation contracts use semantic values and stable errors, not accounting terminology or raw SQL errors. Do not edit localization/UI now.

Owner-approved rules: trader owns goods; moving weighted average; latest valid commercial purchase price is the single practical purchase price; cash/credit/partial purchases and sales; anonymous fully paid cash sales; named customers for debt/advances; customer/supplier advances and opening balances; no negative cash or stock; explicit cash funding; no mandatory day opening. Keep any remaining decisions in BUSINESS_DECISIONS.md gated, including return valuation, later supplier rebates, count adjustments, taxes, and licensing. Do not treat the approved rules as approval of every edge-case policy.

## 2. Production sales command

Implement a typed sale draft, preview and posting service using existing conventions, not a parallel finance stack. A typical draft needs the selected price tier, product lines (product/unit/quantity and allowed price override), optional invoice discount, payment received, and a customer only when needed. Use the existing default stock location and cash account where unambiguous. Require explicit selection only when necessary. No mandatory day session, stock approval, manual journal selection, or separate stock issue command.

- Resolve wholesale, semi-wholesale and retail prices via existing price lists; choose a tier once per sale. Allow a deliberate per-line selling price override consistent with the documented workflow, without changing the master price list. Missing price is not silently zero. Preserve the price tier, actual price, unit, conversion snapshot, quantity, discount allocation, net amount and actual historical COGS per posted line. Keep purchase price distinct from sale price and inventory carrying cost.
- Support fixed/percentage invoice discounts per approved business requirements; validate bounds and define deterministic allocation of minor-unit residuals to eligible lines. No unapproved tax or promotional rules. Use exact arithmetic and overflow/bounds checks, not binary floating point for accounting. Preview and posting must share one calculation implementation; revalidate current inventory and all relevant facts inside the posting transaction. Handle stale previews with a clear typed result; never silently post a changed financial total.
- Fully paid anonymous sale is allowed. Credit or partial sale requires an active identified customer. Advance usage is supported for identified customers under documented policy; do not silently consume unrelated advances or double-count cash. If an overpayment is accepted, the extra is a customer credit, not sales revenue, and requires a customer. Never invent a cash inflow for an advance already held. Validate zero/negative inputs, inactive products/units/parties, stock location, available stock and aggregate demand across repeated product lines with different units.
- Post all effects in one atomic transaction: canonical sale header/lines, stock outflows, stock quantity/value projection, customer balance and statement movements if applicable, actual cash receipt, balanced journal entries, operation receipt and required read projections. A sale never changes latest purchase price. Reuse the existing whole-operation receipt and payload conflict policy; same operation + same canonical payload returns original persisted outcome; different payload rejects; rollback leaves no partial effect. Concurrent sales must not oversell.
- Never mutate posted historical facts. Do not add a sale correction/void/return workflow in this phase. Do not expose a production date override that can create invalid MWA history: follow documented posting/effective-date ordering; if backdated costing policy is unresolved, keep such posting gated with a clear error, and record the limitation. Distinguish effective date, posting sequence and creation timestamp.

## 3. Exact costing and journals

Use the existing approved MWA engine based on carrying quantity and total carrying value, per the existing valuation scope. Do not use latest purchase price as COGS. Reuse the engine's exact arithmetic, defined rounding and residual allocation. For repeated products, enforce deterministic line order and reconcile line COGS to aggregate carrying-value reduction; when stock reaches zero its carrying value must be zero, without losing residual money. Do not create a second independent cost calculator.

Preserve historical COGS and net revenue snapshots so later purchases, master-price edits or unit changes never rewrite past profits. Gross profit = net sales revenue minus historical COGS. Keep expenses/net-profit reports and return effects for their proper later phases; do not call gross profit net profit.

Example invariants (illustrative EGP, actual implementation in minor units): opening stock 100 @400; purchase 100 @500; total value 90,000 / 200; sell 80 @600; net sales 48,000, COGS 36,000, gross profit 12,000, remaining 120 units valued 54,000. If customer pays 20,000 then customer receivable is 28,000 and cash increases 20,000. Later collection of 10,000 reduces receivable to 18,000 and increases cash 10,000; it changes neither revenue nor profit nor stock. Test with bonuses, discounts and fractional conversions as well.

Reuse journal infrastructure with balanced debits/credits: cash/receivable (and applicable advance settlement) against revenue; COGS against inventory. Collection changes cash and receivable/customer credit, not sales revenue. Follow existing chart-of-accounts convention and prevent unbalanced or duplicate entries. Ensure reconciliation between journals, stock and party projections, with no manual accounting inputs required.

## 4. Customer collections and advances

Implement standalone customer collection posting. The ordinary command needs customer, amount, payment destination default when unambiguous, and optional note. Display-oriented preview returns amount owed before/after and any remaining credit. Support partial/full collection, overpayment/advance (identified customer), retry safety, atomic cash/account/journal updates. No need to require picking historical invoices for ordinary account-level collections. If invoice-level allocation is required by existing requirements, use the documented deterministic policy, preserving explicit allocations; if unsettled do not invent a policy or claim invoice-specific settlement. Do not conflate customer advances with revenue or supplier advances with expense.

Verify customer opening balances and stock/cash opening workflows against existing implementation. If approved opening-balance pieces needed by this slice are missing, implement only the documented prerequisites, with balancing and duplicate guards; otherwise report gaps and do not invent their offset accounts. Never create fabricated opening stock or cash for sales to pass.

## 5. Database and presentation contracts

Inspect existing schema first; extend via the next schema version only when needed. Preserve v3 data, encryption and all prior migrations. Use FK/CHECK/unique constraints and canonical identities. Keep immutable facts and rebuildable current projections. Reuse receipt, journal, cash, party and stock tables; avoid duplicate representations or redundant indexes unless measured need justifies them. Do not expose Drift entities directly as presentation contracts.

Provide typed, bounded read APIs for: product picker (selected selling price and available quantity), sale preview/result, recent sales/history with filters, sale detail, customer current amount owed/credit, customer statement with sale/collection references and correct opening/closing amounts, current cash, stock and minimal sales/gross-profit totals for validation. Keep latest commercial purchase price only where useful. Avoid exposing MWA, journal entries, default vs actual purchase fields, or financial jargon to ordinary user contracts. Distinguish sales, collected cash, debt and gross profit; never label sales or collections as profit. No new dashboards/UI.

Use selected columns, indexed filters, row-value keyset pagination where appropriate, stable tie breakers, bounded pages and no per-row queries. Statement balances must remain correct across page boundaries and filters without scanning all history per row. Use existing projections or justified checkpoints/aggregates rather than maintaining speculative reporting cubes. Inspect EXPLAIN QUERY PLAN for common and deep-page queries; test broad Arabic search and code search under realistic distributions. No unbounded reads or loading whole history into memory.

## 6. Verification and acceptance

Add focused tests covering:

- Cash anonymous sale, named credit sale, partial sale, fixed/percentage discounts, prices at all three tiers, explicit override and missing price.
- Correct MWA after real purchases, bonus items, multi-unit conversions, repeated products, rounding conservation, final stock depletion, historical cost/profit stability after new purchases and master-data edits.
- Reject aggregate oversell, zero/negative quantity, invalid discount, inactive data, invalid anonymous debt/credit, stale preview, invalid backdating; verify no financial effects on failure.
- Partial/full collections, advances/overpayment and their settlement per approved policy; collections do not affect revenue/stock/profit; supplier/cash opening integration where relevant.
- Balanced journals, projection consistency, repeat/conflict operation IDs, concurrent oversell attempts, injected failures and rollback across all effects, persisted restart on encrypted database.
- Migration preservation from a representative v3 database and earlier supported chain; no destructive fallback. Test wrong key/plaintext rejection and verify existing FK/WAL/FULL settings. Do not weaken durability to improve timings.
- Sale history, customer statements, picker/search, pagination boundary/tie tests, and deep cursor query plans. Include running balance correctness across filtered ranges/pages.

Run formatting, required Drift generation, targeted analysis, full Flutter tests, full analysis (report existing infos honestly), and diff check. Run encrypted relational benchmarks through the actual production database opening path: report fixture sizes, warm/cold methodology, iteration count, P50/P95/max, end-to-end posting/collection/picker/history/account query timings, query plans, storage/WAL/checkpoint impact and RSS measurement limitations. Include representative invoice sizes and existing 10k/100k/1m benchmark scale where practical, distinguish synthetic seeding from real posting, record any omitted scale with reason. Goals remain normal invoice save P95 <200 ms, typical search/balance <100 ms and first page <200 ms on target hardware; Windows native results are not Android acceptance. Avoid changing SQLite settings to make benchmarks look better.

Android/TLS are external blockers; do not bypass trust or claim mobile verification. Do not create an emulator prerequisite for unrelated host work.

## 7. Delivery and stop condition

Review actual changes against skills. No UI/screen/router/design-system/Stitch changes, no return/rebate/reconciliation/expense/full reporting/licensing/backup implementation, no unrelated refactor or dependency upgrades. Update only affected existing documentation and add a concise Phase 3.4 report with actual evidence and open decisions; no repetitive docs. Inspect `git status`/diff, preserve untracked notes, and create one focused local commit if acceptance passes. No push, force-push, main change or history rewrite without separate authorization.

Report commit, changed modules/schema, business decisions implemented versus still gated, test counts and exact commands, benchmark results and limits, any unresolved opening/advance/backdate/statement policies, and remaining Android/TLS issues. Stop after the sale and customer collection slice. Do not start Phase 3.5 or UI work.
