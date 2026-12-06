# Tagerly Database Technology Proof

**Date:** 6 December 2026  
**Scope:** Isolated, disposable Drift + SQLite3MultipleCiphers (`sqlite3mc`) proof (`lib/data/database/proof_database.dart`). No final accounting schema or customer financial data.

## Configuration Verified

- **Packages:** `drift 2.35.4`, `drift_dev 2.35.3`, `sqlite3 3.9.3` (no `sqlite3_flutter_libs`, no `sqlcipher_flutter_libs`).
- **Encryption Build Hook (`pubspec.yaml`):**
  ```yaml
  hooks:
    user_defines:
      sqlite3:
        source: sqlite3mc
  ```
- **Background Execution:** `NativeDatabase.createInBackground(file, setup: configureRawDb)`.
- **No Unencrypted Fallback:** `ProofDatabase.encryptedFile` executes `PRAGMA key = '...'`, verifies `PRAGMA cipher;` is non-empty, and executes `SELECT count(*) FROM sqlite_master;` during `setup`. Opening with a wrong passphrase fails rather than falling back to an unencrypted database.
- **Durability & Integrity Pragmas:** `PRAGMA foreign_keys = ON`, `PRAGMA journal_mode = WAL`, `PRAGMA synchronous = FULL` (`2`).

## Executed Proof Tests (`test/database/proof_database_test.dart`)

All 3 test groups passed on Windows (`flutter test test/database/proof_database_test.dart`):

1. **Encrypted Background NativeDatabase & Wrong-Key Rejection:** Verified `isReady == true`, `isEncrypted == true`, non-empty `PRAGMA cipher;`, `schemaVersion == 2`, `journalMode == 'wal'`, `synchronousMode == 2`, `foreignKeysEnabled == true`, and verified that reopening with a wrong passphrase returns `isReady == false`.
2. **Atomic Rollback, Idempotency, Conflict Detection & Mutable Validation:**
   - Verified `applySyntheticStockDelta` updates stock and inserts `ProofOperations` + `ProofLedgerEntries` inside one `transaction()`.
   - Verified duplicate retry with matching `(operationId, payloadHash)` returns `'APPLIED'` without duplicating effects.
   - Verified reusing `operationId` with a different `payloadHash` throws `IdempotencyConflictFailure`.
   - Verified insufficient stock throws `ValidationFailure('insufficient_stock')` and rolls back with zero partial rows.
   - Verified foreign key constraint rejects unknown `itemId`.
3. **v1 → v2 Schema Migration & Indexed Keyset Pagination:**
   - Created a genuine `v1` encrypted SQLite file (`user_version = 1`), reopened via `ProofDatabase` (`schemaVersion = 2`), and verified automatic creation of `proof_ledger_entries` and `idx_proof_ledger_date_id`.
   - Verified keyset pagination (`(business_date DESC, id DESC)`) across 3 pages with zero duplicates/gaps and verified `EXPLAIN QUERY PLAN` uses `idx_proof_ledger_date_id`.

## Remaining Gate

- Android ABI packaging (`arm64-v8a`, `armeabi-v7a`, `x86_64`) and on-device encrypted DB benchmarks remain unverified until the Gradle TLS blocker is resolved and a physical Android device/emulator is attached.
