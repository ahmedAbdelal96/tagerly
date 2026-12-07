# TAGERLY — Phase 3.7: Expenses, Reports & Profit Engine

**Role:** Backend Agent ONLY  
**Baseline:** `2f44ba1 feat(backend): post Phase 3.6.1 reconciliation adjustments`  
**Scope:** Production expense and owner-withdrawal commands, financial and operational reports, query optimization, regression tests.  
**Out of scope:** UI/screens/routes/design system/Stitch, general invoice corrections, cash supplier rebates not yet approved, tax compliance, licensing/backup implementation and subsequent phases.

## 1. Mandatory preparation

Read root `AGENTS.md`, `docs/PROJECT_CONTEXT.md`, `BUSINESS_DECISIONS.md`, `BUSINESS_RULES.md`, `ACCOUNTING_ENGINE.md`, `DATABASE_DESIGN.md`, `DATABASE_PERFORMANCE.md`, `IMPLEMENTATION_ROADMAP.md` and relevant existing phase reports. Load `$tagerly-engineering`, `$tagerly-database`, `$tagerly-business-engine`, `$tagerly-performance`, `$tagerly-data-safety`, `$tagerly-testing`, `$tagerly-delivery`. Apply Product Simplicity Principle to all read/command contracts. Review the UI/UX skills for contract usability only.

Inspect actual source, schema v7, journals, posting commands, read models, projections, tests, local status and existing benchmarks. Preserve prior work and untracked notes. Identify canonical sources for every metric before implementing it. Do not duplicate the accounting/costing engine or introduce parallel ledgers. Treat existing documentation and report claims as evidence to verify, not proof of code behavior.

## 2. Owner-approved policies

- Business expenses reduce cash and net profit; recognize each expense once.
- Personal spending by the owner is a withdrawal from owner equity, not a business expense; reduce cash without reducing profit. Use a separate simple command/operation or explicit intent, not accounting account selection.
- Owner cash funding increases cash/equity, not revenue or profit. Reuse existing funding workflow.
- Customer collections and advances affect cash and customer accounts, not new sales or profit. Supplier payments and advances affect cash and supplier accounts, not expenses.
- Purchases of inventory are not an immediate business expense. COGS is recognized from historical posted sale cost facts using approved MWA. Never calculate past profit using today's purchase price or current average cost.
- Reconciliation shortages are losses and surpluses are separately identifiable gains, not sales. Use existing approved valuation and journal facts. Do not automatically charge a person.
- Supplier rewards received as goods use the existing purchase/bonus/free-quantity workflow. No separate incentive system; do not add a cash amount or payable for genuinely free goods. No double counting of their benefit in profit.
- Unapproved later cash rebates, supplier expense reimbursement policy, tax rules and general correction/reversal policies remain gated. Do not silently close them.
- No mandatory day opening or closing, no annual reset, no manual accounting classification required from the representative.

Update the existing decision records with the owner-approved scope above, keeping remaining gates open. If the current account map conflicts with these approved policies, resolve only within their authorized meaning; flag unresolved questions rather than guessing.

## 3. Expense and personal withdrawal commands

Implement using the existing production journal, cash, document, operation receipt and transaction infrastructure.

### Expense categories and workflow

- Seed a small set of stable default categories: fuel, transport/loading, vehicle maintenance, work meals, communications, other. Keep user-defined category creation/rename/deactivation simple. Use existing localization conventions or stable keys for built-in labels; do not edit UI or localization files without explicit stage authorization.
- Expense input: category, amount, optional note and effective date (default today using established application time conventions); default cash account/location when unambiguous. No journal account or cost calculation input. Support category management without erasing historical references. Define whether historical labels are snapshotted or reflect a rename and test the chosen consistent behavior.
- Positive exact amounts only. Validate currency, numeric bounds, valid category, cash availability and date rules. Do not permit negative cash, implicit funding or hidden balance changes. Do not silently reinterpret a personal withdrawal as an expense.
- One atomic transaction: expense document, cash movement, balanced journal, receipt/idempotency and applicable report projections. Identical retries return original result; conflicting retries reject. Concurrent outflows must not overdraw cash.
- Record owner withdrawals through a separate clear intent, with amount and optional note only; journal against owner equity using the existing canonical account model. Do not count withdrawals in operating expenses or profit.
- Preserve audit references and posted immutability. Do not implement delete/edit of posted financial facts or unapproved general corrections. Use existing approved reversal mechanisms only if explicitly applicable.
- Provide bounded expense history, category filtering, detail and totals by period, and withdrawal history with links to the original operation.

