# Tagerly security, licensing and key-management contract

**Status:** Phase 3.9 backend/platform implementation is complete on the host; Android build/device acceptance remains blocked by the environment and release gates below.
**Scope:** offline Android, one local activity, direct signed APK distribution; Windows/cloud/sync are future seams.

## 1. Protected assets and trust boundaries

| Asset | Threat | Required control |
|---|---|---|
| Financial documents, balances and reports | Loss, tampering, partial writes, stale projections | Encrypted DB, FK/WAL/FULL, atomic commands, immutable history, rebuildable projections, verified backup/restore |
| Database encryption key | Extraction from app/files, accidental logging, unusable restore | Android secure storage boundary, key versioning, no source-control secret, recovery design separate from old device key |
| Backup contents and recovery password | Theft, corruption, wrong password, replay | Authenticated encrypted portable container, manifest/version/checksum, temp validation before replacement |
| License private signing key | Forged activation or mass redistribution | Private key only in owner-controlled service/offline signing environment; public key only in app |
| App signing key | Malicious update/data loss | Android signing custody outside repo; package identity preserved; update-over-existing-APK test |
| Customer/trader identity and contact data | Logs, backups, exports, screenshots | Minimize logs, redact IDs/amounts, explicit export, no analytics/network requirement |
| Local operation history | Double posting or repudiation | Stable operation ID, canonical payload hash, audit links and correction history |

Trust boundaries: Flutter UI → Riverpod controller → pure business command → repository/transaction runner → Drift/SQLite; platform adapters only handle secure storage, file handoff, licensing and Android lifecycle. `design_system` and business rules never receive secrets or SQL.

## 2. Database encryption contract

- Continue the existing `NativeDatabase` + SQLite3MultipleCiphers direction only after Android native packaging and restart tests pass. `PRAGMA key`, cipher validation, FK, WAL and `synchronous=FULL` must be configured before schema access.
- Wrong key, missing key, empty key, corrupted header and plain SQLite open must fail closed. There is no plaintext fallback and no fresh empty DB after an open/migration failure.
- The production database key is generated/managed at the platform boundary and is never derived from a hardcoded source string. The disposable proof passphrase is not a production design.
- Key rotation, reinstall, device transfer and recovery must preserve data or fail with an actionable recovery path; a license error must not erase or silently strand the database.
- Do not log keys, passphrases, raw SQL with user values, backup contents or customer financial data. Temporary plaintext exports are prohibited unless the owner explicitly approves a narrowly scoped, user-controlled export.

## 3. Offline licensing — Q-12 implementation boundary

Proposed contract for owner review:

1. License payload contains product/app identity, device binding identifier, issued/expiry or perpetual policy, feature scope, key ID and versioned claims.
2. Owner signs it outside the app with an asymmetric private key. The app embeds only the public verification key and rejects malformed, wrong-product, wrong-device or invalid-signature payloads.
3. The app may cache a verified license for offline operation. It must not claim offline revocation or perfect anti-tamper protection; clock rollback and rooted-device limitations are documented.
4. Expiry/invalid-license behavior is a product decision: preserve read/export/recovery access to customer data, block only approved new operations if chosen, and never delete the database.
5. Transfer/recovery to a replacement phone requires an owner-approved support flow. It must be independent from database backup encryption and from the old APK signing key.

Phase 3.9 implements the approved permanent offline policy: Ed25519-signed
claims bind the product and installation identity, and the app stores only the
verified token through the secure platform boundary. Invalid activation never
deletes or replaces business data. Transfer is developer reissuance for a new
installation; offline revocation and perfect anti-tamper guarantees are not
claimed. Test/private keys are accepted only by the developer CLI and are not
embedded in the app.

## 4. Backup-key separation

- Device DB key protects the live database. A portable backup must have an independent user recovery secret/container key so a new phone can restore without the old phone's secure-storage key.
- Use an authenticated encryption construction and memory/iteration-bounded KDF selected with an approved package and Android compatibility evidence. Record algorithm, nonce/salt sizes, associated-data format and version in the backup manifest; do not invent a home-grown cipher.
- The backup includes only an encrypted, SQLite-consistent snapshot plus a non-sensitive manifest. The manifest identifies schema/backup version, activity ID hash, creation time, record counts/checksums and required migration range; it contains no plaintext financial rows.

## 5. Threat and failure tests

Before live data, test wrong key/password, tampered ciphertext/tag, truncated file, replayed old backup, corrupted WAL, disk full, interrupted export, interrupted restore, app kill during save, reinstall, new device, expired license, invalid signature, clock rollback, migration failure and update-over-existing-APK. Verify that current data remains usable after every rejected operation.

## 6. Release gates

- Android signed build and package identity are not ready; current release configuration must not be treated as production signing.
- Verify license public-key rotation, DB-key lifecycle, backup restore and migration on the agreed Android devices before commercial release.
- Keep private signing/license keys, CA credentials, customer data and recovery secrets out of Git, logs, temporary unprotected files and the mobile binary.
- TLS/Gradle is an environment blocker documented separately in `FOUNDATION_VALIDATION_REPORT.md`; this design does not authorize a TLS bypass.

## 7. Phase 3.9 implementation evidence

- Android secure storage uses an Android Keystore non-exportable AES-GCM
  wrapping key for the installation identity, license token, database key and
  automatic-backup secret.
- `ProductionDatabaseBootstrap` creates a random database key only for a new
  file and fails closed when an existing database has no recoverable key.
- `LicensedDatabaseSession` is the composition boundary for protected business
  reads and writes; activation/recovery access remains separate.
- Windows host tests verify signed activation, tamper/wrong-installation
  rejection, encrypted portable backup, wrong-secret rejection and restore to a
  different database key. Actual Android Keystore, closed-app worker, share
  sheet, reinstall and update-over-APK checks remain unverified.
