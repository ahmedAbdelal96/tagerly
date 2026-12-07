# Tagerly — Phase 3.6.1: Reconciliation Adjustment Posting

**Execution mode:** Backend Agent ONLY  
**Starting point:** Phase 3.6 commit `2186e0a`  
**Scope:** Activate approved non-zero stock and cash reconciliation adjustments using the existing Phase 3.6 schema, contracts, inventory, costing, accounting, and cash engines.  
**Out of scope:** UI implementation, screen changes, new navigation, sales/purchase workflows, general transaction corrections, and Phase 3.7.

---

## 1. Owner-approved policies — authoritative

Implement these approved policies as written. Do not silently substitute another valuation or accounting treatment.

### 1.1 Stock shortage

- A shortage is the negative difference between expected system quantity and physically counted quantity.
- Value the shortage using the product's **Moving Weighted Average (MWA) cost captured at the reconciliation snapshot/count time**.
- Post it as a distinct **stock-shortage expense / inventory-shrinkage** entry, reducing inventory quantity and value.
- Never automatically assign the shortage to the representative, an employee, a customer, or another party.
- Never rewrite or recalculate historical sale COGS.
- If the required MWA snapshot is missing, invalid, or cannot be proven, fail closed for that product. Never use zero or invent a cost.

### 1.2 Stock surplus

- A surplus is the positive difference between physically counted quantity and expected system quantity.
- Value it using documented acquisition cost.
- If a specific source purchase line is reliably known, use its historical effective acquisition cost, preserving its original unit conversion and applicable invoice discount/bonus allocation.
- Otherwise use the latest valid documented purchase cost available for that product.
- If a net acquisition-cost snapshot is unavailable, the approved fallback is the **latest valid commercial purchase price**, normalized to the inventory base unit.
- Gift-only events must never be selected as the latest commercial purchase price.
- Never use a selling price, price-list value, manually typed price from the representative, or zero as a substitute.
- If no reliable documented cost or latest valid commercial purchase price exists, fail closed and report the reason. Do not ask the representative to enter an accounting cost.
- Post the surplus as a distinct stock-surplus adjustment, increasing inventory quantity and value. Keep it separate from sales revenue and customer balances.

### 1.3 Cash shortage and surplus

- Compare physically counted cash with the system's expected cash balance at the reconciliation snapshot.
- A cash shortage is posted as a distinct cash-reconciliation variance/shortage entry and reduces cash.
- A cash surplus is posted as a distinct cash-reconciliation variance/surplus entry and increases cash.
- Never automatically assign either variance to a person, customer, supplier, or employee receivable/payable.
- Never classify a cash surplus as a sale or customer collection.
- Keep cash reconciliation variances separately identifiable in accounting records and reports; do not mix them into sales.
- Preserve the actual counted amount, expected amount, variance, timestamp, and resulting posting references.

### 1.4 User experience constraint

Tagerly is for a field sales representative, not an accountant.

- Keep the existing single-screen stock/cash reconciliation workflow.
- The representative enters actual quantities and actual cash only.
- Blank stock quantity means **not counted**. Explicit `0` means **physically absent**.
- Initially list only products with positive on-hand quantity at the selected location. Existing zero-balance products can be added inline through the existing bounded product search.
- Calculate shortages, surpluses, and cash differences automatically.
- The representative reviews and explicitly confirms from the same workflow.
- Do not introduce a separate adjustment screen, wizard, manual cost input, journal-entry form, or duplicate data entry.
- Keep presentation-facing contracts task-oriented and free of accounting jargon.
- No UI code or screen modifications in this phase.

---

## 2. First action: inspect and continue the existing implementation

Before coding:

1. Read `AGENTS.md`, `PROJECT_CONTEXT.md`, the Phase 3.6 report, relevant database/accounting/performance/data-safety documentation, and all applicable project skills.
2. Inspect the actual Phase 3.6 implementation at commit `2186e0a`.
3. Trace the existing reconciliation snapshot, save, confirm, idempotency, stale-protection, inventory balance, MWA, cash, journal, and projection paths.
4. Reuse existing schema v6 structures and established engines wherever possible.
5. Identify the smallest safe migration/API change, if any. Do not add a schema version merely for convenience.
6. Record any mismatch between approved policy and existing architecture before making an incompatible change.