## 4. Financial reporting definitions

Use one canonical metric definition shared across dashboard, detail reports and export-ready read contracts. Document source tables, signs, date semantics and rounding for every total. Keep accrual/trading profit separate from cash movement.

| Metric | Definition |
|---|---|
| Gross sales | Posted commercial sales before sale discounts and sales returns, using stored amounts |
| Sales discounts | Posted sales discounts, allocated to lines exactly once; define return treatment consistently |
| Net sales | Sales after discounts less net sales-return values; use stored signed facts so returned discounts are not deducted twice |
| Net COGS | Historical posted sale COGS less the historical COGS actually reversed by approved returns |
| Gross profit | Net sales minus net COGS |
| Business expenses | Posted business expenses net of any explicitly supported adjustments |
| Other inventory/return variances | Posted, separately identified gain/loss arising from approved supplier return valuation differences and other approved non-sales facts; include exactly once according to the existing chart and accounting policy |
| Count losses/gains | Stock and cash reconciliation shortage/surplus values, separated by type, using posted journals |
| Net profit | Gross profit minus business expenses, plus/minus approved other gains/losses and reconciliation variances, with no overlapping classifications |
| Cash movement | Opening cash for the period + classified cash inflows - classified cash outflows = closing cash |
| Current balances | Canonical current cash, inventory quantity/value and customer/supplier balances; independent of selected report period unless explicitly labelled as-of |

Where an approved account classification differs from a proposed label, preserve canonical accounting semantics and report the mapping. Do not infer cash from profit or profit from cash. Do not hide losses by flooring a result at zero. No floating-point finance. Use exact minor-unit arithmetic, checked bounds and deterministic allocations, preserving totals across line/item/category reports. Do not recompute old sales from live price lists or product master data.

### Cross-period returns and effective dates

- Report a return in its own effective posting period, based on existing approved accounting date semantics; never rewrite the original sale's period. Use historical price/discount/COGS facts from the source lines.
- Distinguish effective business date from audit timestamp/posting sequence. Use the established business timezone/date conventions and half-open intervals `[start, end)`; no locale-dependent SQL date parsing. Define today/week/month/custom ranges consistently. Validate boundaries at midnight and year/month transitions.
- Support backdated dates only within existing approved rules. Invalidate/update the affected historical aggregate bucket rather than treating every event as today's activity. Do not introduce a new retroactive-cost policy.
- Opening balances for a period are not revenue; ending balances include all relevant posted activity. If as-of balance calculation is not supported, label values current rather than incorrectly presenting them as historical.

## 5. Required report contracts

Build typed, bounded, task-oriented read APIs, not screens. Reuse existing read models and history APIs where suitable. Include clear period metadata, stable ordering, totals for the entire filtered dataset (not just the loaded page), and drill-down document identifiers. Return zero-valued empty-period totals and explicit empty lists. Distinguish missing data from zero.

