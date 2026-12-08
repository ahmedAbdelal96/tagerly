# Phase 6 — Integration and Business Acceptance Report

**Repository:** `G:\projects\tagerly`  
**Branch:** `feat/ui-fidelity`  
**Baseline:** `2fb5449`  
**Evidence timestamp:** `2026-12-08T18:55:46+02:00`  
**Role:** Integration + QA

## Delivered in this slice

- Added `test/database/phase_6_business_acceptance_test.dart`, an isolated
  encrypted-SQLite acceptance scenario using the production posting and read
  repositories.
- Verified the required purchase, cash sale, credit sale, partial payment,
  collection, supplier payment, expense, supplier return and customer return
  sequence with independent expected values.
- Verified persistence after closing and reopening the encrypted database,
  stock and cash reconciliation adjustments, foreign-key integrity, backup
  restore under a different database key, and sale retry idempotency.
- Made the product-profit report rows interactive. Tapping a row now opens the
  bounded read-model detail for sold quantity, net sales, COGS and gross profit.
- Updated `docs/SCREEN_MAPPING.md` to reflect actual implementation status for
  all 23 references. Inventory is the real bounded product-stock view, backup
  is connected to the encrypted workflow, and count history remains explicitly
  a follow-up rather than being claimed from the editor route alone.

## Business scenario results

Before reconciliation, the independent assertions passed:

| Measure | Expected | Observed |
|---|---:|---:|
| Cash | 1,850 | 1,850 |
| Stock | 57 | 57 |
| Inventory value | 570 | 570 |
| Customer receivable | 170 | 170 |
| Supplier payable | 450 | 450 |
| Net sales | 570 | 570 |
| Net COGS | 380 | 380 |
| Gross profit | 190 | 190 |
| Expense | 50 | 50 |

Reconciliation assertions passed:

- Stock 57 → 56: shortage 1 at MWA cost 10; carrying value 570 → 560.
- Cash 1,850 → 1,840: shortage 10; dedicated cash variance posting; party
  balances unchanged.
- Reopened source database retained the same balances and history.
- Duplicate sale retry returned the original document and did not post again.

Existing reconciliation regression coverage also remains in place for matched,
explicit zero, blank/not-counted, surplus, valuation fallback, stale snapshots,
duplicate confirmations and cash cases.

## Screen mapping status

All 23 Stitch references were reviewed in `docs/SCREEN_MAPPING.md`:

- Connected: Home, products/inventory, accounts, statement, sale, purchase,
  collection, supplier payment/expense, return, stock count, cash count,
  reports, settings, backup/restore, operations, document detail, supplier
  account and shared picker/feedback states.
- Connected compact detail: activation and item-profit detail.
- Reference-only: platform splash.
- Partial follow-up: historical count review/list. The live reconciliation
  editor is implemented, but there is no dedicated historical browsing route.

No unapproved accounting or new financial rule was introduced.

## Visual evidence

The inspected full-screen artifacts are committed under
`artifacts/visual_qa/final-corrections/`:

- `home-320x884.png`, `home-360x884.png`, `home-390x884.png`,
  `home-430x884.png`
- `operations-390x884.png`
- `purchase-390x884.png`
- `sale-390x884.png`
- `returns-390x884.png`

Recorded PNG dimensions are the filename dimensions; the purchase and sale
captures visibly contain the financial footer values. The existing visual test
also measured 96dp invoice-line height and 6/10 purchase or 5/10 sale lines
visible at 390×884, exceeding the required four-line target. No Android-device
claim is made.

## Verification

- Targeted Phase 6 test: **passed**.
- Relevant screen/flow tests: **passed**.
- Full sequential `flutter test --reporter expanded`: **97 passed**.
- `git diff --check`: **passed**.
- `flutter analyze`: no errors; exits non-zero for the repository’s existing
  66 informational deprecation notices. One safe, directly relevant Flutter
  deprecation was fixed in the expense category dropdown by replacing the
  deprecated `value` parameter with `initialValue`; the remaining findings are
  the repository-wide Material/Cupertino migration surface and test imports.