Do not assume the previous report proves implementation details that are not present in the repository. Verify code and tests directly.

---

## 3. Required implementation

### 3.1 Stock reconciliation posting

Implement confirmation/posting for non-zero stock variances.

For every counted product:

- Preserve expected quantity and the cost snapshot used when the count was created.
- Preserve actual counted quantity.
- Calculate signed quantity variance deterministically.
- A blank/un-counted line must never be treated as zero.
- A zero-variance line must not create an inventory or journal adjustment.
- A shortage reduces stock to the confirmed physical quantity and posts its value using the snapshot MWA cost.
- A surplus increases stock to the confirmed physical quantity and uses the approved acquisition-cost priority in Section 1.2.
- Store the valuation source and cost snapshot used for every non-zero adjustment.
- Link the reconciliation document/line to generated stock movements and journal entries.
- Do not mutate historical purchase prices, historical purchase costs, historical sales COGS, or source invoices.
- Do not allow the same reconciliation line to be posted twice.
- Keep a complete audit trail; never hard-delete posted reconciliation history.

If some lines have valid valuations and others do not, do not partially post the document unless the existing domain contract explicitly supports independently confirmed line groups and the user can understand that behavior without a second workflow. Prefer fail-closed, all-or-nothing confirmation so the single-screen review remains coherent.

### 3.2 Cash reconciliation posting

Implement confirmation/posting for non-zero cash variances.

- Use the expected cash balance captured by the reconciliation snapshot.
- Use the physically counted cash entered by the representative.
- Post only the difference.
- Cash shortage reduces cash and creates a dedicated shortage/variance accounting entry.
- Cash surplus increases cash and creates a dedicated surplus/variance accounting entry.
- Do not create a sale, collection, customer balance, supplier balance, employee receivable, or employee payable.
- Preserve reconciliation and journal references.
- Zero variance must be confirmable without creating a financial movement.
- Reject stale confirmation if cash-affecting operations occurred after the snapshot, unless the existing implementation has a rigorously correct and tested rebase mechanism. Never silently apply a variance calculated against an obsolete balance.

### 3.3 Atomicity and idempotency

All effects of a confirmation must be atomic.

A successful confirmation must update, as applicable:

- reconciliation status and posting metadata;
- inventory balance projection;
- stock movement ledger;
- cash balance projection;
- journal entries and journal lines;
- shortage/surplus variance accounts;
- links from reconciliation lines to postings;
- audit/event records.

Requirements:

- One database transaction for the complete confirmation.
- Any failure rolls back every affected write.
- Repeated identical requests return the original result without duplicate movements or journals.
- Reusing an idempotency key with a different payload must fail with a typed conflict.
- Concurrent confirmation attempts must result in one posting only.
- Reuse the existing operation-receipt/idempotency mechanism where appropriate; do not create a competing mechanism.
- Enforce foreign keys and database constraints for document/line/posting relationships.
- Never trust client-supplied amounts or costs when they can be derived from persisted snapshots and domain records.

### 3.4 Stale snapshot and concurrency protection

- Reuse Phase 3.6 stale-snapshot protections.
- Verify inventory-affecting operations have not invalidated the counted expected quantity/cost snapshot.
- Verify cash-affecting operations have not invalidated the expected cash snapshot.
- Reject stale posting with a typed result that allows the same screen to refresh affected expected values and request review.
- Do not silently overwrite a newer stock or cash balance.
- Protect against concurrent sale, purchase, return, collection, supplier-payment, cash-funding, and reconciliation operations.
- Add deterministic concurrency regression tests.

### 3.5 Accounting and valuation details

