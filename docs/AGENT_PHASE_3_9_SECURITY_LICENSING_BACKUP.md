# TAGERLY — Phase 3.9: Security, Licensing & Simple Backup

Role: Backend/platform engineering agent ONLY. Start from local Phase 3.8 commit `9b4aaf0` (or a verified descendant). Project root: `G:\projects\tagerly`. Do not implement UI or start the final audit phase.

## 1. Scope and binding product rules

Read root `AGENTS.md`, the relevant existing skills, actual implementation, `SECURITY_AND_LICENSING.md`, `BACKUP_AND_MIGRATION.md`, `BUSINESS_DECISIONS.md` and roadmap before making changes. Preserve the schema v9 financial engine and its exact arithmetic, historical facts, atomicity and reporting invariants. Do not redesign the database or repeat completed phases.

Tagerly is a simple offline tool for a field sales representative. Implement only:

- Offline permanent activation bound to one device installation, with developer-issued signed licenses.
- Production database key lifecycle and safe encrypted database bootstrap.
- One automatic backup per local calendar day, targeting 02:00 local time, retaining only the latest successful automatic backup in app-private persistent storage.
- A manually requested encrypted backup file that can be shared through the Android system share sheet (e.g. WhatsApp).
- Safe restore from an automatic or imported backup, including a portable manual backup on a different activated phone.
- Internal pre-migration/restore recovery safeguards; these are temporary safety artifacts, not a user-facing backup history.

No backend server, accounts, subscriptions, cloud synchronization, Google Drive integration, WhatsApp API, backup history UI, user-configurable schedules, separate backup systems, analytics, or unnecessary dependencies. No PIN/biometric workflow unless already explicitly approved. Reuse the existing code; prefer a small shared backup service with platform adapters only where needed. No new accounting policy or financial feature.

## 2. Activation and database security

- Inspect the current Android application ID, signing configuration and database opening paths. Preserve app identity and update compatibility. Do not create or commit production signing secrets.
- Use a stable per-installation identity protected by Android Keystore or an equivalent verified platform mechanism. Do not use IMEI, hardware serial numbers, advertising identifiers or invasive permissions. Keep identity stable across normal compatible APK updates; reinstall/reset/key loss may require reactivation. Do not claim permanent hardware identification or perfect anti-piracy.
- Define a minimal versioned activation request and signed license payload, including product scope, installation binding and license identity. Verify the signature and all claims using a vetted cryptographic implementation and unambiguous canonical encoding. No self-designed cryptography, shared signing secret in APK, trial expiration or online validation requirement.
- Provide one small developer-only CLI/tool to create requests/test fixtures and issue licenses from an externally supplied private key. Only a trusted public verification key may ship in the app. Keep private signing keys outside repo, application and logs. Use explicitly isolated test keys; release configuration must fail closed if only test credentials are configured. Production key provisioning is an owner task, not permission to invent or publish a real secret.
- A valid license must gate ordinary protected business commands and reads at the appropriate composition boundary, not merely at a future screen. Keep activation and controlled data recovery accessible as appropriate. No license failure may delete, overwrite or corrupt business data. Provide simple typed activation status for the future UI.
- Transfer is developer reissuance for a new installation. Explain that a fully offline license cannot remotely revoke an old device. Do not copy activation identity or license in portable data backups.
- Generate a random database encryption key with a secure RNG. Protect it using Android Keystore-backed wrapping/secure storage; a Keystore key itself may not be exportable. Use a separate key lifecycle from license signing. Do not use a device code, license token, hardcoded constant or user name as the database key.
- Wire the actual production Drift/sqlite3mc file opening path to this lifecycle. Preserve verified ChaCha20 configuration, foreign keys, WAL and FULL durability. No plaintext fallback. Never generate a new key or empty database over an existing database when the key is missing, invalid or unavailable. Return a typed recovery-required error and preserve files. Ensure headless background backup has safe access to the existing database key without requiring a UI session.
- Disable or narrowly exclude sensitive databases, backups, keys and licenses from Android system backup/transfer rules where necessary to avoid unintended plaintext or unusable restored key material. Verify the actual Android manifest/configuration rather than assuming defaults.

## 3. One shared backup service

Use the same snapshot/validation implementation for automatic and manual backup. Keep encryption/key wrapping differences small and explicit.

