# TAGERLY — Phase 3.8: Safe Transaction Corrections & Opening Balances

**Role:** Backend Engineering Agent ONLY  
**Baseline:** `a0d0fa4 feat(backend): implement Phase 3.7 expenses and reports`  
**Project:** `G:\projects\tagerly`  
**Goal:** Implement safe, auditable transaction corrections/cancellations and practical opening balances using the existing production accounting, MWA, stock, cash, party and reporting engines.  
**Out of scope:** Flutter UI, screens, routes, widgets, design system, Stitch, new tax features, later cash supplier rebates, licensing/backup implementation, and the next phase.

## 1. Mandatory project rules and owner decisions

Read root `AGENTS.md`, `docs/PROJECT_CONTEXT.md`, `docs/BUSINESS_DECISIONS.md`, `docs/BUSINESS_RULES.md`, `docs/ACCOUNTING_ENGINE.md`, `docs/DATABASE_DESIGN.md`, `docs/DATABASE_PERFORMANCE.md`, `docs/IMPLEMENTATION_ROADMAP.md`, Phase 3.5–3.7 reports and relevant actual source/tests. Resolve paths against the repository. Load the relevant skills explicitly:

- `$tagerly-engineering`
- `$tagerly-database`
- `$tagerly-business-engine`
- `$tagerly-performance`
- `$tagerly-data-safety`
- `$tagerly-testing`
- `$tagerly-delivery`

Apply the existing Product Simplicity Principle and relevant UI/UX skill guidance when designing presentation contracts, without changing UI code. The representative is not an accountant. No manual journal entries, account selection, duplicate data entry, mandatory opening wizard, mandatory daily opening/closing or extra adjustment screen.

The owner approved: opening cash, stock, customer and supplier balances; reliable stock acquisition cost; safe modification of posted operations; cancellation through reversal of effects; preservation of original history; no hard deletion; no unsafe dependent corrections; continued deferral of cash rebates and specialist tax features. Previously approved policies remain in force: owned stock, exact MWA, one practical latest purchase price, original invoice prices for returns, multiline documents, explicit confirmation and atomic postings. Do not mark unrelated Q decisions approved. Record the precise approved clauses in existing business decision documentation.

The conservative implementation rules below define a bounded technical slice. Where a case requires a genuinely new accounting or historical-restatement policy, reject only that case safely and report the exact decision required. Do not invent a policy or hide the limitation behind a generic adjustment command.

## 2. Inspect before changing code

- Verify branch, status, baseline and untracked files; preserve all existing work. Do not reset or rewrite history.
- Inventory all existing commands, repositories, receipt identities, account mappings, cash funding, historical price events, stock and party balance projections, daily reporting summaries, source links and return/collection dependencies.
- Locate any existing opening-balance or reversal code and reuse it. Do not create duplicate posting engines or competing sources of truth.
- Trace canonical writes and projection updates for purchases, sales, collections, supplier payments, expenses, withdrawals, returns, reconciliation and funding.
- Build a small operation coverage matrix: supported safe correction, supported cancellation, conditions, blocked dependencies, and tests. Keep it in the phase report, not a new design document.
- Inspect actual schema v8 and migration history. Add a schema version only if required; do not redesign established tables without evidence.

## 3. Opening balances — optional, simple, traceable

Opening balances represent business assets and obligations that existed before adopting Tagerly. They are not new trading activity. Allow optional setup in separate small actions and reuse defaults, rather than force an all-at-once wizard. An empty business can immediately start buying and selling. Use explicit typed opening commands, not fabricated purchases, sales, collections or payments.

### 3.1 Cash

- Accept a known starting cash amount for the existing supported cash account/location, with an explicit opening effective date consistent with the existing date policy.
- Increase cash against the documented opening equity/clearing account; no sale, income, collection, funding double count or profit effect.
- Zero opening cash requires no financial movement. Negative physical cash is not permitted.
- Keep opening cash distinct from later owner funding, personal withdrawals and reconciliation adjustments.

### 3.2 Inventory

