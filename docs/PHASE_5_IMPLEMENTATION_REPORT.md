# Phase 5 implementation evidence

This document records the Phase 5 data-protection and release-foundation slice.
It does not change accounting rules or the approved transaction workflows.

## Implemented

- Portable encrypted backup history and restore UI under Settings.
- Android Storage Access Framework seams for saving and picking encrypted
  `.tagerlybackup` files, plus the existing share and automatic-backup seams.
- Existing backup service retained as the source of truth: versioned manifest,
  PBKDF2-HMAC-SHA256 key derivation, encrypted SQLite payload, authenticated
  container, staged restore, temporary schema/integrity validation and
  recoverable previous-database handling.
- App PIN lock with PBKDF2-HMAC-SHA256 (120,000 iterations) over a random salt,
  secure-storage boundary, throttling, resume timeout and no built-in recovery
  PIN. The timeout/PIN shape is an implementation default and remains subject
  to owner release approval.
- Offline Ed25519 license issuer utility. The private seed is supplied from an
  external file and is never part of the repository.
- Settings now exposes actual backup, app-lock and app-version controls. The
  automatic backup schedule remains the existing Android daily scheduler.
- Reports now label period metrics, operational totals and current balances
  separately and render business dates as `dd/mm/yyyy`.

## Verification boundary

Host-side tests cover wrong recovery secrets, tampering, truncation, salted PIN
storage, PIN throttling and cancellation without replacing the destination
database. Widget evidence covers full 390x884 activation and backup viewports;
the PNG files are in `artifacts/visual_qa/phase-5/`.

Android emulator/physical-device verification, Android Keystore, WorkManager,
SAF interaction, update-over-APK migration and production signing remain
release blockers until executed on the target Android environment. No cloud,
subscription, revocation or universal recovery policy was introduced.

## Latest host validation

- `flutter test --reporter expanded`: 96 passed, exit 0.
- Focused Phase 5 security tests: 4 passed, including cross-key restore.
- Phase 5 and Phase 4 visual tests: 1 + 1 passed; evidence has no debug
  banner and is 390x884.
- `flutter analyze`: exit 1 because the installed Flutter SDK reports 67
  existing deprecation infos; no analyzer errors or warnings were reported.
- `git diff --check`: exit 0.
- `flutter build apk --debug`: blocked by the existing Gradle wrapper TLS
  certificate error (`SSLHandshakeException` / `PKIX path building failed`).