- Produce a consistent full-database snapshot including committed WAL contents; use a supported SQLite backup mechanism with proven sqlite3mc compatibility, or a carefully coordinated close/checkpoint/copy approach if that is the simplest proven safe option. Never blindly copy an open database file or its sidecars. Do not assume that SQLite's generic backup API alone preserves encryption.
- All persisted snapshots and temporary files containing business data must remain encrypted. Use a versioned, authenticated backup container or a verified authenticated equivalent. Validate format version, product/schema compatibility, integrity and cryptographic authentication before accepting it. A checksum alone is not authentication.
- Preserve all business tables, immutable facts, operation receipts, sequences, user settings relevant to business data and report projections. Exclude device-specific keys, license tokens and platform-only state. Rebuild or verify projections using existing services when needed. Do not create a second JSON financial export/import engine.
- Use bounded-memory streaming or file-based operations rather than loading the entire database into memory. Avoid blocking Flutter's UI isolate, avoid long writer locks and coordinate all connections, background workers, migrations, restore and backups with one consistent ownership mechanism. Test concurrent business writes during snapshot creation.
- Write into an app-private staging file, authenticate/validate the result, durably finish and only then publish it using a platform-appropriate atomic replacement strategy. Clean abandoned temporary files without deleting the last valid backup. Check available disk space; handle low storage, cancellation, process death, I/O errors and retry without corrupting current data.

### 3.1 Automatic backup — the only retained automatic file

- Target 02:00 local device time every day; no user-configurable schedule. Use Android's supported persistent background scheduling (e.g. WorkManager) with a unique job, no network constraint, no exact-alarm permission or battery-optimization bypass. Reconcile local date/timezone changes, reboots and duplicate scheduling.
- Android scheduling is best effort, not a guarantee of exact wall-clock execution. If the phone is off, the OS defers execution, the app is force-stopped or the worker cannot safely access the key, retry when allowed and check for a missed day's backup on the next suitable app startup/resume. Do not backfill a history of missed days; create the latest snapshot only. Track last successful local date and timestamp, not just last attempt.
- Headless operation must not rely on a screen or an already running UI isolate. Do not interrupt foreground posting or trigger a backup every launch if one already succeeded for the day.
- Store in persistent app-private storage, e.g. `backups/latest_auto.tagerlybackup`, not an evictable cache, APK installation directory or public Downloads folder. Use device-protected key material appropriate to the chosen key lifecycle; same-device restore must be supported when the required key is available.
- Replace the previous automatic backup only after the new snapshot is fully validated and published. At steady state retain exactly one successful automatic backup. On failure keep the old file intact. Temporary recovery artifacts may coexist while operations are in progress but must be cleaned safely.
- No routine notifications, prompts or daily interaction. Expose a small status contract (last successful backup, availability, actionable failure if relevant) for the future UI. Do not claim local backup protects against uninstall, device loss or key loss.

### 3.2 Manual backup — one share action

- Generate a fresh encrypted, portable `.tagerlybackup` file on request, e.g. `tagerly_backup_2026-12-07_2030.tagerlybackup`. Do not overwrite or depend on the last automatic file.
- Expose a single simple request/result contract for the future UI. Use Android system share via a narrowly scoped content URI/FileProvider or existing verified platform integration with temporary read permissions. No WhatsApp-specific API, account, broad storage permission or automatic sending. Do not expose the database directory or keys through FileProvider.
- Manual backups must restore on another activated device without the old device's Keystore. Implement a minimal independent recovery secret (one-time setup of a recovery passphrase/code, securely stored on the original installation so routine sharing remains one tap). Use a vetted authenticated-encryption/key-derivation implementation, random salt/nonces as appropriate, and a versioned format. The recovery secret must not be stored in plaintext in the backup or sent in the same file. Provide a simple future UI contract for initial setup and recovery only. No universal developer master password, embedded key or silent key escrow. Clearly explain that the person receiving a backup needs the recovery secret separately to restore it; losing the secret can make recovery impossible.
- Keep the share staging directory narrow and clean stale manual exports after a safe retention window; never delete a file before another app has had a reasonable chance to read it. Do not keep a manual backup history inside Tagerly. Files the user chooses to send/save externally are outside app retention.

## 4. Safe restore and migration protection

- Accept an app-private automatic backup or a user-selected manual backup via an Android document URI/stream. Provide presentation-facing preview/validation and explicit replace confirmation contracts, with clear date and incompatibility/error status. No merge/sync of two business databases.
- Restore into an encrypted staging database using the destination device's key. Authenticate before trusting metadata or publishing. Bound file sizes/resources; reject malformed, truncated, tampered, wrong-secret, wrong-product and unsupported newer-schema inputs safely. Never use untrusted paths from a container.
- Verify SQLite integrity, foreign keys, schema and essential financial/projection invariants. Migrate compatible older snapshots through the existing tested migration chain in staging. Preserve operation identities and historical costs. Do not silently drop data or reset the database.
- Coordinate database owners/connections, pause conflicting workers and posting operations, and preserve the current database and key until the validated replacement is safely installed and reopened. Use recoverable swap/rollback markers or an equivalent crash-safe design; handle WAL/SHM sidecars correctly. Resume operations only after verification. On failure retain/recover the original database; never lose both copies. Clean temporary recovery artifacts after success.
- Keep the destination device's license/identity and key lifecycle independent of restored business data. Require valid activation for ordinary business usage. No backup import may bypass licensing.
- Before a production schema migration, create a verified recoverable encrypted snapshot or equivalent proven recovery checkpoint. Do not overwrite the last automatic backup merely because a migration is starting. Fail safely if disk space/key access is insufficient. No permanent migration-backup history feature.