- Support one multiline opening-stock document for multiple products and supported locations/units; default location is resolved by the system where unambiguous. Reuse product/unit selection, exact conversion, quantities and money primitives.
- The user provides actual opening quantities. For positive stock use a trustworthy acquisition cost, expressed in the chosen unit and normalized exactly. Reuse a known documented cost when appropriate; an initial price manually supplied during setup must be explicitly confirmed as the acquisition cost before use. Never silently treat a selling price, unknown cost, default estimate or zero as known cost.
- If cost is unknown, return a typed actionable validation result; let the user supply the known purchase price in the same future setup workflow or leave that line unposted. No invented cost and no silent zero-cost stock. A genuinely documented zero-cost case requires an existing approved policy; otherwise defer it.
- Accept quantity and acquisition value; establish MWA carrying value using exact arithmetic. Preserve source, unit conversion and value snapshot. Do not generate fake supplier obligations, purchase invoices, commercial purchase events, sales or expenses.
- Opening price may populate the existing initial-price fallback only if appropriate and explicitly confirmed; it must never replace an actual latest commercial purchase price or falsely claim a purchase occurred. Presentation still exposes one practical purchase price.
- Preserve one authoritative stock movement/journal trail and update existing stock projections atomically. Never overwrite current stock directly.

### 3.3 Customers and suppliers

- Support opening receivables, payables and opposite-sign balances (advances/credits) for existing valid parties. Reuse the signed balance convention already used by the project and add tests for both signs.
- Presentation uses practical direction and amount: customer owes you / you owe customer; you owe supplier / supplier owes you. Do not ask for debit/credit or internal account codes.
- Link each entry to the party, opening document, effective date and posting order; include it in account statements and current balances without fake invoice, collection or payment.
- Keep counterpart entries in the documented opening equity/clearing account. No effect on sales, purchase totals, expense totals or profit. Existing allocation behavior must remain coherent; do not invent historical invoice allocations.

### 3.4 Duplicate initialization and late setup safety

- Opening balance commands must be idempotent, with explicit unique logical opening identity per applicable cash account, product/location or party, independent of the request ID. Protect against two different request IDs creating the same opening balance twice. If existing design uses opening batches, enforce equivalent per-entity protection.
- Permit optional setup of previously untouched entities later, where no dependent posted activity makes opening semantics ambiguous. Define and enforce eligibility using bounded indexed checks. Do not make an entire business restart setup because another entity already has activity.
- For entities with existing posted activity, do not silently insert backdated stock/cash/party openings, overwrite current balances or recalculate historical COGS. If a safely supported opening correction is possible, use the correction mechanism; otherwise explain that the existing history prevents this opening and direct to an appropriate already-approved workflow only if semantically valid.
- No opening balances every day, year or app restart. Never reset the ledger. Preserve historical opening records. For subsequent actual funding, purchases, reconciliation or balance changes use the appropriate existing operations, not another opening entry.
- Record how opening entries affect cash-flow period opening/closing and as-of queries; never double count them. If historical as-of reads are not correctly supported, do not label current values as historical.

## 4. Safe correction and cancellation engine

### 4.1 Distinguish correction from business return

A return represents actual goods returned. A correction fixes a mistaken recorded operation. A cancellation voids an erroneous operation via a linked reversal. Never simulate correction as a fake physical return, fake purchase, fake payment or fake cash variance. Keep original documents, receipts, prices, COGS, journals and source facts immutable. Append linked corrective events with an auditable lifecycle/projection and stable document identity. Do not hard-delete or mutate posted amounts. Ordinary draft edits remain governed by existing rules.

### 4.2 Required commands and scope

Implement reusable typed correction preview, cancellation and replacement commands for the owner-approved operation types where safety can be proven: purchase, sale, collection, supplier payment and expense. Include opening-balance correction/cancellation where independently safe. Reuse common posting and reversal infrastructure, not one giant generic editor. Inspect returns, funding, withdrawals and confirmed reconciliation adjustments for dependencies; do not open unrestricted corrections for these additional types if not covered by an approved policy. Report unsupported cases explicitly.

