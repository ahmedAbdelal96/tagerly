# Phase 3.10 Backend Final Audit Report

Date: 2026-12-07 (Africa/Cairo)
Baseline: `63f0d04`
Scope: backend, database, accounting/costing, security/backup and UI handoff
contracts only. No UI screen or navigation code was changed.

## Executive summary

The host-side backend is internally consistent for the implemented approved
slice. A new encrypted end-to-end test covers openings, multi-line purchase
with bonus/discount, supplier payment, cash/credit/partial sales, customer
collection, multi-line returns, expense, withdrawal, correction, both
reconciliations, reports and encrypted backup/restore. It checks independent
quantity/cash/revenue facts, journal existence, foreign keys and restored
balances.

The presentation purchase-price contract was simplified during this audit:
`ProductPriceSnapshot` now exposes one practical `purchasePriceMinor` and its
unit instead of exposing internal latest-price source facts. Historical price
facts remain immutable and are still tested through the database contract.

Host acceptance passes. Android runtime and commercial release acceptance do
not pass because the existing Gradle TLS certificate-chain failure prevents an
APK build, and no Android device/emulator evidence is available. The licensed
session is an explicit composition boundary, but repository constructors still
accept `AppDatabase` directly; production feature composition must never expose
that path.

## Audited scope and implementation result

| Area | Result | Evidence |
|---|---|---|
| Exact money/quantity and MWA | PASS | `test/business/*`, purchase/sale/return tests |
| Openings, purchases, sales, payments, collections | PASS | phase regression tests and E2E |
| Original-price multi-line returns | PASS | return tests and E2E |
| Expenses, withdrawal, reports/projection rebuild | PASS | Phase 3.7 tests and E2E |
| Reconciliation review/confirm/stale/idempotency | PASS | reconciliation tests and E2E |
| Corrections | PASS for supported safe replacements | Phase 3.8 tests and E2E |
| Schema/migrations | PASS for implemented historical fixtures | Phase 3.2 migration tests and full suite |
| Encrypted relational database | PASS on Windows host | sqlite3mc/chacha20 tests, FK/WAL/FULL checks |
| Automatic/manual backup and restore | PASS on Windows host | Phase 3.9 tests, benchmark and E2E |
| UI-facing contracts | PASS for documented APIs; READY with composition condition | `BACKEND_UI_HANDOFF.md` |
| Android runtime/Keystore/WorkManager/share sheet | BLOCKED | build cannot reach compilation |

## Defects and fixes

### Fixed

1. The presentation-facing `ProductPriceSnapshot` exposed
   `LatestActualPurchasePrice`, including source line, allocation, conversion,
   posting sequence and historical cost-adjacent facts. This conflicted with
   the Product Simplicity Principle. It now exposes only the practical price
   and entered unit; source facts remain internal.
2. There was no single production-service end-to-end scenario covering the
   complete Phase 3 backend. Added
   `test/database/phase_3_10_backend_e2e_test.dart` on an encrypted relational
   database, including reopening after restore.
3. Added the required source-accurate integration reference
   `docs/BACKEND_UI_HANDOFF.md` and this audit report.

### No confirmed financial defect found

The audit found no evidence of partial posting, duplicate collection revenue,
owner withdrawal reducing profit, historical COGS mutation, latest-price
rollback failure, blank-count-as-zero behavior, or projection divergence in
the executed tests. No business policy was changed.

## Financial and costing verification

The E2E expected facts were calculated from the commands and immutable source
facts, not from the report under test:

- Opening cash was 10,000 minor units; final cash was independently expected
  and verified as 9,940 after purchases, correction replacement, sale,
  collection, supplier payment, expense, withdrawal and a 50-unit cash
  shortage.
- Product A final stock was independently expected as 28 base units after
  opening 10 + purchased 25 − corrected sale 2 − sale 5 + sale return 1 −
  count shortage 1. Product B final stock was 8 base units after opening 5 +
  purchase 2 − sale 1 + sale return 1 + count surplus 1.
- The purchase with bonus and discount updated stock/carrying cost and the
  one practical latest purchase price without changing earlier source facts.