- `flutter build apk --debug`: **blocked**. Gradle 9.5.0 attempts
  `https://services.gradle.org/distributions/gradle-9.5.0-all.zip` and Java 17
  reports `SSLHandshakeException: certificate_unknown` / `PKIX path building
  failed`. No TLS bypass, custom truststore, or insecure repository was added.
- Android emulator/device, Keystore, WorkManager/SAF and update-over-existing-APK
  verification: **not performed** in this environment.

## Remaining blockers

1. Provide a trusted CA/truststore or a trusted pre-provisioned Gradle
   distribution so the debug APK can be built without weakening TLS.
2. Add a dedicated historical count-review list when that approved UX slice is
   authorized for implementation; it is intentionally reported as partial.
3. Perform Android-device release checks: encrypted database lifecycle,
   Keystore-backed storage, backup sharing/restore, worker scheduling and
   update-over-existing-APK migration.

## Final release-readiness review

**Review date:** 2026-12-08

**Review baseline:** `e6f5947`

### Functional guards

The existing production guard suite was executed without duplicating backend
validation. It passed coverage for anonymous cash sales, named credit/partial
sales, supplier settlement, supplier-return settlement, duplicate operation
identity, insufficient cash, insufficient stock, refreshable balances/reports,
and return/reconciliation posting. No confirmed accounting defect was found,
so no financial calculation or posting rule was changed.

The monetary privacy control is not a current production feature. The Home
visibility icon is a static visual cue; the approved UX specification marks
masking as optional, and there is no existing persisted privacy contract to
verify. No new setting was invented in this stabilization pass.

Operations history currently receives `partyId` through
`DocumentHistoryEntry`, not a party-name field. The existing read contract does
not provide the name, so no unsafe UI-side lookup or new abstraction was added.

### Mobile readiness

The existing visual acceptance tests passed at 320, 360, 390 and 430 logical
pixels, including 200% text scaling, compact invoice lines, sticky totals/save,
footer value visibility, loading/error/empty states and overflow assertions.
The measured invoice line height remains 96dp; the 390×884 evidence shows 6/10
purchase lines and 5/10 sale lines. Keyboard-safe editor and numeric Arabic
input coverage remains green in the existing widget flow tests. These are host
Flutter tests, not Android runtime evidence.

### Final gates

- Focused backend guards: **25 passed**.
- Focused UI/release-flow tests: **7 passed**.
- Full sequential Flutter suite: **97 passed**.
- Dart format: **passed** for the changed Dart file.
- Full analyzer: **66 infos, no errors or warnings**.
- `git diff --check`: **passed**.
- Android build/device acceptance: **blocked/not run**. The verified TLS
  failure is the Fortinet inspection leaf presented after the Gradle redirect;
  the organization CA is absent from Java/Windows trust stores. Required IT
  action: install the organization-approved Fortinet root/intermediate through
  managed Windows and Java trust stores, verify the certificate fingerprint and
  hostname chain with IT, then retry Gradle. Do not use `-k`, HTTP repositories,
  disabled certificate checks, or a repository-local CA file.

### Commercial readiness

**Not commercially release-ready.** Host functional acceptance is green, but a
trusted Android build plus physical/emulator verification of Keystore,
encrypted DB lifecycle, activation, purchase/sale/returns/reconciliation,
backup scheduling/sharing/restore, update preservation and low-end performance
remain mandatory release blockers. No commercial APK was produced or claimed.

## Database lifecycle and update acceptance

**Review date:** 2026-12-08 (Africa/Cairo)

**Review baseline:** `eebc87b1f0f26134a529d8b00e82ac8a70526c4d`

**Scope:** Backend and release/data-safety only. No UI redesign or financial
rule change was made.

### Verified changes

- `ProductionDatabaseBootstrap` now performs an actual encrypted open and
  health check before returning the database. Failed/corrupt/wrong-key opens
  are closed and fail with `database_open_failed`; no empty replacement or
  plaintext fallback is created. Production readiness requires the expected
  cipher, WAL, `synchronous=FULL` and foreign keys.
- Android secure storage now uses synchronous `SharedPreferences.commit()` for
  installation identity, database key, activation and related protected
  values. A failed durable write/delete returns an error instead of leaving a
  critical value pending asynchronously.