- Preview derives authoritative original values, dependencies, balances, allowed actions, and resulting practical amounts. No writes in preview.
- Cancellation reverses the exact canonical posted effects of the selected operation, not values recalculated from current price lists or current MWA.
- Replacement reverses the original and posts the validated corrected command in the **same database transaction**, using existing calculation and validation rules. No intermediate committed state.
- Corrected inputs are based on the original operation with only requested edits. Do not silently reprice unaffected lines, change customer/supplier, payment amount, discount, location or date. Recompute only what the replacement legitimately changes under established rules.
- Correction posting time and original business date must remain separately traceable. Conservative default: append effects in the correction's allowed posting period, preserving original historical facts and reports for earlier closed/untouched dates. If the existing approved date/report policy does not settle attribution, gate cross-period corrections instead of inventing historical restatement. No arbitrary backdated MWA replay or silent recalculation of unrelated past sales.
- Use stable root/original/reversal/replacement links and effective-document status. Repeated correction chains must not allow a cancelled/superseded version to be reversed again. Existing receipt semantics must handle retries safely even after the original status changes.

### 4.3 Dependency gates (fail closed where unsafe)

Check dependencies inside the actual serialized transaction, not merely in a UI preview. Use explicit source references, current projections and indexed existence/version checks, not full-ledger scans. Balance being sufficient is necessary but not sufficient.

| Operation | Minimum safety conditions |
|---|---|
| Purchase | No dependent returns; no subsequent affected stock/cost activity that makes exact reversal unsafe; no consumed/allocated advance or settlement dependency that cannot be preserved; cash, party and stock guards pass. |
| Sale | No dependent returns or incompatible settlement/credit allocations; stock restoration and replacement COGS are provably valid under approved MWA semantics; cash/party guards pass. Gate later cost-sensitive stock activity unless proven safe. |
| Collection | No subsequent use/allocation of the collected advance or other incompatible account dependency; reversal cannot make cash negative; preserve correct account/credit signs. |
| Supplier payment | No later incompatible application of the supplier advance or settlement; preserve original cash and account effects, including actual payment allocation if any. |
| Expense | Exact reversal of cash and historical category/amount, with valid cash for replacement and no incompatible dependencies. |
| Opening balance | Only if no dependent activity or other approved proof permits exact reversal/replacement without corrupting stock, cash, party or historical reports. |

Do not reverse a purchase using current average cost; do not restore a sale at a later average instead of the original posted cost. For same-product repeated lines, multiple units, gifts, allocated discounts and final stock depletion, use existing exact arithmetic/conservation rules. If a later event touched affected stock/cost, a conservative indexed rejection is acceptable rather than attempting risky replay. Do not silently detach dependent returns, allocations or reconciliations. Check relevant cash/stock nonnegative invariants after the combined command and at appropriate engine boundaries. Never bypass guards with direct SQL balance edits. Do not require correcting unrelated records when there is no actual dependency.

### 4.4 Latest purchase price

- Reverse/supersede the commercial purchase price event only when correcting or cancelling the erroneous purchase itself; an actual physical return is not a purchase-price correction.
- Reuse the existing immutable price event/reversal projection and deterministic order. Recompute from valid commercial events with indexed lookup if the latest event is invalidated.
- A corrected commercial price comes from the replacement purchase, not current MWA. Gift-only lines cannot overwrite the latest price. If no valid actual purchase remains, expose the existing appropriate initial fallback or no price, never fabricate a purchase.
- Preserve original price and acquisition cost facts for audit. Do not recalculate unrelated historical COGS or update sales price tiers automatically.

### 4.5 Accounting, summaries and read semantics

Use balanced canonical journal reversals with original historical amounts. Reuse existing accounting, stock, cash, party and projection routines. Preserve exact signed changes and validate quantity/value conservation. Store typed source links and correction metadata; a simple optional explanation or system reason is sufficient in ordinary use unless a specific required policy says otherwise.

Phase 3.7 daily summaries and report projections must update atomically for every opening/correction/cancellation. Define one consistent effective-event interpretation:

- Account statements, stock movements, cash flow and profit must reconcile with the journal and original + reversal + replacement facts.
- No double counting if queries also display effective document status. Do not hide an original in aggregation and subtract its reversal again.
- Preserve audit visibility of all versions, while the ordinary invoice list clearly distinguishes cancelled/modified documents and opens the effective version. Allow simple access to original history without forcing it into normal workflow.
- Opening assets/liabilities never inflate period trading totals/profit. Correction of revenue, COGS or expense adjusts only the appropriate approved reporting period and classification; do not report reversal cash as a new collection, supplier payment or sale unrelated to the correction.
- Rebuild or backfill projections from authoritative facts where needed, verify incremental updates match a rebuild, and avoid mandatory rebuild on normal startup/read.

## 5. Atomicity, idempotency, concurrency

One transaction must encompass receipt, validation, original lifecycle reference, reversal, replacement (if any), stock/cash/party balances, price events, journals, report summaries and audit references. No nested independent commits, no partial documents. Fault injection after reversal and after replacement must leave original operation effective and all balances/receipts/projections unchanged on failure.

Use existing semantic request fingerprint and stable result receipt. Identical retries return the original result; conflicting requests fail. Enforce at most one successful reversal of a particular effective version using database constraints and guarded writes. Different concurrent operation IDs targeting the same version cannot both succeed. Reject stale preview versions, including relevant stock, party, cash, return and allocation changes. Validate serialized transaction behavior with deterministic race tests, not just sequential mocks.

## 6. Presentation contracts — no UI work

Provide minimal typed read/command contracts for the future UI Agent:

- Optional opening balances per task: cash amount, existing products and actual quantities/known purchase price when required, party and amount/direction. Reuse bounded picker/search and default location.
- Existing document detail with `canEdit`, `canCancel`, status and actionable blocked reason; do not expose internal journal account IDs, MWA data or dependency graph as form inputs.
- Edit preview and confirm from the existing invoice/detail workflow. Cancellation requires explicit confirmation. Do not require manual reversal followed by a second invoice from the user.
- Return typed domain errors that can be localized later: stock already used, linked return exists, advance already used, insufficient cash, operation changed, opening already recorded, missing reliable cost, unsupported correction period.
- No tax, specialist accounting, or advanced options in the ordinary representative-facing contract. No UI, localization files, routing or design-system changes in this phase.

## 7. Query-driven database and migrations

- Start from existing schema v8, not a greenfield model. Add minimum justified schema/index changes for opening identity, document version/reversal links and dependency lookups. Prefer real FK/unique/CHECK constraints where possible; generated Drift files must be generated, not manually edited.
- Use current projections for eligibility/preview balance reads; use indexed existence queries on relevant product/location, party, source document, allocation and posting sequence. Avoid scanning all history for each line. Batch multiline checks and reads. No N+1, SELECT * for broad lists, deep OFFSET or unbounded in-memory lists.
- Preserve deterministic keyset order and bounded results for history and audit. Choose composite indexes matching actual filters and sort; avoid redundant indexes and unnecessary write amplification. Validate actual query plans, not invented sample SQL.
- If migration is needed, increment version and preserve all v8 facts, IDs, price events, report projections, balances and operation receipts. Test from real nonempty v8 schema including prior returns, reconciliation and expense history; test upgrade from earlier supported versions through existing chain where feasible. No destructive reset, data deletion or plaintext fallback.
- Verify real encrypted relational database with existing cipher, FK, WAL and FULL. Preserve established security configuration. Test correct/wrong key, persistence/reopen and migration; do not disable TLS or security checks. No secrets in logs or Git.
- Benchmark the real production command and read path on encrypted fixtures (not disposable proof tables): multiline opening, correction preview, cancellation, replacement, dependency rejection, history, dashboard/profit after correction. Capture P50/P95/max, data sizes, hardware, cipher, warmups, sample count, query plans, DB/WAL/checkpoint and host limitations. Reuse existing harness, with 10k/100k/1m representative histories where practical and clearly disclose any omitted scale; no artificial claim of Android performance. Retain goals for ordinary save P95 under 200 ms, search/balance under 100 ms, first page under 200 ms, dashboard under 500 ms on agreed target hardware, not guaranteed by host measurements.

## 8. Automated acceptance tests

