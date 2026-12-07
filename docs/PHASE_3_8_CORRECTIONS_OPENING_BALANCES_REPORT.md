# Phase 3.8 — Corrections and Opening Balances Report

**Status:** Backend implementation complete locally; focused verification passed.
**Baseline:** `a0d0fa4` (Phase 3.7). **Schema:** v9. **Role:** Backend only.

## Implemented

- Added schema v9 opening facts for cash, stock and customer/supplier balances.
- Added independent duplicate scope guards for each cashbox, product/location
  and party. Opening stock stores exact entered unit/conversion, quantity and
  trustworthy acquisition value; it does not create purchase price events.
- Added typed opening commands/results with simple practical inputs. Zero
  opening cash is an explicit no-op; negative cash, missing cost, invalid unit
  conversion and invalid party direction fail closed.
- Added typed correction preview, cancellation and replacement contracts for
  purchases, sales, customer collections, supplier payments and expenses.
  Opening balances support safe cancellation. Original documents and facts are
  never edited or deleted.
- A correction writes a linked `return_correction` document, exact stock/cash/
  party/journal reversals, purchase-price reversals where applicable, one
  correction record and a signed report adjustment in one transaction.
  Replacement reversal and repost are atomic and use the existing production
  posting repositories.
- Corrections fail closed for later affected stock/account activity, linked
  returns, unsafe balances, duplicate corrections, unsupported funding/
  withdrawal/return/reconciliation documents and cross-period requests.

## Financial evidence

The Phase 3.8 fixture verified the approved opening example: 10,000 opening
cash, 100 units at 40, customer receivable 1,500 and supplier payable 800
produce 4,000 inventory, no trading profit and no purchase-price event. A later
cash sale of 20 units at 60 preserves the opening balances and produces the
expected 3,200 inventory, 800 COGS and 400 gross profit.

The replacement fixture verified 10,000 funding, a 100-unit purchase at 40 and
a 20-unit sale at 60 corrected to 10 units: ending cash **6,600**, stock **90**,
carrying value **3,600**, sales **600**, COGS **400** and profit **200**. The
original sale remains readable and linked to its reversal and replacement.

## Tests and quality gates

- `dart run build_runner build` — passed; generated Drift output was not edited
  manually.
- Targeted analysis of all new repositories/contracts and report projection —
  passed.
- `flutter test test/database/phase_3_8_opening_correction_test.dart` — **3
  passed**.
- `flutter test test/database/phase_3_8_corrections_benchmark_test.dart` —
  **1 passed**.
- Full `flutter test` — **67 passed**.
- Existing migration/regression suites — passed, including v1 migration to
  schema v9, encrypted relational checks, purchases, sales, returns,
  reconciliation, reports and widget regressions.

## Encrypted benchmark and plans

On the Windows host, using the actual encrypted relational database (`chacha20`,
schema v9), the fixture contained 20 products, 20 purchases, 20 sales and 20
cancellations. Thirty warm previews and 20 cancellations measured:

| Operation | P95 |
|---|---:|
| Correction preview | 0.822 ms |
| Correction cancellation | 7.448 ms |

The dependency plan used the covering composite index
`idx_inventory_movements_product_location (product_id, location_id, id)`.
The database was 565,248 bytes after WAL checkpoint and WAL was 0 bytes.
Opening and correction writes use bounded projection reads and one transaction;
they do not sum historical movements to initialize a balance.

## Limitations and blockers

- Android encrypted release-device benchmarks, APK/ABI/update-over-install
  tests and startup/frame/RSS evidence remain unavailable.
- TLS trust-chain/CA installation remains an external blocker; no TLS bypass
  was introduced.
- Later supplier rebates, tax/e-invoicing, exceptional supplier-return value
  variance, damaged-goods treatment, person liability and unsupported
  correction types remain gated.
- Cross-period/backdated correction policy is conservatively rejected until a
  separate owner decision. No arbitrary MWA replay is attempted.
- No UI files, screens, navigation or Stitch references were modified.
