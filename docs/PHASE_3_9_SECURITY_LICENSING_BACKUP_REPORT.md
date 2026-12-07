# Phase 3.9 Security, Licensing & Simple Backup Report

## Result

Phase 3.9 is implemented in backend/platform code from commit `9b4aaf0`.
The focused local commit includes permanent signed offline activation,
Keystore-backed key lifecycle, one shared encrypted backup service, automatic
backup scheduling, manual Android sharing and safe restore. No UI screens were
modified.

## Implemented boundary

- Ed25519 license claims use a versioned canonical payload containing product,
  installation, license, key and feature claims. The app stores only a verified
  token. Invalid, malformed, wrong-product, wrong-installation and tampered
  licenses fail without deleting business data.
- Android secure storage uses a non-exportable Keystore AES-GCM wrapping key
  for secure values. A random database key is created only for a new database;
  an existing database with unavailable key material fails closed.
- `LicensedDatabaseSession` is the production composition boundary for
  protected reads and writes. Recovery and activation access are separate.
- `EncryptedBackupService` is shared by automatic and manual backup. It uses
  SQLite's backup API while the live database remains encrypted and WAL-aware,
  writes an encrypted SQLite3MC snapshot to staging, and authenticates the
  versioned `TGRB` container with PBKDF2-HMAC-SHA256-derived HMAC-SHA256.
- Automatic backup targets `backups/latest_auto.tagerlybackup`, retains only
  the latest successfully validated file and suppresses duplicate success for
  the same local date. Android scheduling is a unique best-effort one-time
  WorkManager job targeting the next local 02:00.
- Manual backup uses one configured recovery secret and private staging under
  `backups/manual_exports`. Android shares only a narrow FileProvider URI; no
  WhatsApp-specific integration or public storage permission is used.
- Restore authenticates before trusting the manifest, validates encrypted
  SQLite integrity/FK/schema, migrates a candidate through the existing Drift
  chain, atomically swaps with a recoverable previous file and never imports
  activation identity, license token or destination database key.
- `tool/tagerly_license.dart` is a developer-only issuer/fixture tool. Private
  keys are supplied externally and no test or production private key is stored
  in the repository.

## Tests and checks

- Windows host Phase 3.9 security/backup tests: 5 passed.
- Covered signed activation, tamper and wrong-installation rejection,
  encrypted manual backup, wrong recovery secret, modified container,
  restore to a different database key, automatic retention and duplicate-date
  behavior, missing-key preservation and pre-activation operation blocking.
- Final full Flutter suite: 78 tests passed.
- Code generation completed successfully; schema remains v9 and no generated
  Drift file changed in this phase.
- Encrypted backup benchmark on Windows: schema v9 with 5,000 relational
  expense-category rows, source `1,183,744` bytes, authenticated backup
  `1,184,080` bytes, creation `7,757 ms` standalone and `10,276 ms` during the
  final full suite; peak RSS was not exposed by the host Flutter test runner.
- Targeted Dart analysis has no Phase 3.9 errors. One existing Flutter Material
  deprecation info remains in `lib/main.dart`; it was not suppressed.
- Formatting completed. Generated Drift output was not changed because the
  schema remains v9.

## Platform distinction and blockers

Windows verification proves the real encrypted SQLite/container logic only.
The Android debug build was attempted and remains blocked before compilation by
the existing Gradle TLS certificate-chain failure (`SSLHandshakeException:
certificate_unknown`, PKIX path building failed). No TLS bypass was used.

Not yet Android-verified: Keystore persistence across update/reinstall,
closed-app/reboot WorkManager execution, actual system share/import, low
storage/process death behavior, ABI/encrypted release packaging and
update-over-APK migration. Android signed release keys and device/emulator
availability remain release blockers. Unresolved financial policies remain
gated as documented; Phase 3.9 adds no accounting policy.