Add meaningful focused regression tests (real DB, not only isolated calculators) and run the full suite.

**Opening balances:**
- Empty business can trade without initialization; opening multiple products/units updates exact inventory values, creates no purchase/price event and does not inflate sales/profit.
- Cash opening and positive/negative customer/supplier opening balances reconcile with equity/clearing and statements, no fictional money movement for party/stock initialization.
- Duplicate logical opening using different request IDs, identical retry, conflicting retry, later untouched-entity opening, and blocked late opening for an entity with dependent activity.
- Missing/invalid opening cost, invalid quantities, overflow, conversion snapshots, initial-price fallback and preservation of actual latest purchase price.
- Opening example: cash 10,000 EGP; 100 units at 40 EGP; customer owes 1,500 EGP; supplier owed 800 EGP. Inventory 4,000; opening net equity 14,700; current cash 10,000; profit and trading sales/purchases zero. Then sale of 20 units at 60 EGP, full cash: cash 11,200; inventory 3,200; COGS 800; net profit 400 absent other movements; party opening balances unchanged.

**Corrections:**
- Safe purchase and sale cancellation/replacement, multiple lines/repeated product, price tiers/discounts/bonus/unit snapshots, cash/credit/partial cases.
- Safe collection, supplier payment and expense cancellation/replacement; advances, overpayment and historical expense category snapshots; no fabricated sales/profit.
- Example: cash funded 10,000; purchase 100 units at 40 for cash; sale 20 units at 60 cash; correct that sale to 10 units at 60 with actual cash receipt 600 (no subsequent dependencies; same supported reporting period). Final cash 6,600; inventory 90 units worth 3,600; COGS 400; net sales 600; profit 200; original facts remain auditable; replacement and reversal not counted twice. Full cancellation of effective sale restores cash 6,000 and inventory 100 units worth 4,000 with net sales/COGS/profit zero for the trading activity in that same period.
- Purchase cancellation when it was latest restores previous valid purchase price; cancellation of the only actual purchase uses fallback/absence correctly. Physical return never behaves as a price correction.
- Reject correction with later dependent stock movement/return, consumed advance, incompatible settlement, insufficient cash, stale preview, unsupported cross-period policy or missing authoritative facts. Assert no side effects on rejection.
- Concurrent correction/cancellation, repeated chains, identical/conflicting retries and forced failures between reversal and replacement. Verify journal balance, stock quantity/value conservation and all projections against canonical facts.
- Daily/report summary consistency before/after rebuild; historical price and original COGS unchanged; ordinary and audit history visibility; bounded cursor correctness; migration, encryption, restart and query-plan tests.

## 9. Quality gates and delivery

Follow naming, folder responsibility, meaningful comments, typed errors, exact money/quantity, single-source business logic and reusable contracts in installed skills. No unrelated refactors, dependencies, generated file manual edits or oversized generic services. Use existing architecture, not a new framework.

Run formatting, necessary code generation, focused analysis, full `flutter analyze`, focused and full tests, migration/encryption tests, actual query-plan benchmarks and `git diff --check`. Report exact outcomes, including existing 20 deprecation infos if still present; do not suppress findings. Attempt Android integration only if a valid device/build environment exists; retain TLS/ABI/release/device gates honestly.

Update existing business decisions, accounting/database/performance, project context and roadmap documents only as needed. Write one concise `docs/PHASE_3_8_CORRECTIONS_OPENING_BALANCES_REPORT.md` with the operation coverage matrix, implemented policies, blocked cases, migration, tests, benchmarks, changed paths and remaining decisions. Explicitly distinguish supported safe corrections from blocked arbitrary historical edits, opening initialization from ordinary funding, and verified host behavior from unverified Android behavior.

Review the complete diff; preserve unrelated untracked skill notes; verify no UI or next-phase changes. Create a focused local commit only after the approved scope passes quality gates, e.g. `feat(backend): implement Phase 3.8 corrections and opening balances`. No push, merge, reset, force-push or history rewrite. If a gate cannot be completed, report the exact blocker and do not mark that gate passed.

**Stop after Phase 3.8. Do not implement licensing, backup, tax, later cash rebates, or UI.**