- Reuse the established MWA engine and journal/accounting abstractions.
- Keep exact decimal/minor-unit arithmetic consistent with the existing financial engine.
- Avoid floating-point financial calculations.
- Preserve full precision in stored facts and round only at the established presentation/accounting boundary.
- Keep stock-shortage expense and stock-surplus adjustment accounts distinct and identifiable.
- Keep cash-shortage and cash-surplus variance accounts distinct and identifiable.
- Do not silently classify stock surplus as sales revenue.
- Do not silently classify cash surplus as sales or collection income.
- Do not rewrite prior periods or prior posted documents.
- Ensure journal debits equal journal credits for every posted adjustment.
- Ensure quantity and value conservation tests cover all supported paths.
- If existing chart/account mapping cannot safely represent an approved posting, fail closed and report the exact missing mapping rather than inventing an account.

### 3.6 Single-screen read contracts

No UI implementation is allowed, but verify that existing presentation-facing contracts support the approved workflow without another screen.

Expose only what the representative needs:

- product name and practical identifier;
- expected quantity;
- actual quantity;
- signed difference;
- simple status (not counted / matched / shortage / surplus / needs review);
- cash expected, cash counted, and difference;
- whether confirmation is available;
- a short actionable reason when confirmation is blocked.

Keep internal cost snapshots, journal account identifiers, valuation source codes, and accounting mechanics out of ordinary presentation-facing models. These may remain available to internal domain/accounting services and audit/reporting models with explicit access boundaries.

Do not expose multiple cost fields to the representative.

---

## 4. Database and query-performance requirements

Tagerly must remain responsive with years of data and large transaction histories.

- Use existing current-balance projections for opening a reconciliation.
- Do not rebuild stock balances by scanning historical movements when opening the screen.
- Keep the initial product list limited to positive on-hand stock for the selected location.
- Keep zero-balance product lookup bounded and indexed.
- Use batch reads/writes for multi-product confirmation.
- Avoid N+1 queries and unbounded history queries.
- Use deterministic keyset pagination for reconciliation history.
- Add or adjust indexes only after inspecting actual query plans.
- Validate important queries with `EXPLAIN QUERY PLAN`; confirm indexed searches where expected.
- Test datasets at 10k, 100k, and 1m relevant records where the existing benchmark harness supports them.
- Benchmark using the actual encrypted SQLite configuration and record the cipher in evidence.
- Measure list load, zero-stock search, save, confirmation, and reconciliation history separately.
- Report P50/P95/max, dataset size, hardware/host, encryption mode, warmup/iteration methodology, and database/WAL sizes.
- Do not present Windows benchmark numbers as Android performance evidence.

---

## 5. Migration and data safety

- Prefer reusing schema v6 if it already supports required posting references and status transitions.
- If a schema change is necessary, add a forward-only migration that preserves every existing record and relationship.
- Test migration from the actual previous schema version, including non-empty data.
- Never reset the database or recreate it empty to simplify migration.
- Test rollback and interruption safety.
- Verify encrypted database opening, wrong-key rejection, persistence after restart, FK enforcement, WAL and FULL synchronous behavior using the established project configuration.
- Never add a plaintext fallback.
- Never disable TLS or weaken security to work around environment blockers.
- Keep encryption keys and secrets out of source control and logs.

---

## 6. Required automated tests

At minimum, add regression tests for:

### Stock shortage
- Single-product shortage.
- Multi-product shortage in one reconciliation.
- Shortage valued at the MWA snapshot captured at count time.
- Later purchase price changes do not alter historical shortage valuation.
- Missing/invalid MWA snapshot fails closed.
- Shortage reduces quantity and inventory value correctly.
- No automatic employee/customer/supplier liability is created.

### Stock surplus
- Surplus with a documented source purchase line.
- Surplus using latest valid documented acquisition cost.
- Surplus using latest commercial purchase price fallback.
- Gift-only purchase event is not selected as latest commercial price.
- Unit conversion and original discount/bonus allocation are preserved.
- No valid cost source fails closed without a zero-cost posting.
- Surplus increases stock and value correctly.
- Surplus is not recorded as sales revenue.

