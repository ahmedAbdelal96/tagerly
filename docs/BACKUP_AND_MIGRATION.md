# Tagerly backup, restore and migration contract

**Status:** design-only contract; no backup/restore implementation is added in Phase 2.  
**Principle:** a recoverable financial database is more important than a green-looking startup screen.

## 1. Backup types and consistency

| Type | Purpose | Contract |
|---|---|---|
| Live local database | Normal operation | Encrypted SQLite3MultipleCiphers DB, WAL and FULL sync; never copied as an isolated main file while WAL may contain committed data |
| Manual portable backup | Device loss/new phone | User-selected encrypted authenticated container with independent recovery secret and versioned manifest |
| Pre-migration snapshot | Rollback safety | Encrypted, immutable candidate snapshot retained until post-migration validation passes |
| Temporary restore candidate | Validation | Open/migrate/check in an isolated location; never replace the current DB before all checks pass |

The backup coordinator obtains a maintenance boundary through the single database service: pause new backup-conflicting work, finish/commit ordinary financial writes, perform a SQLite-consistent backup/checkpoint using an approved API or equivalent WAL-aware procedure, encrypt/authenticate the container, verify it by reopening a temporary copy, then publish it to the user-selected location. A raw `File.copy` of only `database.sqlite` is not a backup.

## 2. Portable backup format

Proposed versioned container (algorithm and package still require security approval):

```text
TGRB magic + format_version
manifest: schema_version, backup_created_at, activity_id_hash, app_build,
          record_counts/checksums, required_migration_range, KDF parameters
encrypted payload: SQLite-consistent encrypted snapshot + WAL-aware metadata
authentication tag / integrity data
```

- The recovery secret is independent from the old device DB key and old license. A new device can restore after the user supplies the approved recovery secret and activates the device separately.
- The container uses authenticated encryption, unique nonce/salt and a memory/iteration-bounded KDF selected for Android. The exact algorithms are a security approval item, not a reason to add an unverified dependency now.
- Manifest metadata is non-sensitive and enough to display version/date/size before replacement. Financial rows and keys remain encrypted.
- Export succeeds only after writing, closing, reopening and validating the candidate. The UI never claims “backup complete” for a file that was only copied.

## 3. Restore flow

1. Keep current database untouched and verify destination/free-space estimates.
2. Read magic/version/manifest and reject unsupported, truncated, wrong-password or tampered files.
3. Decrypt into a private temporary location, open with the same encrypted SQLite configuration, run integrity/FK/schema checks and count/checksum validation.
4. Apply sequential schema migrations to the candidate only; rebuild projections and compare canonical totals.
5. Show activity/version/date/record summary and require explicit confirmation for replacement.
6. Close the current DB through the managed lifetime, atomically move the validated candidate into place with a recoverable previous copy, reopen and verify readiness.
7. On any failure, delete only the temporary candidate, retain the current DB and draft, and explain the next action. Never initialize a blank database as fallback.

## 4. Migration contract

- Schema version is independent of app version and increases monotonically. Each supported version has a fixture and a sequential migration path; skipping versions is tested through the chain, not assumed.
- Migration runs inside the database lifecycle with a pre-migration snapshot and a transaction where SQLite supports it. Non-transactional file work is staged outside the live DB and verified before switch.
- Before switching, verify schema version, required indexes, FK state, cipher state, record counts, journal balance totals, inventory/party/cash projection reconciliation and a sample of historical documents.
- A failed migration leaves the pre-migration database usable. The app surfaces recovery rather than creating a new empty schema.
- Backup and migration share one operation/audit record but do not post financial effects. A restore does not move a device license automatically.

## 5. Failure matrix

| Failure | Required outcome |
|---|---|
| Wrong recovery password/key | Reject before replacement; current DB unchanged |
| Authentication/tag mismatch or corruption | Reject; preserve current DB; log only a redacted diagnostic |
| Missing/truncated WAL or invalid SQLite snapshot | Reject; never repair by guessing or copying the main file alone |
| Disk full during export/migration/restore | Remove temporary artifacts if safe, preserve current DB and draft, show storage remedy |
| App/process kill during save | Operation ID resolves to committed result or no result; no partial posting |
| App/process kill during restore | Current DB remains selected until candidate is verified; resume/retry safely |
| Migration code/fixture failure | Keep pre-migration copy and show recovery; do not fall back to empty DB |
| Backup from unsupported schema | Inform user and retain current DB; support path is explicit |
| Reinstall/new device | Restore needs recovery secret and separate license activation; data key is not silently transferred |

## 6. Verification suite before live data

- Create/restore on same device and a new device; verify documents, balances, projections and counts.
- Backup during ordinary activity; verify no missing committed writes and no duplicate operation effects after restore.
- Test every supported schema fixture, skipped-version chain, failed migration, interrupted migration and rollback to pre-migration snapshot.
- Test wrong key/password, tamper, truncation, WAL state, low storage and interruption.
- Install a newer signed APK over an older fixture without uninstalling; verify package identity, DB retention, migration and license separation.
- Compare canonical row counts/checksums and journal/inventory/party/cash invariants before and after restore.

Android encryption packaging and update-over-APK remain blocked by the separate TLS/device issues in `docs/FOUNDATION_VALIDATION_REPORT.md`; this document does not claim those gates passed.
