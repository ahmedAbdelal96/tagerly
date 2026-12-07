# TAGERLY — Phase 2: Business Rules & Database Engineering

**Product:** Tagerly / تاجرلي  
**Project root:** `G:\projects\tagerly`  
**Current scope:** Android-first, offline-first commercial product.  
**Milestone:** Engineering specifications and implementation roadmap, not live financial feature implementation.

## 1. Owner decision — confirmed

The representative **purchases and owns the goods** obtained from the supplier/factory. The representative is an independent buy-and-resell trader, not a commission agent holding consignment stock. Profit arises from the difference between net sales revenue and cost of goods sold, less applicable expenses and recognized losses.

Record this as the owner-confirmed answer to Q-01 (verify the identifier against the original business requirements). Consignment, commission and company-owned stock are outside V1. Do not build a speculative second accounting engine.

A purchase and its payment are economically distinct, but the UI may capture both in one simple operation. An unpaid purchase creates supplier payable; an immediate payment reduces it and cash, without double-counting. A sale similarly captures cash, credit or partial payment in one operation.

Other accounting details remain proposed until supported by existing confirmed requirements or explicitly approved. Do not present this brief as blanket approval of Q-02 through Q-14.

## 2. Read and reconcile existing sources

Read `AGENTS.md`, all relevant documents under `docs/`, the current Flutter foundation, lockfile, existing proof database/tests, and Stitch references only as advisory visual material. Recover the exact original Q-01 through Q-14 and reconcile any duplicate questions or IDs in Stitch exports. Preserve stable requirement identifiers, cite the source file/section for each decision, and distinguish owner-confirmed rules, engineering proposals, business questions, and deferred features.

Inspect the current local Git branch and actual commit; the last owner report names `codex/foundation-finalization` / `ae4e21f`, while an older embedded report names `0a64a8b`. Do not assume either is still HEAD. Preserve current work and recovery copies. No destructive Git operations, force push, history rewrite, TLS bypass, or unnecessary environment rework.

Windows proof and 18/18 tests were reported successful; encrypted Android native packaging, APK builds, runtime, ABI support and physical-device performance remain unverified due to external TLS/device blockers. Keep those gates open. Do not repeat already completed work unnecessarily, and do not treat host CLI benchmark figures as mobile acceptance evidence.

## 3. Product and UX constraints

- Generic trading product: products, units, customers, suppliers and stock locations are configurable; never hardcode sacks, detergent, factory or vehicle in business logic.
- First customer uses one vehicle as the default stock location. A purchase is one action, automatically increasing stock and updating supplier/cash accounts. No separate goods receipt or loading screen. Supplier return is one action, automatically reducing stock and updating supplier accounts. Physical unloading does not automatically justify erasing shortages.
- A sale is one screen and one save: choose customer, price list, quantities, optional discount, and cash/credit/partial payment. Automatically post all effects.
- Collections, supplier payments, expenses, returns and count adjustments follow the same one-operation principle. No mandatory day-opening workflow, manual posting, or accounting jargon in UI.
- Preserve quick Arabic RTL, natural Egyptian-friendly copy, large touch targets, small-screen support, local Cairo font, blue #175CD3, shared Material 3 tokens and components.
- Historical search spans all retained years, not only the loaded page. No annual database reset or mandatory history deletion. No mandatory server, cloud, or internet for core use.
- Preserve the existing pragmatic modular structure. Extend shared money, quantity, pagination, error and UI primitives rather than duplicating them. Avoid speculative abstractions and excessive packages.

## 4. Resolve and document business rules

Create a decision register with original IDs, exact question, known evidence, recommended resolution, affected operations, risk, status and owner action. Do not invent policy to close unanswered questions. Group remaining decisions by actual impact; only block slices that depend on them.

Recommended baselines to validate, NOT blanket owner approval:

- Actual purchases and owned stock: confirmed above. Supplier cash remittance ordinarily means supplier payment; confirm any special settlement arrangements. Support multiple suppliers and a default single stock location; future multiple locations without a complex default workflow.
- Pricing: configurable wholesale, semi-wholesale and retail lists, historical price snapshots and optional authorized invoice override. Choose the customer's default/last price list automatically but allow changes. Do not change historical posted prices when master prices change.
- Fixed or percentage invoice discounts on both sales and purchases, mutually exclusive in V1 unless source requirements explicitly differ. Define allocation, rounding, limits and zero-total behavior. Record supplier rebates separately where not part of original invoice; confirm how retrospective rebates affect inventory cost and COGS.
- Bonus stock: distinguish paid and free quantities (one simple editor); total physical quantity enters stock, and actual paid cost is allocated consistently. No mandatory promotion/target engine; support a manually recorded supplier discount/rebate.
- Customer collections and supplier payments independent of invoices, with opening balances and signed debit/credit balances. Clarify allocation to specific invoices versus account-level settlement, advances, refunds, anonymous cash sales, and cash-negative policy. Do not assume customer debt equals cash or profit.
- Inventory costing: evaluate perpetual moving weighted average as the proposed V1 default against FIFO and actual first-customer return behavior. Decide before schema freeze. Explain exact rounding, total-cost conservation, zero-stock residuals, bonus goods, sale returns, purchase returns, and backdated corrections. No floating-point money.
- Supplier return: distinguish inventory carrying value from supplier-agreed credit amount. Link original purchase where available, retain original effective unit cost, and specify explicit variance handling if the return credit differs from carrying value. Do not silently create negative inventory value or rewrite historical profits.
- Customer return: reference original sale, prevent excess return quantities, handle refund/credit separately, and specify cost reversal using original posted COGS with explicit damaged/non-resalable stock treatment. Define unlinked returns if needed.
- Stock and cash count: record expected and actual values, timestamp/cutoff, differences, review status and approved adjustment separately. Never interpret blank as zero. Do not silently erase historical differences on correction or return-to-supplier. A resolved difference remains auditable. Do not count the same loss twice.
- Corrections: draft vs posted, immutable posted economic events, reversal/replacement, idempotency, explicit handling of backdated operations and subsequent costing/aggregates. Recommend a simple user-facing correction flow that does not expose journal mechanics. Clarify period lock/backdating policy.
- Expenses, opening capital, withdrawals, transfers, customer/supplier credits and cash adjustments must not be conflated. Define reports for gross vs net sales, COGS, gross profit, expenses, approved losses, net profit, debt, cash and stock value. Tax/VAT scope must be explicit; no invented statutory compliance.
- Permanent codes and stable IDs; deactivate rather than delete referenced master records. User-facing document numbering must not be used as sole idempotency identifier.
- Licensing, device support and future platform scope must be recorded as approved/proposed/deferred separately.

## 5. Accounting and inventory specification

Design a single shared pure-Dart business engine with an internal balanced financial posting model (no manual journals in normal user workflow). Define debit/credit conventions, monetary units, quantity precision, rounding and overflow bounds; ensure SQLite signed 64-bit limits and exact intermediate arithmetic are considered. Prefer a minimal chart of accounts with automatic party subledger attribution.

For each operation (opening balances, purchase, sale, collection, supplier payment, sales return, purchase return, supplier rebate, expense, cash/stock adjustments, correction/reversal, and applicable transfers/withdrawals), document:

- User inputs and defaults; business validation; stock, customer/supplier and cash changes; financial postings; cost and profit impact; historical reporting impact; transaction boundary; failure behavior and correction behavior.
- Distinguish operational quantity from monetary carrying value and cash flow from profitability. Establish conservation and balanced-posting invariants.
- Posting and mutable stock/balance checks occur inside one database transaction. Enforce unique operation ID with canonical payload comparison: identical retry returns the existing result; differing payload conflicts. No success acknowledgement before commit.
- Current balance projections and derived summaries update atomically with the source ledger; they must be independently rebuildable and reconcilable. No duplicate accounting path between features.
- Define exact historical report semantics (transaction date vs posting time, deterministic ordering, opening/closing balance and filters); specify effects of reversal and correction on summaries.

Include worked, testable end-to-end fixtures (amounts synthetic, policy assumptions labeled): purchase 100 units at EGP 400 with 3 bonus units and EGP 700 invoice discount; sale of 80 units with partial cash and credit, subsequent collection; supplier payment; customer return; stock count shortage; return of remaining stock to supplier; monthly report. Reconcile every step and show exact minor-unit allocation, including rounding residuals. Include distinct examples for supplier credit different from inventory value, later rebates, and corrections; if policy is unresolved, show alternative outcomes instead of choosing silently.

## 6. Production database design (documentation only)

Propose normalized Drift/SQLite schema with the smallest justified set of tables for master data, documents/lines, payments and returns, inventory and financial movements, reconciliation, current balance projections, report aggregates, configuration and audit references. Avoid unnecessary duplicate tables and generic EAV schemas.

For each table, specify purpose, columns/types/precision, primary and foreign keys, constraints, uniqueness, nullability, delete/update policy, immutable vs mutable fields, and indexes. Provide an ERD in Mermaid and a table dictionary. Map every business operation to its transaction write set and query read set. Explain how finalized history preserves historical quantities, conversion factors, effective prices, costs, discounts and currency. Use stable IDs and deterministic tie-breakers; avoid requiring cloud sync infrastructure in V1. Keep any future sync metadata minimal and justified.

Use a single local database service, existing Drift background execution proof, verified encrypted SQLite configuration, FK enforcement, WAL and durable synchronous FULL by default. No plaintext fallback. Specify startup/migration/backup boundaries and database lifecycle. The disposable proof is not a production schema; keep it isolated. Do not generate or implement final Dart tables, migrations or production data yet.

## 7. Long-term performance and acceptance strategy

Plan for years of uninterrupted use on low-end Android phones (2 GB RAM target to validate), including realistic 5/10/15-year datasets. Example stress model: 150 invoices/day × 365 × 10 years = 547,500 invoices and 2,737,500 lines at five lines/invoice, before financial and stock movements. Test full relational datasets, not only flat synthetic rows. Include skewed high-volume customers/products and large date ranges.

