# Technical foundation gates

**Status:** Phase 1.1 validation update: desktop foundation/runtime gates were exercised; Android build, device and release gates remain blocked or untested. Business implementation gates remain closed.

See `docs/FOUNDATION_VALIDATION_REPORT.md` for the evidence matrix. The checks below remain the authoritative gate definitions; this update does not approve any open business policy.

## Priority order

### P0 — required before financial implementation

1. **Owner decision pack:** resolve the affected BR Q items below, starting with Q-01–Q-08. Record policy, examples, rounding, historical correction behavior and acceptance cases.
2. **Accounting/schema specification:** define money/quantity precision, document IDs, operation IDs, immutable documents, movement and ledger model, costing, count lifecycle, projection rebuild and period-opening-balance rules. Review against BR AT-01–AT-18.
3. **Native database proof:** install the approved Flutter SDK, build a tiny Drift/SQLite executable, and prove foreign keys, atomic rollback, idempotent retry, WAL/durability settings, background access shape and encrypted `NativeDatabase` packaging together. **Desktop proof passed in Phase 1.1; Android native-asset and ABI proof remains open.**
4. **Backup/migration/security proof:** choose an authenticated encrypted backup format and key lifecycle independent of device signing keys; test restore to a new device, corrupted/password-wrong input, pre-migration snapshot, skipped migrations, failed migration and update-over-existing-APK.
5. **Target/toolchain proof:** record Flutter/Dart/Java/Gradle/Android versions, minimum Android and ABIs, Cairo license/weights and at least one low-end plus one mid-range physical device. No 2GB-RAM support claim until tested.

### P1 — required before live data

- Implement the executable foundation milestone below with generated localization/theme, route shell, dependency composition, database readiness and dev showcase.
- Establish exact format/analyze/test commands, CI or a repeatable local check, migration fixtures, fake repositories, real SQLite integration tests and release/profile performance harness.
- Validate the shared money/quantity parser, formatting, input, paging and feedback components at 320/360/412dp, RTL, keyboard, TalkBack and 200% text scale.
- Build representative 1/5/10/15-year fixtures; measure DB size, P95 saves/search/balance/dashboard/report, memory, frames, startup, scrolling, backup/restore and low-storage behavior. Do not change durability to hit a target.

### P2 — vertical slices after affected policies are approved

Implement one or two real operations at a time through the shared command/transaction path, starting with the smallest representative slice selected by the owner. Each slice must add its invariants, projection checks, correction behavior, UI states and acceptance tests. This is intentionally not a full screen-by-screen roadmap.

## Open business decisions and affected slices

| BR Q ID | Decision still open | Affected slices |
|---|---|---|
| Q-01 | purchase ownership versus consignment/amanah | purchase, supplier account, returns, costing, ledger |
| Q-02 | supplier payment versus delivery of collected proceeds | supplier payment, cash, supplier ledger, profit |
| Q-03 | supplier-return valuation across cost batches | supplier return, stock, supplier account, COGS |
| Q-04 | later supplier discount timing and allocation | discounts, inventory cost, COGS, reports |
| Q-05 | FIFO versus moving-average costing | purchase, sale, returns, corrections, reports |
| Q-06 | shortage liability and valuation | count review, reconciliation, cash/stock, profit |
| Q-07 | expense responsibility and categories | expense, cash, profit, reports |
| Q-08 | anonymous cash sales, advances and negative cash | sale, collection, supplier payment, balances |
| Q-09 | taxes/formal invoice requirements | schema, totals, reports, exports |
| Q-10 | mandatory phone/address fields | onboarding, party master data, quick-add |
| Q-11 | customer/supplier opening balance directions | setup, statements, ledger, projections |
| Q-12 | license duration, transfer, support and recovery | activation, backup/restore, updates |
| Q-13 | minimum Android, CPU ABIs and encryption library | Android build, database, backup, release |
| Q-14 | supplier and warehouse multiplicity | schema, defaults, pickers, stock queries |

The Stitch coverage file has a different Q numbering scheme. It is not an additional decision register; trace it back to the BR IDs above.

## Engineering investigations

| ID | Investigation | Exit evidence |
|---|---|---|
| E-01 | stable Flutter/Dart baseline and generated Android build | recorded tool versions, clean debug/release/profile build, selected min SDK/ABIs |
| E-02 | Drift native/background access and transaction behavior | rollback/idempotency/invalidation tests, measured isolate tradeoff; desktop proof passed, Android remains open |
| E-03 | encrypted SQLite and backup-compatible key design | desktop open/write/migrate/wrong-key/plain-fallback rejection passed; Android open/restart/restore on target devices remains open |
| E-04 | schema migration and repair strategy | fixtures for every supported schema, failed migration leaves original usable |
| E-05 | Arabic search normalization, keyset paging and projections | indexed query plans and no duplicate/missing rows under overlapping edits |
| E-06 | low-end performance and resource competition | release/profile P95 report with 1/5/10/15-year data and low-storage cases |
| E-07 | Cairo redistribution and numeric glyph readability | license recorded, bundled font renders Arabic/Western digits at target sizes |
| E-08 | signed APK/license/update boundary | install over prior APK, license remains independent, recovery path works |
| E-09 | accessibility and input behavior | RTL, TalkBack, IME, 320dp, 200% scale and status semantics checks |

## Criteria to start code

Code may start after owner approval of the foundation and these conditions: the SDK/toolchain is available; the architecture and component boundaries are accepted; affected financial Q policies are written for the first slice; money/quantity precision and operation-id rules are specified; the database encryption/backup direction has a viable proof plan; and the first executable milestone has explicit checks. Unresolved policies may not block unrelated theme, routing, localization or dev-showcase work.

## Criteria to store live data

Do not store customer financial data until encrypted DB behavior, secure key lifecycle, atomic writes/idempotency, foreign keys, migrations, verified encrypted backup/restore, low-storage/failure handling, correction audit trail and actual-device tests are complete. A green-looking screen or an in-memory mock is not evidence.

## Criteria to release an APK

Require: approved Q policies and accounting acceptance cases; reproducible locked dependencies; signed APK identity and key custody; supported Android/ABI matrix; successful migration from every supported prior schema and update-over-install; encrypted backup/restore on a new device; no known data-integrity defect; unit/widget/integration/acceptance tests; release/profile performance report with actual versus target values; Arabic RTL/accessibility checks; and documented recovery/support instructions. The release must work offline and must never create a fresh database after a recoverable failure.

## Minimal first executable foundation milestone

After approval, create only the project shell needed to demonstrate: Arabic RTL and generated ARB localization; the centralized Material 3 theme/tokens; the four-tab GoRouter shell plus activation/readiness and focused-editor route shapes; Riverpod composition with one managed database readiness provider; a Drift in-memory/native test connection and schema/version health check; the planned component showcase; and deterministic unit/widget/integration tests. Include no posted-money workflow, fabricated production data or full application screens.

Validate it with `dart format`, `flutter analyze`, `flutter test`, a release/profile smoke run on the agreed emulator/device, 320/360/412dp and 200% text-scale checks, keyboard/back behavior, and a basic database open/close/migration/rollback test. The exact next business slice remains an owner decision after this milestone; do not begin it under this documentation gate.