- Returns used source line prices automatically. The report net-sales value was
  checked from replacement sale total + sale total − source-resolved return
  settlement; collection was not included as sales revenue.
- Journals were present and balanced in the existing financial tests. Opening
  entries produced no trading profit. Reconciliation shortage/surplus values
  remained separately reportable.

Unsupported valuation and unsafe correction cases continue to fail closed with
typed policy errors. No person-liability, tax, consignment or rebate policy was
invented.

## Database integrity and architecture

Schema version is 9. Drift schema declarations remain authoritative and the
generated file was regenerated by build_runner. Foreign keys are enabled on
open; production encrypted files use WAL and `synchronous=FULL`. Operation
receipts, unique source IDs, document links, immutable line snapshots,
projection writes and posting sequence constraints were reviewed.

Transactions are owned by the posting repository. Retry with the same payload
is idempotent; a conflicting payload fails. Reconciliation confirmation checks
expected quantity, carrying value and source sequence before writing.

Architecture review found no new circular import, UI-to-DAO path or generated
file edit. Production composition currently provides
`licensedDatabaseSessionProvider`, but no feature repository providers exist
yet. This is intentionally recorded as an integration condition: all future
controllers must construct/use repositories inside `LicensedDatabaseSession`
callbacks. The raw constructors are retained for tests and repository
composition; this is not a claim of language-level enforcement.

## Query-plan evidence

The relational benchmark and focused tests reported these plans:

- Product prefix search: `SEARCH catalog_products USING INDEX
  idx_catalog_products_search`.
- Deep document history: `SEARCH document_summaries USING INDEX
  idx_document_history_order` with the effective-time/posting-sequence keyset
  predicate.
- Party history: `SEARCH document_summaries USING INDEX
  idx_document_party_history`.
- Product movement history: `SEARCH purchase_price_events USING INDEX
  idx_purchase_price_product_order`.
- Current stock and party balances: primary/composite-key searches.
- Reconciliation positive-stock read: `idx_stock_balances_location_quantity`;
  return aggregation: `idx_purchase_return_lines_source`.
- Corrections: covering `idx_inventory_movements_product_location`.
- Daily reports: integer primary-key range on
  `financial_daily_summaries`.

The first page may legitimately scan the ordering index; deep pages use a
bounded keyset search. No new index was added during this audit.

## Performance measurements

Host: Windows, encrypted relational benchmark configuration where the
repository benchmark was used, WAL, `synchronous=FULL`, foreign keys enabled.
The standalone relational tool reports raw `PRAGMA cipher` as unavailable, so
its query timings are not presented as encryption proof; the separate encrypted
repository tests report `chacha20`.

| Fixture | Measures | P50 / P95 / max |
|---|---|---|
| 10,000 documents, 50,000 lines/events | product/history/balance reads | deep history 0.027 / 0.067 / 0.145 ms; product search 0.019 / 0.114 / 0.134 ms |
| 100,000 documents, 500,000 lines/events | same bounded reads | deep history 0.029 / 0.092 / 0.125 ms; product search 0.017 / 0.036 / 0.060 ms |
| Phase 3 encrypted regression fixtures | posting and reads | sale commit P95 18.958 ms; purchase-return P95 16.259 ms; stock confirmation P95 11.574 ms; report P95 0.216 ms |

The 10k benchmark database was 11,382,784 bytes after checkpoint and the
100k database was 123,711,488 bytes. Peak host RSS was approximately
255–256 MB for those CLI runs. A 1,000,000-document fixture was not rerun in
this phase; no 1m acceptance claim is made. Android P95, frame time, startup,
low-end memory and 15-year release-device behavior remain NOT TESTED.

## Backup performance and recovery

The existing encrypted backup benchmark measured schema v9, 5,000 relational
category rows, source 1,183,744 bytes, authenticated backup 1,184,080 bytes,
and creation 7,756 ms on Windows. The latest full suite measured 8,075 ms for
the same bounded fixture. The current benchmark does not instrument
snapshot, KDF, encryption, write and validation sub-stages separately, so the
cause is NOT TESTED at stage granularity. No cryptographic weakening was made.