- The implemented v1-to-v9 migration fixture is now encrypted with SQLite3MC
  and is migrated directly to v9, preserving the historical purchase price
  event and latest-price projection.
- Added focused host lifecycle coverage for first open/reopen, committed-data
  preservation, missing key, wrong key, encryption, WAL, FULL sync, FK and
  no-replacement behavior.

### Gate matrix

| Gate | Status | Evidence / limitation |
|---|---|---|
| Host first open and repeated encrypted reopen | **PASS** | New lifecycle test; committed marker and v9 health survive close/reopen. |
| Host missing/wrong key and plaintext rejection | **PASS** | New lifecycle test plus existing encryption regression; file remains encrypted and unchanged. |
| Implemented schema migration, direct skipped v1→v9 | **PASS** | Encrypted populated v1 fixture in `phase_3_2_backend_test.dart`; price history preserved. |
| All historical release fixtures and downgrade/future-schema matrix | **NOT TESTED** | Repository contains only the implemented v1 fixture; no additional release fixtures were invented. |
| Phase 6 financial data preservation and encrypted backup/restore | **PASS on Windows host** | Existing encrypted E2E and backup/restore tests; 100 full-suite tests pass. |
| Independent ordered digest of every canonical table | **NOT TESTED** | Existing E2E verifies independent financial facts and integrity, but does not emit a complete canonical-table digest. |
| Migration interruption, process kill, disk-full and power-loss recovery | **NOT TESTED** | Requires fault injection and/or Android process/device execution; no destructive fallback was added. |
| Concurrent UI/worker/backup/restore across process boundaries | **NOT TESTED** | Existing service lock is in-process; SQLite backup is WAL-aware. Cross-process Android evidence is still required. |
| Android application identity/update-over-install/signature | **BLOCKED** | `com.devspherex.tagerly`, version `0.1.0+1`/versionCode 1 are configured; release Gradle still uses debug signing and no production key is authorized. No APK/apksigner evidence. |
| Android build | **BLOCKED** | Gradle 9.5 download fails with Fortinet inspection certificate `PKIX`/`certificate_unknown`; no TLS bypass was used. |
| Physical Android/Keystore/WorkManager/reboot/update acceptance | **BLOCKED** | `adb devices` returned no Android device; only Windows, Chrome and Edge were available. |
| Host quality gates | **PASS** | `dart format`, `git diff --check`, focused tests and full `flutter test` pass; `flutter analyze` exits 0 with 66 existing infos and no errors/warnings. |

### Host measurements

- Full sequential `flutter test --reporter expanded`: **100 passed**, wall time
  **64 seconds** on the available Windows host.
- The current encrypted backup fixture reported **1,183,744 bytes** source,
  **1,184,080 bytes** authenticated backup and **9,929 ms** creation time;
  the test runner did not expose peak memory for this fixture.
- The existing relational evidence remains host-only: 10k/100k bounded query
  measurements and encrypted Phase 6 posting measurements are recorded in the
  earlier audit section. Android cold/warm startup, migration, RSS, storage
  overhead and low-end 15-year behavior remain unmeasured.

### Required release actions

1. IT must provide the organization-approved Fortinet root/intermediate CA via
   managed Windows and Java trust stores (or a clean trusted build
   environment), verify the certificate fingerprint/hostname chain, and retry
   Gradle normally. Do not use `-k`, HTTP repositories or disabled TLS checks.
2. The owner must authorize and provide the production signing configuration;
   never ship the current debug signing fallback.
3. Run the two-version signed APK update matrix on a physical low-end Android
   device, including Keystore/key/license continuity, migration interruption,
   reboot, worker/backup, restore, new postings and second update.

**Commercial readiness:** **BLOCKED / not ready**. Host acceptance is improved
and no verified data-loss defect remains in the tested paths, but Android build,
signing, device lifecycle and failure-recovery gates are mandatory and remain
open.

## Critical data-safety and update hardening

**Review date:** 2026-12-08 (Africa/Cairo)

**Review baseline:** `485e14bfb36dc829c818bbc60426c8bf0b4a9765`

