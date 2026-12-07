# Phase 3.7 expenses, reports and profit report

**Status:** Backend implementation complete locally; focused commit pending final quality gates.
**Role:** Backend only. No UI files or screens changed.
**Base commit:** `2f44ba1`.

## Implemented

- Schema v8 forward migration with seeded practical expense categories, immutable
  expense category snapshots, owner-withdrawal facts and a rebuildable
  `financial_daily_summaries` projection.
- Atomic, idempotent expense posting with active-category validation, exact
  minor-unit amounts, cash-balance guard, balanced internal journal and
  historical category/name preservation.
- Atomic, idempotent owner withdrawals with the same cash guard, separate
  owner-equity journal role and no profit contribution.
- Existing purchase, sale, collection, return and reconciliation writers now
  update the daily report projection before committing their operation receipt.
- Profit, dashboard, operational totals, product profit, expense totals,
  bounded expense history, cash flow and reconciliation read contracts.
- Half-open business-date ranges, exact historical sale-line COGS, return COGS
  reversal, stable product keyset pagination and set-based projection rebuild.
- v7 migration backfill preserves existing sales, purchases, returns, cash and
  reconciliation variance facts.

The contracts expose practical amounts, dates, names, balances and bounded rows.
Journal roles, MWA details, valuation sources and accounting terminology remain
internal to the backend.

## Verification evidence

- `flutter test test/database`: **45 passed**.
- Focused Phase 3.7 integration tests: **3 passed** across expense posting,
  idempotency, category history snapshots, cash guards, historical profit and
  projection rebuild.
- Encrypted Phase 3.7 benchmark: **passed** on Windows sqlite3mc/chacha20,
  schema v8, 20 products, 20 purchases, 35 sales and 20 expenses, 30 samples
  after five warmups:

  | Read | P95 |
  |---|---:|
  | Profit report | 0.421 ms |
  | Product profit page | 1.244 ms |
  | Expense history page | 0.415 ms |

- The report query plan used the `financial_daily_summaries` integer primary-key
  range. Encrypted DB size after checkpoint was 475,136 bytes; WAL was 0 bytes.
- Existing encrypted purchase, sales, returns and reconciliation benchmarks
  also passed in the database suite. Their emitted measurements remain recorded
  in the test output and prior phase reports.

## Remaining blockers and decisions

- Android sqlite3mc packaging/key provisioning, release-device performance,
  Android integration tests and the existing Gradle TLS trust-chain issue remain
  release blockers. No plaintext or TLS bypass was added.
- Later supplier rebates, tax, reimbursement, damaged-goods handling,
  exceptional shortage/person liability, party opening-balance offsets,
  corrections/backdating and multi-location UX remain gated as recorded in the
  decision register.
- The benchmark is encrypted Windows host evidence, not an Android performance
  claim. The 1/5/10/15-year representative relational fixtures remain a later
  release-performance gate.