1. Dashboard: today's net sales, customer collections, business expenses, net profit, cash on hand, customer amounts due, supplier amounts owed, inventory value. Separate advances/credits and other balances so opposite parties are not misleadingly netted. Avoid loading full histories.
2. Sales and purchases: period totals, quantities, discounts, returns and net values; bounded history with date/party/product filters where applicable; original document drill-down. Preserve purchase quantities (paid/bonus) and net values distinctly.
3. Product sales/profit: per product net sold quantity in base unit, net sales, net COGS and gross profit; return effects based on source facts; no unit-mixing or misleading grand total of incompatible product quantities. Do not allocate general overhead to products arbitrarily. Label product profit as gross product profit, not fully allocated net profit.
4. Stock: existing current quantity/value and movement history; report opening/closing as-of only when correct and tested. Separate latest commercial purchase price from historical cost facts; ordinary product views expose just one practical purchase price.
5. Customers and suppliers: existing current balances, statements, collections/payments/advances and period totals; preserve debit/credit meaning, linked invoices and opening/closing balances when applicable.
6. Cash: classified inflows/outflows and period opening/closing, including sales receipts, collections, purchases, supplier payments, expense, funding, withdrawal, refunds and cash reconciliation. Prevent counting one receipt twice through linked sale/payment documents.
7. Reconciliation: history and shortage/surplus quantities and posted monetary values, separately for stock and cash; uncounted or unconfirmed lines are not posted adjustments.
8. Profit: gross/net sales, discounts/returns, net COGS, gross profit, business expenses by category, approved other gains/losses, reconciliation and net profit. Never expose journals or accounting configuration in routine user-facing contracts.

For every report define representative-friendly semantics (e.g. “مكسبك”، “الفلوس اللي معاك”، “ليك عند العملاء”) without embedding UI strings in business logic. Keep structured errors and typed values; the UI Agent will localize and render them later. No arbitrary charts or export/PDF/Excel implementation in this phase.

## 6. Database and query engineering — mandatory

Design from real access patterns and inspect actual SQL before creating indexes or aggregates. Maintain normalized immutable source facts and derived, rebuildable read models.

- Reuse current balance projections. Do not scan all posted documents to open the dashboard or get a current balance.
- Use compact incremental daily aggregates only where measured workloads justify them (e.g. financial daily summary, product/day and expense-category/day if warranted). Keep a small set of useful dimensions; avoid a combinatorial table for every filter combination.
- Make aggregate source identity and signed contribution rules explicit. Update aggregates atomically with all relevant purchase/sale/return/payment/funding/withdrawal/reconciliation/expense commands; cover existing writers and retries. No duplicated counting. Do not add a second independent accounting source of truth.
- Provide a deterministic rebuild/reconciliation mechanism for any new derived projection, including existing-data backfill on migration, integrity comparison to canonical facts and idempotent restart safety. Do not publish incomplete totals as final. Avoid expensive rebuild on every startup.
- For arbitrary filtered reports choose measured indexed queries or appropriately keyed aggregates; do not use daily summary values for filters/dimensions they cannot represent. No silent approximate totals.
- Batch related reads, avoid N+1, `SELECT *` on large history, per-row lookups, deep OFFSET and unbounded materialization. Use established row-value keyset cursors with stable tie-breakers and matching indexes. Totals must be computed over all matching rows independently of cursor/page; do not invalidate a cursor silently when sort/filter changes.
- Evaluate index cost, cardinality, size, query plan and posting latency. Avoid duplicate indexes. Use `EXPLAIN QUERY PLAN` for representative filters and deep pages; distinguish justified bounded scans/aggregate scans from unbounded raw-history scans.
- Avoid excessive write amplification and synchronous heavy work on the UI isolate. Use the existing background database architecture. Preserve WAL, FULL synchronous, FK enforcement, exact arithmetic and encryption. Do not weaken durability for benchmark numbers.
- Prefer schema v7 reuse where practical; if new tables/columns are needed, add a forward migration preserving all records. Regenerate Drift files, never hand-edit generated code. Backfill existing non-empty v7 data and test upgrade to the new schema. Address disk space/WAL growth during rebuild/backfill and keep recovery safe; do not create an empty replacement database.

## 7. Correctness and acceptance scenarios

Add focused unit/integration/regression tests. Include a deterministic end-to-end fixture with independently computed expected totals; assert source facts, journal balance, cash, customer/supplier balances, inventory quantities/value, profit and projections all agree.