**Role:** Backend & Release Engineer. UI screens and financial rules were not
changed.

### Implemented host hardening

- Centralized the production schema constant at v9 and added a raw encrypted
  schema read before Drift initialization. Future schemas are rejected without
  replacement; same-schema startup does not create a migration snapshot.
- Added a shared OS file lock beside the database. Migration, backup and
  restore maintenance now wait for the same lock across independent owners;
  Windows lock contention retries for up to 30 seconds. The lock file contains
  no business data.
- Before an existing schema-changing open, the bootstrap creates a temporary
  encrypted SQLite3MC recovery snapshot using the existing backup snapshot
  mechanism. Migration success runs integrity/FK checks and removes the
  temporary snapshot; a migration failure leaves it and the original database
  available for a safe retry. This is not a user-visible backup history.
- Added a deterministic ordered digest over every restored table in the Phase 6
  encrypted backup scenario and compare it before/after restore, in addition to
  independent cash, stock, party and report assertions.
- Release signing now reads ignored external `android/key.properties`, binds
  the release build to that configuration and fails the release tasks when the
  owner-approved keystore and all credentials are unavailable. The application
  ID remains `com.devspherex.tagerly`; no key or password was added.
- Added a permanent rule to `AGENTS.md` and the repository delivery skill:
  commercial release requires data-preservation and migration acceptance for
  every supported upgrade path.

### Migration and preservation evidence

| Gate | Status | Evidence / limitation |
|---|---|---|
| Fresh encrypted v9 initialization and reopen | **PASS on Windows host** | Production bootstrap health gate and lifecycle tests preserve a committed marker. |
| Reconstructed encrypted v1→v9 direct upgrade | **PASS** | Historical v1 fixture is reconstructed from the committed migration contract; it preserves the supported purchase-price facts. It is not an actual previous-release customer database. |
| Complete financial preservation digest through backup/restore | **PASS on Windows host** | Phase 6 digest covers all current tables in the encrypted restore scenario, plus independent financial invariants. |
| Future schema rejection and no replacement | **PASS on Windows host** | v10 marker test leaves the encrypted file unchanged. |
| Failure before/inside migration and retry checkpoint | **PASS simulated host fault** | Version-mismatch fixture forces migration failure; encrypted recovery snapshot remains and the original marker survives repeated retry. This is not a process-kill or power-loss result. |
| Cross-owner maintenance lock | **PASS on Windows host** | Independent lock owners serialize; backup/restore use the same lock. Android cross-process behavior remains unverified. |
| Every historical release fixture / actual APK database | **NOT TESTED** | Git history identifies schema changes through v9, but no actual prior-release APK/database fixtures are present; only reconstructed fixtures are used. |
| Exception injection at every migration statement | **NOT TESTED** | Current migration code has no injection seam; the practical version-mismatch failure path is covered without changing production schema. |
| Disk-full, subprocess kill, power-loss and physical recovery | **NOT TESTED** | Requires controlled OS/device fault injection; no destructive simulation was claimed as device evidence. |

### Signing owner actions

The owner must create the commercial keystore offline, record the public
certificate SHA-256 fingerprint, store encrypted offline recovery copies with
restricted access, and provide the release pipeline only the external
`key.properties` values (`storeFile`, `storePassword`, `keyAlias`,
`keyPassword`). The file and keystore remain ignored and outside Git. The
fingerprint must be checked with `apksigner` for every release; no commercial
key was generated in this task.

### Updated release gate

The host-side hardening and preservation checks are **PASS** where stated above.
Actual signed APK installation/update, Keystore continuity, WorkManager after
reboot, Android migration interruption, low-end performance and TLS remediation
remain **BLOCKED/NOT TESTED** as recorded earlier. Commercial release remains
**BLOCKED**.

### Current hardening run

- `flutter test --reporter expanded`: **PASS — 103 tests** (sequential).
- Focused lifecycle, migration, backup and preservation tests: **PASS**.
- `dart format --set-exit-if-changed`: **PASS**; `git diff --check`: **PASS**.
- `flutter analyze`: **66 existing info-level deprecation findings**, no new
  warning/error findings; the command exits non-zero because the repository
  treats those infos as analyzer findings.