## 5. Performance and contracts

- Do not add overhead to every sale/purchase unnecessarily. Activation status checks should be cheap; background backup should not scan financial history to recreate balances.
- Use existing architecture and naming conventions. Keep contracts minimal: activation request/verify/status, backup status/create-for-share, restore validate/confirm. No UI screens, widgets, route or design-system changes. Platform registration and non-visual bootstrap wiring are in scope; the visual share/import/activation flows belong to the future UI agent.
- Inspect dependency compatibility with the installed Flutter/Dart/Android stack. Prefer existing dependencies and official platform capabilities; if a new package is necessary justify it, pin compatible versions using the existing lockfile and avoid parallel wrappers. Do not disable TLS to fetch packages or Gradle.

## 6. Verification and acceptance gates

Reuse the installed skills: `tagerly-engineering`, `tagerly-database`, `tagerly-business-engine`, `tagerly-performance`, `tagerly-data-safety`, `tagerly-testing`, `tagerly-delivery`. Use the simplicity principle when defining contracts. Add focused automated tests, including:

- Valid license, tampered signature, wrong installation/product, malformed token, test-key isolation and update persistence; no data deletion on license failure.
- Existing database with unavailable/wrong key never replaced; encrypted reopen and persistence; no plaintext artifacts or secrets in logs/repo.
- Consistent backup of committed data with WAL and concurrent writes; interrupted creation and low storage preserve previous backup; successful automatic replacement leaves one file; duplicate jobs, missed schedule, timezone change and retry behavior.
- Manual backup portable to a second independent key/identity; wrong recovery secret and modified/truncated container rejected; no old license copied; encrypted staging and controlled sharing path.
- Restore success, rollback on failure and simulated crash at swap boundaries; older-schema restore and pre-migration safety; rejection of unsupported newer schema; compare stock, party/cash balances, journals, historical invoices/COGS, idempotency receipts and report totals before/after restore.
- Realistic large encrypted fixture with elapsed time, peak memory where measurable, file size, temporary disk usage and foreground query/posting impact. Report actual fixture size and methods. Do not claim all 15-year databases fit in one background execution window or can always be sent through WhatsApp; report device/OS/share-app constraints honestly.

Run formatting, code generation if needed, focused analysis, full `flutter test`, full `flutter analyze`, migration and encryption tests, `git diff --check`, and review the complete diff. Existing analyzer infos must not be suppressed. Record test counts and actual errors.

Android-specific acceptance requires a real APK and supported device/emulator: Keystore, background scheduling with app closed/rebooted, actual share/import, ABI/encryption, wrong-key and recovery tests, update over installed APK, resource/low-storage behavior. TLS and device availability are known blockers. Attempt only safe available checks; do not bypass TLS or claim host mocks prove Android behavior. If dependencies or platform compilation are blocked, deliver independently verified work, explicitly label uncompiled/unverified adapters and do not claim commercial readiness.

## 7. Delivery and stop condition

- Update existing `BUSINESS_DECISIONS.md`, security/backup docs, project context and roadmap only where necessary. Produce one concise Phase 3.9 report with supported flows, implementation choices, tests, benchmark evidence, remaining blockers and UI handoff contracts. Distinguish implemented, host-tested, Android-tested and blocked items.
- Preserve pre-existing untracked notes. No unrelated source refactors, no UI changes, no financial feature changes. Create a focused local commit after review and applicable checks; report any incomplete Android gate separately. Do not push or merge without separate owner authorization. Never commit private keys or backup files containing real business data.
- Stop at Phase 3.9. Do not begin the final backend audit or UI implementation.

## Official references for platform checks
- Android WorkManager scheduling: https://developer.android.com/develop/background-work/background-tasks/persistent/getting-started/define-work
- SQLite snapshot API: https://www.sqlite.org/backup.html (verify cipher compatibility in actual implementation)
- Android secure file sharing: https://developer.android.com/training/secure-file-sharing
- Android Keystore: https://developer.android.com/privacy-and-security/keystore
