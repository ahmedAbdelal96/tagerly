# Tagerly database performance and acceptance plan

**Status:** Phase 3.6.1 reconciliation with host-side encrypted relational query-plan and transaction evidence; no mobile performance claim is made.
**Baseline evidence:** `docs/FOUNDATION_VALIDATION_REPORT.md` reports Windows-only encrypted CLI benchmark results.
**Targets:** proposed BR/architecture P95 goals until measured on agreed release/profile Android hardware.

## 1. Performance principles

- Optimize visible work and durable saves, not synthetic throughput alone. A user-visible save includes validation, SQLite commit and durable success acknowledgement; query time and frame time are reported separately.
- Keep the database encrypted with `synchronous=FULL` and WAL during measurement. Never relax durability to meet a target.
- Use selected columns, real indexes, keyset pagination with a stable `(business_date, id)` tie-breaker, bounded caches and lazy lists. No screen loads or sums all history on the UI isolate.
- Keep one managed database writer. Reports, exports, backup and crypto are bounded background jobs that yield to ordinary financial saves.

## 2. Long-history data model

The fixture generator must create relational records, not only flat rows:

- 1, 5, 10 and 15-year datasets with 150 sales/day as the stress model: 547,500 sale documents and 2,737,500 five-line items for 10 years before purchases, returns, payments, counts, ledger and projections.
- Skewed product distribution, high-volume customers/suppliers, Arabic names with equivalent normalized search keys, backdated documents, partial payments, returns and correction chains.
- Representative stock locations and one default vehicle; add a multi-location case only when Q-14 scope is approved.
- Encrypted DB, WAL, FULL sync, realistic indexes and device free-space headroom. Record DB, WAL and journal sizes before and after checkpoint.

## 3. Query plan and index map

| User shape | Read model / query | Required ordering/index | Bound |
|---|---|---|---|
| Product/party search | normalized prefix/name/code/phone, active first | `(activity_id, normalized_key, id)` | Return first page only; cancel stale searches |
| Sale product picker | selected price list + active unit + stock | price-list entry key, stock projection PK | Return first bounded page only |
| Operations history | selected document summary by date/type | `(activity_id, business_date DESC, id DESC)` | Keyset page, stable tie-breaker |
| Customer/supplier statement | party entries plus validated opening balance | `(party_id, business_date DESC, id DESC)` | Page visible entries; opening balance is a bounded aggregate/checkpoint |
| Product stock movement | product/location movements | `(product_id, location_id, business_date DESC, id DESC)` | Page visible rows; no all-history UI list |
| Current balance | projection row | projection primary key | O(1) read after DB ready |
| Monthly item report | monthly projection by month/product | `(activity_id, month, product_id)` | Bounded month query; long-range report is background |
| Exact document | stable document ID/operation ID | PK/unique operation index | One document plus selected lines |
| Count history | location/date/status | `(location_id, counted_at DESC, id DESC)` | Keyset page |

Use `EXPLAIN QUERY PLAN` tests to reject full scans for the first-page/search shapes. A new index requires evidence of a material query and a write/storage tradeoff review.

## 4. Projections and rebuilds

- Canonical documents, lines, movements, party entries, cash entries and journal lines are the source of truth.
- `inventory_balances`, `party_balances`, `cash_balances` and optional monthly item summaries are updated in the same transaction as the source rows.
- Each projection stores a source sequence/version. A repair command can rebuild from canonical rows in bounded chunks, compare totals/counts/checksums, and atomically replace the projection.
- Backdated corrections mark the earliest affected date/product/party scope for rebuild. The app does not silently report stale aggregates as final.
- A report never holds a write transaction open for its full duration. It reads a consistent snapshot or a checkpointed projection and reports the data version/time window.

## 5. Resource and concurrency plan

- Page sizes are explicit and bounded (initial proposal 20–50 visible rows; tune from frame and memory traces).
- Search debounce/cancellation belongs to the controller; it must not cancel a durable write. Old results remain visible with a loading state where useful.
- Only one high-cost background job runs per database activity initially. A save gets priority over export/report/backup; a job can be paused/cancelled without changing posted data.
- WAL growth is monitored. Long readers are avoided; maintenance checkpoints occur only under a safe maintenance boundary and never by copying only the main DB file.
- Memory measurements include app RSS/peak heap, DB/WAL size, page cache settings and concurrent workload. The Windows CLI `ProcessInfo.currentRss` is diagnostic only and is not an Android budget.

## 6. Acceptance targets and measurement protocol

Targets from the existing architecture/BR material, not achieved facts:

| Metric | Proposed target | Measurement definition |
|---|---:|---|
| Indexed search | P95 < 100 ms | User-visible result for first page, excluding intentional debounce; encrypted release DB |
| Ordinary 1–10 item save | P95 < 200 ms | Submit to durable commit acknowledgement, including transaction and projections |
| First statement/stock page | P95 < 200 ms | Tap to visible first page after DB ready |
| Dashboard | P95 < 500 ms | Projection reads after DB ready |
| Typical monthly report | P95 < 1 s | Bounded report result; export measured separately |
| Cold startup | P95 < 2 s | Process start to usable UI, excluding clearly labelled recovery/migration |
| Frames | 60 Hz goal | Profile frame timings; no visible stalls during typing/scrolling/save |

Protocol: agreed low-end 2 GB target (if support is approved) plus a mid-range Android device; release/profile APK; airplane mode; encrypted DB; warm and cold runs; 30+ samples per operation after warmup; report median/P95/max, failures, peak RSS, frame timings, CPU, DB/WAL size and free space. Repeat at 1/5/10/15-year fixtures and after a restore/migration. Keep actuals separate from targets.

## 7. Phase 3.2 evidence and Phase 3.3 scope

The earlier disposable flat-table foundation benchmark completed encrypted
10k/100k/1m-row runs on Windows. It is not repeated here. Phase 3.2 adds a
separate relational benchmark using the operation-receipt and multi-line
backend table/index shape:
`tool/relational_database_benchmark.dart --rows=10000` and
`--rows=100000`.

| Dataset | Exact relational rows | Insert + projection | Product picker P95 | Search P95 | History first P95 | History deep P95 | Party history P95 | Product movement P95 | DB/WAL before checkpoint | Host RSS |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 10k documents | 10,000 documents; 50,000 lines/events; 1,000 products; 100 parties; 1,000 stock balances; 100 party balances | 784.906 ms | 0.033 ms | 0.038 ms | 0.063 ms | 0.058 ms | 0.045 ms | 0.158 ms | 11,382,784 / 11,651,392 bytes | 257,069,056 bytes |
| 100k documents | 100,000 documents; 500,000 lines/events; 10,000 products; 1,000 parties; 10,000 stock balances; 10,000 party balances | 13,962.050 ms | 0.015 ms | 0.044 ms | 0.086 ms | 0.053 ms | 0.037 ms | 0.108 ms | 123,711,488 / 124,638,272 bytes | 256,630,784 bytes |
| 1m documents | 1,000,000 documents; 5,000,000 lines/events; 100,000 products; 10,000 parties; 100,000 stock balances; 10,000 party balances | 259,171.403 ms | 0.044 ms | 0.167 ms | 0.100 ms | 0.070 ms | 0.106 ms | 0.120 ms | 1,298,276,352 / 1,306,081,232 bytes | 18,305,024 bytes |

All query timings use 30 warm iterations after five warmups and report the
median/P95/max in the JSON emitted by the tool. The host was Windows; the
benchmark used WAL, `synchronous=FULL` and foreign keys. `PRAGMA cipher_version`
was unavailable in this raw sqlite3 run, so these relational numbers are not
encrypted-database evidence. The prior encrypted proof remains the only
encryption benchmark evidence.

Measured plans used the intended indexes: normalized product search used
`idx_catalog_products_search`; document first/deep keyset pages used
`idx_document_history_order`. The deep predicate is the SQLite row-value
comparison `(effective_at_epoch, posting_sequence, id) < (?, ?, ?)` and its
plan reported an indexed `SEARCH` range; the first page reported a bounded
index `SCAN`, not a table scan. Party history used
`idx_document_party_history`; product movement history used
`idx_purchase_price_product_order`; monthly summary used
`idx_document_summary_date_status`; balance reads used primary keys. The
current-price lookup used the product and one-row latest projection primary
keys. No full table scan appeared in these listed plans.

The 1m-document relational fixture completed on the same Windows host. The
10-year business stress fixture (547,500 sale documents and 2,737,500 lines,
plus purchases, returns, payments, ledger and projections) remains a future
measurement. These host measurements do not establish Android startup,
ABI/encryption packaging, memory budget, UI frame timing, or the BR P95 targets.
Those checks remain blocked by the documented Gradle TLS trust-chain issue and
absence of an attached Android device/emulator; see
`docs/FOUNDATION_VALIDATION_REPORT.md` and `docs/DEVELOPMENT_SETUP.md`.

Phase 3.3 adds bounded composite indexes for supplier document history,
product purchase lines, inventory movement history, supplier entries and cash
entries. Phase 3.4 adds customer document/entry history and sale-line indexes.
The purchase integration suite verifies the supplier-history index and
cash-balance primary-key plan; the sale suite verifies the customer cursor and
picker access paths. Command benchmarks are reported in the Phase 3.3 and
Phase 3.4 reports; they distinguish encrypted Windows command latency from
Android acceptance.

The actual relational encryption test is separate from these raw benchmark
timings: `AppDatabase.encryptedFile` passed Windows disposable-file checks for
sqlite3mc cipher state, WAL, `synchronous=FULL`, foreign keys, persistence and
wrong-key/plaintext rejection. The benchmark's `PRAGMA cipher_version` was
`unavailable`, so its query timings are not reported as encrypted timings.

