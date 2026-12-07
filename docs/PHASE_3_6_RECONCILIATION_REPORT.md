# Phase 3.6 stock and cash reconciliation report

**Status:** Completed locally on 7 December 2026 from commit `8311ac0`.
**Role:** Backend Engineering only. No UI screens or presentation files were
modified.

## Implemented

- Added schema v6 reconciliation document types and immutable
  `stock_reconciliation_lines` and `cash_reconciliations` tables with foreign
  keys, checks, unique document identity and indexes.
- Added bounded read contracts: positive on-hand stock pages only, normalized
  prefix search for active zero-stock products, and O(1) current cash-balance
  lookup. The contracts expose expected/actual/variance task values and keep
  carrying cost and source sequence internal.
- Added atomic, operation-idempotent save and confirmation repositories.
  Saving stores the multi-line stock/cash snapshot only. Blank stock quantity
  remains null; explicit zero remains zero. Confirmation re-reads projection
  quantity, carrying value and source sequence and rejects stale snapshots.
- Zero-variance stock and cash snapshots can be confirmed without changing
  projections. Shortages use the existing exact MWA pool for internal cost
  validation, but posting is gated. Surplus valuation without a reliable cost
  basis, nonzero shortage adjustment and nonzero cash adjustment fail closed.
- Added schema migration coverage from the existing version chain, exact
  snapshot/idempotency/rollback/stale/blank-vs-zero tests, query-plan checks
  and an encrypted relational benchmark.

## Verification evidence

- `dart run build_runner build`: passed; only existing Drift reference-name
  warnings were emitted.
- Focused `dart analyze` for reconciliation/database/error code and tests:
  passed with no issues.
- `flutter test`: passed, **58 tests**.
- Targeted Phase 3.2 migration, prior Phase 3.4/3.5 benchmark, reconciliation
  regression and Phase 3.6 encrypted benchmark suites: passed.
- `flutter analyze`: no new findings; exit code remains nonzero because the
  repository has 20 existing Flutter/material deprecation infos. No finding
  was suppressed.
- `flutter test integration_test`: unavailable because no supported Android
  device/emulator is connected. Windows, Chrome and Edge are not supported by
  this project for that suite.

### Encrypted benchmark

Fixture: 40 products, 20 positive stock projections, 20 zero-stock catalog
products, 30 snapshots and 30 zero-variance confirmations, encrypted with
chacha20 on Windows, WAL/FULL enabled.

| Operation | P50 ms | P95 ms | Max ms |
|---|---:|---:|---:|
| Positive stock page | 0.338 | 0.629 | 0.762 |
| Inline zero-stock search | 0.429 | 0.652 | 0.737 |
| Stock snapshot save | 2.463 | 4.455 | 12.855 |
| Zero-variance confirmation | 1.971 | 3.741 | 5.480 |

The stock page used `idx_stock_balances_location_quantity`; reconciliation
review used `idx_stock_reconciliation_lines_document`. Database/WAL size was
376,832 / 4,239,512 bytes before checkpoint and 397,312 / 0 bytes after.
Host RSS was 149,639,168 bytes. These are Windows host measurements, not
Android release claims.

## Remaining gates and decisions

- Q-06 shortage liability/value is still open. No employee or other party is
  assigned automatically, and no shortage adjustment account is invented.
- Surplus inventory with no reliable cost basis remains unsupported and gated.
- Nonzero cash reconciliation adjustment policy remains gated under the
  existing cash-count decision boundary.
- Android encrypted database/device performance, TLS and release acceptance
  remain blockers. No bypass or plaintext fallback was added.
- Phase 3.7 was not started.