- Current Windows encrypted-backup sample: source **1,183,744 bytes**,
  authenticated backup **1,184,080 bytes**, creation **10,108 ms**. Android
  startup, migration, memory and storage measurements remain **NOT TESTED**.

## Physical Android installation and update acceptance

**Review timestamp:** 2026-12-08 20:01:36 +02:00
**Baseline:** `19e017745e4d3ac9de3c23b224171fe751b73095`
**Environment:** Windows host, Flutter 3.50.2, Android SDK 35.0.0, JDK
17.0.21. No Android device or emulator was connected (`adb devices -l` was
empty).

### Build and signing gates

| Gate | Status | Evidence / limitation |
|---|---|---|
| Application ID continuity | **PASS (static)** | `com.devspherex.tagerly` remains unchanged in `android/app/build.gradle.kts`. |
| Release does not fall back to debug signing | **PASS (static)** | Release uses the external ignored `android/key.properties`; missing credentials fail closed. |
| Credentials external to Git | **PASS (static)** | No `key.properties`, keystore, password or private key is present in the worktree. |
| Current version code | **PASS (baseline only)** | `pubspec.yaml` is `0.1.0+1`; no update sequence was produced. |
| Monotonic version codes and certificate continuity | **NOT TESTED** | Requires controlled signed APKs and an owner-approved isolated test keystore. No production key was generated. |
| Gradle release build | **BLOCKED** | Wrapper download fails before compilation with `SSLHandshakeException (certificate_unknown)` and `PKIX path building failed`; exit code 1. |

### Exact TLS blocker and required IT action

`services.gradle.org` is reachable and returns an HTTPS redirect to
`github.com/gradle/gradle-distributions/releases/download/v9.5.0/gradle-9.5.0-all.zip`.
The redirected connection fails verification with Windows Schannel
`SEC_E_UNTRUSTED_ROOT`; the Java Gradle wrapper reports the matching
`SunCertPathBuilderException`. This is consistent with the managed Fortinet
TLS inspection chain not being trusted by the Windows/JDK trust stores.

IT must either provide verified direct egress for `github.com` and
`services.gradle.org`, or install the organization’s Fortinet inspection root
CA into the machine trust store and the exact JDK trust store used by Gradle,
after comparing its SHA-256 fingerprint through an out-of-band trusted channel.
Then IT must verify the normal, certificate-validating requests with
`curl -I -L` and a Gradle/Flutter build. No `-k`, insecure repository, TLS
verification flag, or unverified certificate import is permitted.

### Physical-device acceptance matrix

| Gate | Status | Evidence / limitation |
|---|---|---|
| Install first signed APK and activate | **NOT TESTED** | No build artifact and no connected Android device. |
| Keystore-backed key storage and encrypted DB creation | **NOT TESTED** | Requires Android runtime. |
| Restart and device reboot data preservation | **NOT TESTED** | Requires Android runtime and populated fixture. |
| Same-schema APK update | **NOT TESTED** | No signed APK sequence. |
| Schema-changing update and skipped intermediate update | **NOT TESTED** | No signed APK sequence or physical device. |
| Data digest, invoices, prices, stock, balances, COGS and projections after update | **NOT TESTED** | Host evidence is recorded above; Android update evidence is absent. |
| Migration interruption, disk pressure and interrupted restore | **NOT TESTED** | Requires disposable populated Android databases and controlled device faults. |
| Backup Worker at 02:00, delayed catch-up and conflict behavior | **NOT TESTED** | Requires Android WorkManager execution while app is closed. |
| Low-end startup, migration, posting, search, dashboard, backup/restore, memory/storage | **NOT TESTED** | No target device or APK. |

### Release disposition

Commercial release is **BLOCKED**. The next authorized run requires IT to
resolve the trusted certificate chain, the owner to authorize/provide an
isolated test signing identity, and a physical Android device (including a
low-end acceptance target). No APK was published, no production credentials
were generated, and no application data was removed or reset.

## Production diagnostic logging system