Phase 3.4 adds the customer-entry composite cursor index, customer document
history index, sale-line/product index and selected-column sale picker,
statement and totals reads. The focused encrypted benchmark and query-plan
results are recorded in `docs/PHASE_3_4_SALES_COLLECTIONS_REPORT.md`; Android
release performance and TLS remain external blockers.

Phase 3.5 adds source-line return indexes, bounded source-document keyset
reads, aggregate prior-return lookups and return-aware inventory/journal
constraints. The encrypted host benchmark on 24 products and 38 return saves
measured purchase-return P50/P95/max **4.882/8.070/8.070 ms**, sale-return
P50/P95/max **5.261/6.452/6.452 ms**, and source-detail P50/P95/max
**0.638/3.622/3.622 ms**. The prior-return plan used
`idx_purchase_return_lines_source`; database/WAL sizes were **389,120 / 4,235,392
bytes** before checkpoint and **393,216 / 0 bytes** after. This is encrypted
Windows evidence only; Android encryption, TLS and release-device performance
remain blockers.

Phase 3.6.1 adds a reconciliation-line movement index and keeps the existing
location/quantity/product and document/line indexes. On an encrypted Windows
host using chacha20, a representative fixture of 40 products (20 positive
stock projections and 20 zero-stock catalog products), 30 mixed stock
adjustments (including 10 shortages and 10 surpluses) and 10 cash shortages
measured the following
P50/P95/max milliseconds:

| Operation | P50 | P95 | Max |
|---|---:|---:|---:|
| Positive stock page | 0.325 | 1.338 | 1.744 |
| Inline zero-stock search | 0.394 | 0.892 | 1.226 |
| Stock snapshot save | 2.189 | 6.836 | 17.046 |
| Stock adjustment confirmation | 3.749 | 7.953 | 8.421 |
| Cash adjustment save | 1.985 | 6.324 | 6.324 |
| Cash adjustment confirmation | 3.560 | 5.373 | 5.373 |

The positive-stock plan used `idx_stock_balances_location_quantity` and the
review plan used `idx_stock_reconciliation_lines_document`. The acquisition
cost batch plan searched `latest_product_purchase_prices` and joined the
source event; no historical movement scan was used. Database/WAL sizes were
**417,792 / 4,214,792 bytes** before checkpoint and **421,888 / 0 bytes**
after. Host RSS was **151,519,232 bytes**. Reconciliation history pagination
is not part of the Phase 3.6.1 contract and was not claimed or benchmarked.
These are encrypted Windows measurements only; Android encryption, TLS and
release-device performance remain blockers.

Phase 3.7 adds the daily financial summary primary-key range, product-profit
source indexes and expense date/category access paths. On an encrypted Windows
host using chacha20, a representative fixture of 20 products, 20 purchases,
35 sales and 20 expenses measured 30 warm samples after five warmups:

| Read | P95 |
|---|---:|
| Profit report from daily projection | 0.421 ms |
| Product profit page (20 rows) | 1.244 ms |
| Expense history page (20 rows) | 0.415 ms |

The profit-report plan used `financial_daily_summaries`' integer primary-key
range (`business_date>? AND business_date<?`). The encrypted file was 475,136
bytes after a WAL truncate and WAL was 0 bytes. The benchmark emitted cipher
`chacha20` and schema v9. These are Windows host measurements only; they do not
claim Android P95, RSS, startup or frame performance.

Phase 3.8 adds bounded correction dependency reads on the existing
`idx_inventory_movements_product_location` path, opening-scope uniqueness and
the signed report-adjustment projection. The encrypted Windows benchmark used
chacha20 with schema v9 and a representative fixture of 20 products, 20
purchases, 20 sales and 20 cancellations. Thirty warm preview samples and 20
durable cancellations measured:

| Operation | P95 |
|---|---:|
| Correction preview | 0.822 ms |
| Correction cancellation | 7.448 ms |

The dependency plan was `SEARCH inventory_movements USING COVERING INDEX
idx_inventory_movements_product_location (product_id=? AND location_id=? AND
id>?)`. The encrypted database was 565,248 bytes after WAL truncate and WAL
was 0 bytes; cipher was chacha20. These are host measurements only and do not
establish Android encryption, startup, memory or release-device performance.
Opening and correction writes remain single SQLite transactions with bounded
product/party/cash reads; no historical movement sum is used to initialize an
opening count or presentation contract.

## 8. Performance regression gates

- Every vertical slice adds query-plan tests for its visible read shapes and a transaction timing sample.
- A projection rebuild must match canonical totals and complete within a bounded maintenance budget on the largest fixture.
- No release claim is made if a financial save is faster only because durability, encryption, validation or error handling was removed.
- A failed/slow report must not block sale/collection saves or cause an unbounded spinner; the UI states what is pending and preserves drafts.