### Cash reconciliation
- Cash shortage.
- Cash surplus.
- Zero cash variance.
- Cash variance does not create a sale or collection.
- Cash variance does not change customer or supplier balances.
- Cash variance is not assigned to a person.
- Stale cash snapshot is rejected.

### Integrity and reliability
- Blank quantity remains uncounted.
- Explicit zero creates the correct shortage when expected quantity is positive.
- Zero-variance confirmation creates no stock/cash/journal movement.
- Multi-line all-or-nothing rollback.
- Identical idempotent retry.
- Conflicting idempotency payload.
- Concurrent confirmation.
- Concurrent sale/purchase/return/cash movement.
- Journal balance invariants.
- Stock quantity/value conservation.
- Migration preserves existing Phase 3.6 data.
- Encrypted persistence and wrong-key rejection.

### Presentation contracts
- No internal accounting jargon or multiple cost fields in representative-facing models.
- One reconciliation workflow remains sufficient.
- Typed blocked reasons are actionable and safe to display in natural Arabic later.

---

## 7. Skills and engineering rules

Load and follow all applicable Tagerly skills, including:

- `tagerly-engineering`
- `tagerly-database`
- `tagerly-business-engine`
- `tagerly-performance`
- `tagerly-data-safety`
- `tagerly-testing`
- `tagerly-delivery`

Also follow existing Flutter/UI and mobile UX skills when reviewing presentation-facing contracts, without modifying UI.

Mandatory project rules:

- Reusable domain logic; no duplicated accounting engines.
- Clear file/class/function names consistent with existing conventions.
- Small, focused services and repositories with explicit responsibilities.
- Typed domain errors; no swallowed exceptions.
- Comments explain non-obvious business rules and invariants, not obvious code.
- No hand-editing generated Drift files.
- No unrelated refactors.
- No dependency changes unless strictly necessary and approved by project policy.
- No UI, routes, screens, widgets, Stitch files, or design-system changes.
- No pushing without separate authorization.

---

## 8. Acceptance gates

Do not mark Phase 3.6.1 complete unless:

1. Approved stock-shortage, stock-surplus, cash-shortage, and cash-surplus postings work correctly.
2. All postings are atomic, idempotent, auditable, and stale-safe.
3. No adjustment is silently assigned to a person.
4. No cash variance is classified as a sale or customer collection.
5. No surplus receives an invented or zero cost.
6. The representative-facing flow remains one screen with no duplicate data entry.
7. Full test suite passes.
8. Focused Dart analysis passes.
9. Code generation and formatting pass where applicable.
10. Encrypted database tests and benchmarks pass on the available host.
11. Query plans and index evidence are documented.
12. `git diff --check` passes.
13. No UI files or Phase 3.7 workflows were changed.

Run `flutter analyze` and report its exact result. Do not suppress or downgrade existing findings merely to obtain a zero exit code.

Android integration, Android ABI/native encryption, release APK, and on-device performance must remain explicitly marked blocked/untested if no supported device/emulator and verified build environment are available. Do not claim Android validation from Windows tests.

---

## 9. Delivery

Update existing documentation, especially:

- `docs/PHASE_3_6_RECONCILIATION_REPORT.md` or the existing Phase 3.6 report location;
- `docs/ACCOUNTING_ENGINE.md`;
- `docs/DATABASE_DESIGN.md`;
- `docs/DATABASE_PERFORMANCE.md`;
- `docs/IMPLEMENTATION_ROADMAP.md`;
- relevant existing skills/references if the durable engineering rule needs to be recorded.

Avoid creating unnecessary documentation files.

After all acceptance gates pass:

- Review the full diff.
- Confirm no UI or Phase 3.7 files changed.
- Preserve pre-existing untracked files untouched.
- Create one focused local commit with a clear message.
- Do not push.
- Report commit hash, changed files, tests, benchmarks, query plans, migration evidence, unresolved blockers, and any policy gaps.

**Stop after Phase 3.6.1. Do not start Phase 3.7.**
