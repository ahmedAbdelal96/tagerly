# Phase 3.1 database and cost foundation report

**Date:** 7 December 2026
**Scope:** backend/data/business foundation only
**Status:** completed for the approved foundation boundary; live financial posting and UI remain out of scope.

## Outcome

The Phase 3.1 foundation now has a real relational Drift schema, backend read
contracts/repository, immutable posted purchase-price facts, and a rebuildable
latest actual purchase-price projection. Every active product can expose its
latest valid posted purchase price without changing old purchase facts or
historical costs. The costing experiment is isolated because Q-05 remains
owner-open.

No Flutter screen, route, theme, localization file, Stitch reference or
production UI component was modified.

## Implemented backend foundation

- `lib/data/database/app_database.dart` and generated Drift code define product,
  unit, party, location, balance, document-summary, purchase-price-event and
  latest-price tables.
- Foreign keys are enabled on open. Unique source operation/line IDs, stable
  local integer keys, composite balance keys, ordering indexes and relevant
  `CHECK` constraints are present.
- `lib/data/repositories/backend_read_contracts.dart` exposes UI-independent
  read models and a stable keyset cursor.
- `lib/data/repositories/backend_read_repository.dart` implements product
  creation/search, current price snapshots, balance reads, document history and
  the narrow price-event/projection adapter. It is not a purchase-posting API.
  A future approved command must write document, stock, supplier balance, cash,
  ledger and price facts in one transaction.
- `lib/business/pricing/experimental_mwa_costing.dart` proves exact MWA
  arithmetic with `BigInt`, but is not connected to application composition or
  live posting.
- `tool/relational_database_benchmark.dart` measures the relational shape
  outside the production app.

### Latest actual purchase price contract

`latest_product_purchase_prices` selects the newest non-reversed
`purchase_price_events` row by:

1. effective business timestamp descending;
2. posting sequence descending;
3. immutable event ID descending.

`actual_unit_price_minor` is the agreed unit price of that posted purchase
line. `line_net_amount_minor` and `received_quantity_milli` remain separate for
future exact net/landed-cost reporting. A backdated insert does not supersede a
newer effective event; reversing the current event recomputes the projection
from remaining source facts. Existing source rows remain unchanged.

## Costing and decision gates

The required fixture passed:

| Operation | Result |
|---|---:|
| Receive 100 × 400 EGP and 100 × 500 EGP | 200 units; 9,000,000 minor cost |
| Issue 80 units under experimental MWA | 3,600,000 minor COGS |
| Remaining stock | 120 units; 5,400,000 minor inventory value |
| Gross profit at 80 × 600 EGP | 1,200,000 minor |
| Latest actual purchase price | 500 EGP |
| Remaining MWA average | 450 EGP |

This confirms why latest actual purchase price, effective landed cost, carrying
value and historical COGS must remain distinct. Q-05 (FIFO vs moving weighted
average) is still open; no sale workflow or production costing policy was
implemented.

## Query/index evidence

The relational benchmark was run on Windows with WAL, `synchronous=FULL` and
foreign keys. It used 5 lines and 5 purchase-price events per document and 30
warm samples after five warmups.

| Dataset | Exact rows | Insert + projection | Product picker P95 | Search P95 | History first/deep P95 | Party history P95 | Movement P95 | DB/WAL before checkpoint |
|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 10k documents | 10,000 docs; 50,000 lines/events; 1,000 products; 100 parties | 895.112 ms | 0.062 ms | 0.045 ms | 0.051 / 0.259 ms | 0.091 ms | 0.088 ms | 11,124,736 / 11,354,752 bytes |
| 100k documents | 100,000 docs; 500,000 lines/events; 10,000 products; 1,000 parties | 12,657.720 ms | 0.024 ms | 0.045 ms | 0.209 / 6.027 ms | 0.034 ms | 0.116 ms | 120,717,312 / 121,589,472 bytes |

Plans confirmed the intended search, history, party-history, movement,
summary and projection primary-key indexes. The raw relational run reported
`cipher_version` unavailable, so these numbers are not encryption evidence.
The earlier encrypted proof benchmark remains separate. The 1m relational
fixture was not run; the tool accepts `--rows=1000000` for a later controlled
run.

## Verification performed

| Command | Result |
|---|---|
| `dart format` on Phase 3.1 Dart/test/tool files | Passed |
| `dart analyze` on new backend, costing, tests and benchmark files | Passed; exit 0 |
| `dart run build_runner build` | Passed; generated updated Drift outputs |
| `flutter test test/business/experimental_mwa_costing_test.dart test/database/backend_read_repository_test.dart` | Passed; 8 tests |
| `flutter analyze` | Exit 1 because the existing project reports 20 deprecation infos for Flutter Material APIs; no errors were reported |
| `flutter test` | Passed; 26 tests, exit 0 |
| `git diff --check` | Passed; exit 0 |
| `dart run tool/relational_database_benchmark.dart --rows=10000` | Passed |
| `dart run tool/relational_database_benchmark.dart --rows=100000` | Passed |
| Android APK/device/integration verification | Not run; existing TLS/device blocker remains |

The full `flutter test` and `flutter analyze` suite should be run as the final
repository gate after this documentation pass. No Android performance claim is
made from Windows results.

## Git delivery

- Local commit: `4de5dff` (`Implement Phase 3.1 database and cost foundation`).
- A normal local `git push` was attempted and failed before any remote change
  with `SSL certificate problem: unable to get local issuer certificate`.
- The authorized GitHub connector uploaded the complete current project to
  `codex/phase3-1-database-foundation-20261207` and verified the generated
  Drift file and Phase 3.1 report on that branch.
- Draft PR: [Phase 3.1 database and cost foundation](https://github.com/ahmedAbdelal96/tagerly/pull/2).
  `main` was not changed; no force-push, reset or history rewrite was used.

## Remaining blockers and owner actions

- **Q-05:** owner must select FIFO or perpetual moving weighted average before
  posted sales/COGS are implemented.
- **Q-02/Q-03/Q-04/Q-06/Q-07/Q-08/Q-09/Q-11/Q-14:** remain open in
  `docs/BUSINESS_DECISIONS.md`; only their affected slices are blocked.
- **TLS:** the Fortinet-intercepted Java/Git certificate chain still requires
  the authorized CA/trust-store action from IT or the repository/network owner.
  TLS verification must remain enabled; no bypass was made.
- **Android:** APK packaging, native encrypted SQLite runtime, migration/key
  behavior, device integration tests, startup, memory, frames and actual
  low-end-device performance remain unverified.
- **Production posting:** this phase intentionally stops before financial
  purchase/sale commands, projections for posted money, migration history and
  UI integration.

## Recommended next sequence

1. Owner reviews the latest-price semantic and approves Q-05 plus the affected
   payment/return/cash decisions.
2. Add the approved production transaction command and canonical document/line,
   inventory, party, cash and ledger facts behind one durable operation ID.
3. Add rebuild/repair and migration fixtures before exposing live financial
   data.
4. Resolve TLS and Android gates separately, then repeat encrypted relational
   benchmarks on agreed release/profile devices.