**Review date:** 2026-12-09 (Africa/Cairo)
**Baseline:** `9393b7a`
**Scope:** Backend & Release implementation with one narrow Settings export
action; no accounting rule or database schema change.

### Architecture and privacy contract

- Added one `DiagnosticLogService` under `lib/services/diagnostics`. It is
  independent of Drift, can be created before database initialization, uses
  asynchronous bounded buffering and treats all filesystem failures as dropped
  diagnostics.
- Events are JSON Lines with local ISO-8601 offset time, UTC time, severity,
  event code, module, opaque correlation/session IDs, app/build/schema metadata,
  safe result/error fields, duration and sanitized exception details.
- Metadata is an explicit allowlist. Customer/party names, phones, addresses,
  invoice/product text, money, balances, keys, credentials, tokens, SQL and
  raw records are not logged. Logs are not the accounting audit trail.
- Logs live under the private application-support `diagnostics` directory,
  separate from the database and backup directories. Segments rotate at
  512 KB, total diagnostic storage is bounded at 10 MB, history is retained up
  to 14 days, events are capped at 8 KB and the in-memory queue at 128 events.
  Partial final lines are ignored during export; export files are separately
  bounded and cleaned.
- A shared OS lock protects append/rotation across independent logger owners.
  No automatic remote transmission is implemented.

### Instrumented boundaries

Startup/lifecycle, global Flutter/Dart errors, database discovery/key/schema/
health/migration/recovery/integrity, activation, licensed reads/writes,
purchase/sale/collection/payment/return/reconciliation/expense/product/party
operation codes, backup worker scheduling/execution, backup snapshot stages,
manual/automatic backup, restore and platform export failures are covered at
their existing boundaries. No widget rebuild, keystroke, scroll or raw SQL
logging was added.

### Support export

Settings now contains the localized action **`مشاركة تقرير الأعطال`** with
supporting text **`إرسال ملف تشخيصي للدعم الفني`**. It flushes the retained
JSONL history, creates one sanitized `.log` file and uses the existing Android
FileProvider/share sheet. The platform path is restricted to
`files/diagnostics/exports`; cancellation and non-Android execution do not
change business state. WhatsApp is handled only through the Android chooser.

### Verification

| Gate | Status | Evidence |
|---|---|---|
| Structured serialization, timestamps, UTC/local time and correlation IDs | **PASS** | Focused diagnostic service tests. |
| Persistence/reopen, incomplete-line handling and sanitized export | **PASS** | Focused diagnostic service tests. |
| Queue/event/segment/age/size bounds | **PASS** | Focused tests cover queue 128-policy behavior, 8 KB event cap, rotation, 14-day age and 10 MB policy. |
| Concurrent logging and storage-write failure isolation | **PASS** | Two independent logger instances serialize; invalid directory does not throw to the caller. |
| Startup/migration failure and backup/restore logging | **PASS on Windows host** | Lifecycle failure logging plus Phase 3.9 manual backup/restore event assertions. |
| Logging latency | **PASS on Windows host** | 100-event boundary measurement: p50 **35 µs**, p95 **105 µs**, max **357 µs**; disabled p50 **0 µs**. This measures enqueue overhead, not Android disk performance. |
| Full sequential Flutter suite | **PASS on Windows host** | `flutter test --reporter expanded`: **114 tests passed**. The run also measured diagnostic enqueue overhead at p50 **53 µs**, p95 **196 µs**, max **328 µs**, disabled p50 **0 µs**. |
| Changed Dart formatting and diff integrity | **PASS** | Changed Dart files were formatted and the targeted no-change format check passed; `git diff --check` passed. |
| Flutter static analysis | **PASS with existing infos** | `flutter analyze --no-pub` reported **66 informational deprecation findings**, no errors or warnings; no new diagnostics-specific analyzer issue was introduced. |
| Full Android share sheet, closed-app worker and native crash capture | **NOT TESTED/BLOCKED** | Existing Android TLS/device blocker remains; abrupt process/power/native crash capture is not claimed. |

The permanent engineering rules now require meaningful diagnostic events for
future business operations, migrations, background tasks and critical error
paths while keeping logging failures outside accounting outcomes.
