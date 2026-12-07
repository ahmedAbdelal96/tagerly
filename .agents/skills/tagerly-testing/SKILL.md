---
name: tagerly-testing
description: "Use when adding or reviewing tests, fixing bugs, validating Flutter/Drift changes, running quality gates or deciding if a Tagerly slice is complete."
---

# Testing and acceptance

Read relevant BR/decision IDs, `TECHNICAL_FOUNDATION_GATES.md`, roadmap and existing tests. Test behavior and failure modes, not implementation trivia. Add regression coverage for each bug before/with fix.

- Pure Dart unit tests for exact arithmetic, unit conversion, rounding/overflow, policy, typed errors and parsing. Independent expected values. Real SQLite repository tests with FK, transaction rollback, retry same/conflicting payload, multi-line identity, historical price snapshots, projection rebuild, query pagination and constraints. Test encrypted persistent production-style database separately from in-memory tests. Inject failures between writes and verify no partial state. No mocking away transaction correctness.
- Widget tests for authorized UI: RTL/ARB, 320/360/412dp, up to 200% text scale, long labels/amounts, keyboard-safe save, accessibility semantics, empty/error/loading, draft retention, navigation, duplicate tap, paging. Test using controlled fake contracts only; never production fake save. Use targeted goldens only where stable and useful, not substitute for usability/device tests.
- Integration tests for actual app wiring on Android, offline startup, encrypted DB reopen/wrong key, migration/upgrade, backup/restore, critical posting-to-read flow. Profile/release performance separately. Use synthetic fixtures and deterministic clock/IDs where needed. Test date ties, timezones, filter changes, page boundary, late correction, interruption and low storage where relevant.
- Naming: mirror subject paths where practical; `*_test.dart`; group by behavior, descriptive `test('rejects conflicting operation id', ...)`, arrange/act/assert when clear. Avoid sleeps/flaky timing, excessive mocks, global shared fixture mutation, relying on execution order. Use explicit setup/teardown and cleanup. Do not delete valid tests or weaken assertions to green a build.

## Commands
Use installed tooling and current repo commands, from root. Format changed owned Dart files (avoid broad unrelated churn), run `flutter analyze`, targeted `flutter test <path>` then full `flutter test`, code generation consistency checks if applicable, `git diff --check`. Run relevant integration/build checks if environment allows. If analyzer returns nonzero due to existing infos, report exact exit and baseline/delta; don't globally suppress. Fix new warnings/errors, and new infos or justify exceptions. Never call a blocked check passed.

## Acceptance evidence
Map requirement IDs to tests; list commands, exit codes, counts, regression coverage, performance evidence and remaining blockers. Distinguish passed/failed/blocked/not run/not applicable. Include Windows vs Android distinction. Confirm no unauthorized UI/backend changes or invented business decisions. Use `$tagerly-delivery` for final review.