- Query shapes and composite indexes must support real screens: current balances, product/customer search, transaction history, statements, stock movement, count history, supplier account, monthly/annual reports and exact document lookup across years.
- Bound page size and cache memory, use deterministic keyset pagination, lazy rendering, cancellation/debounce for search, preserve scroll/filter state. Avoid unbounded reactive queries and full-history loading.
- Rebuildable current balances and justified incremental aggregates; avoid over-indexing and expensive write amplification. Use explain query plans, justify every material index, and define repair/rebuild behavior.
- Design reports and exports as bounded/background work; do not lock out ordinary sales for an unnecessarily long report or backup. Consider SQLite single-writer behavior, long-reader/checkpoint effects and bounded WAL growth; benchmark before adding connections or custom concurrency.
- Separate timing definitions: user-visible response vs durable commit vs query execution vs frame rendering. Preserve agreed P95 targets as goals, not achieved facts: lookup <100 ms, ordinary invoice commit <200 ms, first statement/stock page <200 ms, dashboard <500 ms, typical monthly report <1 s, cold startup <2 s, responsive 60 Hz target on agreed devices. Document test hardware, encryption, cache conditions, realistic load, repetitions, percentiles, RSS/peak memory, file/WAL size, frame timings, failures and regression thresholds. Do not reduce durability to reach speed targets.
- No mandatory deletion, archiving, annual reset or network dependence. Data migration and restore must also be tested on long-history datasets.

## 8. Security, backup, restore and upgrade contracts

Specify (do not implement yet) offline signed device-bound licensing, public-key verification, key separation and device transfer/recovery policy. Signing/private license keys stay outside source control and mobile app. Avoid claiming offline revocation or perfect tamper resistance. Activation must not destroy or strand customer data. Record tradeoffs of permanent vs expiring offline licenses and PIN/biometric protection separately.

Define encrypted DB key lifecycle, secure storage, recoverable encrypted portable backup independent of old device key, authenticated encryption, safe SQLite-consistent snapshot including WAL semantics, backup version/manifest, verified restore, integrity validation and atomic replacement. Include disk-full, interruption, corruption, wrong password/key, app reinstall, new device and old schema scenarios. External backup remains optional, but manual export and accessible recovery are essential; local-only backup cannot protect against device loss. Never commit credentials, user data, private keys or backup contents.

Define schema versioning independent of app version; migration per supported upgrade path, pre-migration backup, transaction/failure strategy, validation of balances and record counts, and safe recovery without destructive fallback. Maintain package ID and signing identity for APK updates; no production-signing readiness claims. Keep platform dependencies isolated for future Windows support without building desktop now.

## 9. Required Markdown deliverables

Create or update only necessary documentation, using existing files rather than duplicates:

1. `docs/BUSINESS_DECISIONS.md` — confirmed Q-01; remaining exact questions, recommendations, evidence, status and blocking scope.
2. `docs/BUSINESS_RULES.md` — operation rules, validation, workflow and acceptance fixtures.
3. `docs/ACCOUNTING_ENGINE.md` — financial and inventory posting matrix, costing policy alternatives, invariants, correction semantics, reconciled worked examples.
4. `docs/DATABASE_DESIGN.md` — proposed schema, ERD, data dictionary, transaction/read sets and constraints, explicitly mark provisional rules.
5. `docs/DATABASE_PERFORMANCE.md` — query/index plan, projections, long-history benchmark design and performance gates.
6. `docs/SECURITY_AND_LICENSING.md` — threat model, proposed license/key/recovery policies, limitations.
7. `docs/BACKUP_AND_MIGRATION.md` — durable backup/restore/upgrade contract and failure recovery tests.
8. `docs/IMPLEMENTATION_ROADMAP.md` — practical vertical implementation slices with dependencies, gates, UI reuse, tests, and blockers. Prioritize a small usable purchase → sale → customer collection → stock/account view slice once rules are approved; add returns, reconciliation and reports in dependency order. Do not create a separate implementation for every Stitch screen. Include security and backup gates before real customer data and Android verification before commercial release.

Update `AGENTS.md` and `PROJECT_CONTEXT.md` only where needed to record the new confirmed ownership rule, current milestone, authoritative reference hierarchy and unresolved gates. Do not silently override existing owner decisions.

## 10. Exit gate and final report

Stop after documentation and engineering design. No live financial operations, final production schema code, migrations, new UI features, dependency additions or environment changes in this milestone. Do not claim owner approval of remaining decisions or Android readiness. Commit reviewed Markdown changes locally if safe, preserving existing history; no push while trusted connectivity is blocked.

Report files created/updated; decision register summary with exact unresolved P0 items; chosen vs provisional architecture/costing policies; schema and index design rationale; sample fixture reconciliation results; roadmap dependencies; current Android/TLS/Git blockers; and precise owner decisions needed before the first affected implementation slice. Avoid arbitrary readiness scores. Provide a compact evidence-based recommendation for the next milestone.