Suggested baseline fixture (minor-unit exact equivalent; no tax):
- Owner funds 10,000 EGP; buy 100 units at 40 EGP cash; sell 60 units at 60 EGP with 2,000 cash and 1,600 credit; collect 1,000 later; spend 200 on fuel; withdraw 100 personally.
- Before returns/reconciliation: sales 3,600, COGS 2,400, gross profit 1,200, business expense 200, net profit 1,000, cash 8,700, customer receivable 600, inventory 40 units valued 1,600. Purchases, collections, withdrawals and funding must not be mistaken for sales or expenses.
- Extend with purchase and sale discounts, bonus quantities, multi-line mixed prices, customer/supplier advances, sales returns across date boundaries, supplier returns with price/valuation differences, stock and cash count losses/gains, and both cash and credit refund paths using already approved domain rules. Derive expected results independently; do not merely compare two implementations sharing the same bug.

Required tests also cover:
- Expense/category validation, category rename/deactivation and historical integrity, withdrawal classification, insufficient cash and competing outflows.
- Same idempotency retry, conflicting payload, injected failure rollback and stale/concurrent posting where applicable.
- Empty period, no sales but expenses, negative profit, fractional units, rounding residuals, multi-line discounts, same-timestamp ordering, dates at month/year boundaries, arbitrary period ranges, and as-of vs current balances.
- Historical profit unchanged by later purchase price or average cost changes; return COGS follows source, not current cost.
- All report totals match independent ledger facts, including discount/return allocation, cash vs profit, advances and no double-counting reconciliation or other variances.
- Pagination totals are independent of page size; combined filters and deep cursor have no missing/duplicate rows for stable datasets.
- Derived aggregates match canonical facts after every relevant writer, retries, rollback, migration/backfill and deterministic rebuild. Test projection corruption detection/rebuild if introduced.
- Encryption persistence/reopen, wrong key rejection, no plaintext fallback, non-empty v7 migration, full existing test suite.

## 8. Performance evidence

Use the real encrypted relational DB (`AppDatabase.encryptedFile` or its canonical successor), verify cipher state and WAL/FULL/FK. Use realistic mixed documents, lines, parties, product distribution, returns and expenses spanning years; reuse existing fixtures/benchmark infrastructure. Test 10k/100k/1m documents or the largest feasible dataset and explicitly report omitted sizes/reasons. Measure cold and warm cases separately; state hardware, seed, records by table, periods, query shapes, warmups, repetitions, P50/P95/max, DB/WAL size before/after checkpoint and peak memory methodology. Do not extrapolate Windows measurements to Android.

Measure dashboard, common daily/monthly/custom profit queries, product report first/deep page, customer statement, cash/expense report, migration/backfill/rebuild, and purchase/sale/return/expense posting before/after aggregate changes. Include EXPLAIN evidence. Prioritize existing project targets (ordinary posting P95 <200 ms, search/current balance <100 ms, first page <200 ms, dashboard <500 ms) as end-to-end Android acceptance targets, not claims from host SQL timings. Investigate regressions and report tradeoffs rather than hiding slow cases or reducing durability.

## 9. Delivery gates

- No UI, routes, design system, Stitch or next-phase changes.
- Verify all approved metric definitions, posting invariants and simplicity contracts; preserve open policies.
- Run formatting, Drift generation if needed, targeted analysis, full `flutter analyze` and full `flutter test`, migration/encryption/regression tests, query-plan and encrypted benchmarks, `git diff --check`. Report exact outcomes; do not suppress pre-existing deprecations to make analyzer green.
- Attempt Android tests only if a supported target is available. Retain TLS, Android ABI/native encryption/key-provisioning, release APK and low-end Android runtime/performance gates if still blocked. No insecure TLS bypass.
- Update existing business decisions, accounting/database/performance/roadmap docs as needed; one concise `docs/PHASE_3_7_EXPENSES_REPORTS_REPORT.md` with implemented scope, metric mapping, schema changes, test results, actual benchmarks, limitations and remaining gates. No duplicate documentation or unrelated refactors.
- Review complete diff and ensure prior untracked notes are untouched. Create a focused local commit if acceptance gates pass; do not push without separate authorization. If a gate cannot pass, report why and do not falsely label the scope complete.

**Stop after Phase 3.7. Do not start UI, general transaction corrections or the next phase.**