Validated behavior includes encrypted streaming container creation, wrong
secret, tampering, automatic retention/duplicate-day suppression, restore to a
different database key, schema/FK validation, WAL/SHM handling and database
reopen. Low-storage, process-kill during each stage and Android share/import
are NOT TESTED on this host.

## Security, migration and secret review

Offline Ed25519 activation, installation binding, malformed/tampered token
rejection, missing existing-key failure and no plaintext fallback passed the
host tests. No private signing key or real customer data is tracked. Test
credentials are confined to tests/benchmarks; the developer issuer requires
an externally supplied private seed. Error contracts avoid exposing raw SQL or
secret material.

Migration fixtures from the implemented historical versions passed without
losing price facts or references. Projection rebuild and correction projection
tests passed. Android Keystore persistence, update-over-install, device
reboot/background worker and real encrypted APK packaging are NOT TESTED.

## Quality gates

| Gate | Result |
|---|---|
| `dart format` | PASS |
| `dart run build_runner build` | PASS; generated Drift output remained consistent |
| Focused backend analysis | PASS; no backend errors |
| `flutter analyze` | NOT CLEAN: exit 1 with 20 existing Flutter/Material deprecation infos; no new backend finding; not suppressed |
| Focused regression tests after contract change | PASS, 22 tests |
| Full `flutter test` | PASS, 78 tests |
| Encrypted backup benchmark | PASS, 7,756 ms bounded fixture |
| Relational benchmark 10k / 100k | PASS |
| Query-plan tests | PASS; indexed plans listed above |
| Migration/encryption/licensing tests | PASS on Windows host |
| `git diff --check` | PASS |
| Architecture/import review | PASS for changed scope; raw-repository composition condition documented |
| Secret/sensitive-file review | PASS; no real secret or backup artifact added |
| Android debug APK build | BLOCKED by existing Gradle TLS PKIX/certificate_unknown failure |

The 20 analyzer infos are in existing Flutter/Material/UI/localization files.
They were not modified because this was backend-only and replacing them would
be a UI/framework migration outside scope.

## Acceptance matrix

| Criterion | Status |
|---|---|
| Financial postings atomic and idempotent | PASS |
| Historical prices, costs and COGS preserved | PASS |
| MWA exact arithmetic and unit conversion | PASS |
| All approved Phase 3 workflows in one encrypted E2E scenario | PASS |
| Query bounds/keyset/index use | PASS |
| 15-year / 1m production fixture | NOT TESTED |
| Encrypted database on available host | PASS |
| Android encryption and Keystore runtime | BLOCKED |
| Backup validation/recovery guarantees on host | PASS |
| Low-storage/process-kill recovery | NOT TESTED |
| Licensed session used by future composition | BLOCKED until composition wiring |
| Simple presentation-facing contracts | PASS |
| Android APK/device/runtime acceptance | BLOCKED |

## Final verdicts

- **Backend Host Acceptance: PASS** — implemented host backend, encrypted
  relational regression, migration, query-plan, report, correction and
  backup tests pass. The 1m/15-year and failure-injection limits are reported,
  not hidden.
- **UI Handoff Readiness: READY** — the actual repositories, commands, errors,
  cursors, refresh rules, lifecycle, screen map and unsupported actions are in
  `docs/BACKEND_UI_HANDOFF.md`. Production composition must honor the licensed
  session condition before screens are connected.
- **Android Runtime Acceptance: BLOCKED** — Windows cannot build the APK due to
  the existing TLS trust-chain error, and no device/emulator evidence exists.
- **Commercial Release Readiness: NOT READY** — Android build/device/Keystore,
  release signing/public-key provisioning, update-over-install and profile
  performance remain open.

## Delivery state

This phase adds only the audit report, handoff document, the practical-price
contract correction, and the encrypted end-to-end test plus its focused test
updates. Existing untracked phase notes and skill-installation files were
preserved. No UI files, generated files by hand, secrets, database artifacts or
remote branches were changed. A focused local commit is appropriate after the
final full-suite rerun and diff review; nothing will be pushed.
