# Phase 3.4 sales, collections and customer accounts report

**Status:** Implemented locally on top of Phase 3.3 commit `1770410`.
**Role:** Backend only. No UI, screen, router, design-system or Stitch files
were changed.

## Delivered

- Schema v4 preserves v3 facts and adds immutable `sale_lines`,
  `customer_entries`, customer document linkage, signed outbound inventory
  movements and customer journal roles. The v1→v2→v3→v4 migration chain was
  exercised by the existing relational migration test.
- `SalePostingRepository` provides typed preview/posting with wholesale,
  semi-wholesale or retail price-list resolution, selected-tier snapshots,
  deliberate per-line overrides, exact fixed/percentage discounts, unit
  conversion snapshots, aggregate repeated-product stock checks, stale-preview
  rejection, no backdating, operation idempotency and atomic writes.
- Sale posting records historical net revenue and exact MWA COGS per line,
  updates stock/cash/customer projections, and writes a balanced journal.
  Latest purchase price is not touched.
- Customer collections settle current receivable first and record any excess
  as identified-customer credit. Explicit customer-credit use reduces that
  credit without creating a second cash receipt. Collections never create
  revenue, stock or COGS.
- `SalesReadRepository` provides bounded sale picker, sale detail, customer
  balance, keyset customer statement, current cash and minimal sales/collected/
  gross-profit reads. These contracts expose practical values and do not expose
  MWA pools, journal rows or purchase-price internals.
- Exact discount allocation is shared by purchase and sale paths in
  `InvoiceDiscountMath`; the MWA arithmetic primitive is shared without a
  data→business dependency.

## Evidence

Commands run:

- `dart run build_runner build`
- `dart format` on all changed Dart files
- `dart analyze lib test/database/sale_posting_repository_test.dart test/database/phase_3_4_sales_benchmark_test.dart`
- `flutter test` — **48 tests passed**
- `flutter analyze` — **20 existing deprecation infos, no errors**; no findings
  were suppressed
- `flutter test integration_test/app_smoke_test.dart` remains an Android
  environment check and is blocked on this host by the absence of a supported
  Android device/emulator.

Focused coverage includes anonymous cash, named credit/partial payment,
discounts, explicit price override, customer-credit use, overpayment,
collections, missing price, invalid anonymous credit, stale preview,
aggregate oversell, exact MWA, statement boundaries, retry/conflict behavior,
balanced journals, projection reads, migration preservation, encrypted reopen
and query plans.

## Encrypted relational benchmark

The test opens `AppDatabase.encryptedFile` through sqlite3mc on Windows with
ChaCha20, WAL and `synchronous=FULL`, seeds 20 products and 20 purchases, then
posts 35 five-line sales after 5 warmups and measures 30 samples. Final full
suite output:

| Operation | P50 | P95 | Max |
|---|---:|---:|---:|
| Five-line sale commit | 12.509 ms | 19.801 ms | 21.000 ms |
| Product picker | 1.063 ms | 4.814 ms | 5.223 ms |
| Customer statement | 0.995 ms | 1.598 ms | 4.861 ms |
| Sale history first page | 0.248 ms | 1.048 ms | 1.953 ms |

The customer statement deep-cursor plan used the covering composite index
`idx_customer_entries_party_history`. Database/WAL bytes were 360,448 /
4,247,752 before checkpoint and 364,544 / 0 after checkpoint. Host RSS was
150,622,208 bytes. The same full run's existing encrypted purchase regression
was P50 15.128 ms, P95 17.840 ms and max 18.114 ms. These are Windows host measurements, not Android release
acceptance; no 10-year or 1m-document Phase 3.4 fixture was run because the
existing benchmark is a focused command-path regression, not a substitute for
the planned long-history device matrix.

## Remaining decisions and blockers

- Party opening-balance commands were not invented: the owner approved the
  product scope, but the balancing offset account and duplicate/import guards
  are not documented. Existing explicit cash funding and purchase stock flows
  remain the only initialization writes.
- Returns, later supplier rebates, expenses, shortage adjustments, taxes,
  correction/reversal and full reporting remain gated by the decision register.
- Android encrypted database/device, APK/ABI, restart/update and profile
  performance evidence remains unavailable. TLS trust-chain setup remains an
  external blocker. No bypass was added.
