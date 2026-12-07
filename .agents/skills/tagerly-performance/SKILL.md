---
name: tagerly-performance
description: "Use when optimizing Tagerly startup, frame rendering, Flutter rebuilds, SQLite queries, historical datasets, RAM, CPU, storage or benchmarking performance."
---

# Performance engineering

Read BR performance criteria and `DATABASE_PERFORMANCE.md`, current proof/benchmark reports. Tagerly is long-lived offline software for low-end Android; performance must be measured without sacrificing financial durability or accessibility.

1. Identify a user-visible hot path and baseline. Separate UI, database native work, isolate transfer, mapping, rendering and full end-to-end latency. Do not optimize guesses or infer Android speed from Windows CLI.
2. Keep startup lean: initialize essential identity, DB and first route only; defer nonessential reports, export, backup and diagnostics. Never bypass readiness/security. Scope Riverpod subscriptions; lazy list builders, bounded page/cache windows, cancel obsolete searches, retain cursor/scroll rather than every row. Use debouncing for text search where useful, not artificial delay on saves. Avoid repeated expensive build work and unbounded data transforms. Profile before adding complexity.
3. Keep DB execution in Drift-managed background isolate; expensive Dart work (report serialization, export/crypto) off UI when measured justified. Avoid spawning isolate for every small operation; bound concurrency/chunks and prioritize interactive financial saves. Do not send unsupported database objects across isolates. Use appropriate Drift connection APIs. Coordinate consistent reads/backup with writes; monitor long read transactions/WAL growth.
4. Query current projections, paged history and indexed search. Avoid N+1, repeated full sums, deep OFFSET and all-history rebuild on normal screen visits. Incremental aggregates only where justified, with exact reconciliation. Never delete years of data or reset annually for speed.
5. Benchmark representative encrypted relational data: 1/5/10/15 years, 150 sales/day, 5 lines each (15 years = 821250 invoices and 4106250 lines before other ledger/stock records), realistic parties, dates, units, discounts, corrections and skew. Include smaller datasets for regression; deep cursors from actual indexed navigation; distinguish cold/warm and empty/loaded states. Measure query plan and end-to-end saves, search, first/deep pages, report, migration, DB/WAL size, peak/steady RAM, frame timings and startup. Record hardware, OS, mode, data shape, sample size, warmups, median/P95/max and errors. Use sufficient repetitions, not a single fastest run; expensive large fixtures opt-in.
6. Use profile/release physical low-end Android for acceptance; emulator and Windows are preliminary. Targets from BR include fast typing/feedback, search under 100ms, save under 200ms, first page under 200ms, dashboard under 500ms, typical monthly report under 1s, cold startup under 2s and 60fps target where appropriate; confirm exact current thresholds and conditions. Never claim guaranteed performance on every device. Report blocked device/TLS separately.

Do not disable encryption, FK, FULL durability, validation or tests to meet benchmarks. Keep benchmark tools and fixtures outside production startup. Use `references/benchmark-report.md` format. Reference: https://docs.flutter.dev/perf/best-practices
