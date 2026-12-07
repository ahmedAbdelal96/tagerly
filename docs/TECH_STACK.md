# Tagerly technical stack

**Status:** Phase 1 executable foundation resolved and locked in `pubspec.lock` against Flutter `3.50.2` / Dart `3.14.2`. Desktop encrypted SQLite proof passed; Android APK Gradle build and on-device verification remain blocked by local Java TLS trust-chain and missing Android device/emulator (see `docs/DEVELOPMENT_SETUP.md`).

## Local observations

Commands run from `G:\projects\tagerly` after toolchain installation:

```text
git --version     → 2.36.1.windows.1
flutter --version → 3.50.2 (channel stable, revision 7ba05ddf9b)
dart --version    → 3.14.2
java -version     → OpenJDK Runtime Environment Microsoft-16142590 (17.0.21.1+2-LTS)
adb version       → 1.0.41 / 37.0.3-16887417
```

Resolved key dependencies in `pubspec.lock`: `flutter_riverpod 3.5.0`, `go_router 18.1.5`, `drift 2.35.4`, `drift_dev 2.35.3`, `sqlite3 3.9.3` (configured with `hooks.user_defines.sqlite3.source: sqlite3mc`), `intl 0.20.3`, `path_provider 2.1.6`, `path 1.9.1`, `build_runner 2.17.1`, `flutter_lints 6.0.0`. `drift_flutter` was intentionally omitted because it pulled in obsolete `sqlite3_flutter_libs` and `sqlcipher_flutter_libs` transitively.

## Proposed dependency set

The versions below are observations from official package pages on 6 December 2026, not commands run locally and not final pins. After the supported Flutter stable SDK is chosen, resolve compatible versions once, commit the app lockfile and review upgrades deliberately.

| Need | Decision | Evidence / constraint |
|---|---|---|
| UI/runtime | Flutter stable + bundled Dart; Material 3; no UI framework | Flutter recommends separated UI/data responsibilities, immutable state, DI and tests; adapt recommendations to the app rather than adding layers mechanically. See [Flutter architecture](https://docs.flutter.dev/app-architecture/guide) and [recommendations](https://docs.flutter.dev/app-architecture/recommendations). |
| Composition/state | `flutter_riverpod` (observed 3.5.0), with `riverpod_annotation`/`riverpod_generator` only where generated providers reduce real repetition; no competing state framework | Riverpod separates logic from UI and handles async state; its docs recommend code generation as the future-proof approach, while codegen remains optional. See [flutter_riverpod](https://pub.dev/packages/flutter_riverpod) and [Riverpod code generation](https://riverpod.dev/docs/concepts/about_code_generation). |
| Routing | `go_router` (observed 18.1.5) | Declarative routes, redirection, named/type-safe routes and `ShellRoute` support the four-tab shell. See [go_router](https://pub.dev/packages/go_router). |
| Persistence | `drift` (observed 2.35.4) + `drift_flutter` (observed 0.3.1) on SQLite | Drift provides typed reactive queries, transactions, migrations and generated accessors; `drift_flutter` opens the database for Flutter platforms. See [drift](https://pub.dev/packages/drift) and [drift_flutter](https://pub.dev/packages/drift_flutter). |
| SQLite native binding | `sqlite3` 3.x path (observed 3.9.3); do not add `sqlite3_flutter_libs` | The package page marks `sqlite3_flutter_libs` obsolete after sqlite3 3.x. See [sqlite3](https://pub.dev/packages/sqlite3) and [sqlite3_flutter_libs deprecation](https://pub.dev/packages/sqlite3_flutter_libs). |
| Code generation | Drift generation plus `build_runner`; Riverpod generation only if retained | Generated files are never hand-edited. Keep generator versions and the exact command in project docs. See [build_runner](https://pub.dev/packages/build_runner). |
| Localization/formatting | Flutter `gen_l10n` with ARB, `intl` (observed 0.20.3) for number/date/bidi parsing where needed | Arabic-first generated messages, pluralization, currency/date formatting and bidi-safe identifiers. See [Flutter internationalization](https://docs.flutter.dev/ui/internationalization) and [intl](https://pub.dev/packages/intl). |
| App paths | `path_provider` (observed 2.1.6), after generated Android compatibility check | Supplies app support/documents/temp locations; its package metadata lists Android SDK 24+. See [path_provider](https://pub.dev/packages/path_provider). |
| Backup file handoff | `file_selector` (observed 1.1.0) is optional and scoped to backup/restore; otherwise use the narrowest verified platform adapter | Native file open/save UI; package metadata lists Android SDK 21+. See [file_selector](https://pub.dev/packages/file_selector). |
| Sharing | `share_plus` (observed 13.3.1) is optional and must not block saves or raise the app floor without approval | Current metadata requires Flutter ≥3.38.1, Dart ≥3.10, Java 17, Kotlin 2.2 and modern Android Gradle tooling. Verify before adding. See [share_plus](https://pub.dev/packages/share_plus). |
| Secure key material | Evaluate `flutter_secure_storage` (observed 11.2.0) behind a service boundary; not a database-encryption decision | It provides platform secure storage, but key lifecycle, backup portability and recovery must be designed and tested. See [flutter_secure_storage](https://pub.dev/packages/flutter_secure_storage). |

PDF/Excel export, biometric/PIN, update download and cloud-drive integration are deferred optional services. They do not belong in the first dependency set until their requirements and platform constraints are approved.

## Encryption and native compatibility gate

Drift's current encryption guidance recommends `NativeDatabase` with an encrypted database for new apps and describes the `sqlite3` build-hook/SQLite3MultipleCiphers path. The disposable Windows proof now verifies this path, including wrong-key and plain-SQLite fallback rejection, but Android native-asset/ABI behavior remains unverified. The team must still prove Android packaging, WAL/transaction behavior, key storage, backup/restore portability, migration behavior and performance on target devices before live financial data. See [Drift encryption](https://drift.simonbinder.eu/platforms/encryption/), [transactions](https://drift.simonbinder.eu/dart_api/transactions/) and [isolates](https://drift.simonbinder.eu/isolates/).

Do not claim that encryption, `NativeDatabase`, a background isolate, WAL or `synchronous=FULL` are compatible until a small executable test proves them together. Drift notes that background execution can reduce UI lag but adds overhead; measure before forcing every query onto an isolate.

## Version and lock strategy

1. Install/select an approved Flutter stable channel; Dart comes from that SDK. Record `flutter --version` and `flutter doctor -v` in the setup documentation.
2. Create the smallest project shell only after owner approval. Add the runtime set incrementally, resolving constraints against that SDK.
3. Run `flutter pub get`, `flutter pub outdated`, analyzer and package-specific compatibility checks. Commit `pubspec.lock` for this application; do not commit generated output as hand-authored source.
4. Keep package constraints conservative and upgrade in a reviewed change. Re-run Android release/profile, encrypted DB, migration, backup and low-end performance tests after dependency upgrades.

## Compatibility unknowns

Minimum supported Android and CPU ABIs, Java/Gradle/Kotlin versions, Cairo redistribution license/weights, encrypted SQLite implementation, Windows viability, database isolate shape, external storage semantics and signing/update policy are all open. They are tracked as engineering gates, not guessed in this document.
