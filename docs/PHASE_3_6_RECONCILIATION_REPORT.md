# Phase 3.6.1 stock and cash reconciliation report

**Status:** Completed locally on 7 December 2026 from Phase 3.6 commit
`2186e0a`. **Role:** Backend Engineering only. No UI screens, widgets,
navigation or design-system files were modified.

## Implemented

- Preserved the Phase 3.6 single-screen read contracts: positive stock only
  on initial load, bounded inline search for zero-stock products, actual-only
  input, blank distinct from explicit zero, automatic variance/status values,
  and simple `canConfirm`/blocked-reason fields. Internal costs, journal roles
  and posting IDs remain outside presentation-facing contracts.
- Added schema v7 links and snapshots for valuation source/cost, adjustment
  document, movement and journal references. Inventory movements now support a
  reconciliation line identity and dedicated indexed lookup; journal checks
  accept only the four new internal variance roles.
- Stock shortages post atomically at the immutable count-time MWA carrying
  value to `stock_shortage_expense`/`inventory`. Surpluses use the latest
  documented commercial acquisition cost, including purchase net-cost and
  bonus/discount allocation, with latest valid commercial base-unit purchase
  price fallback. Gift-only events are excluded; missing cost fails closed.
- Cash shortages and surpluses post only the counted difference through
  dedicated cash variance entries/accounts. They do not create sale,
  collection, customer, supplier or employee effects.
- Confirmation is all-or-nothing, transactionally idempotent and stale-safe.
  Repeated identical confirmation returns the original result; a conflicting
  payload raises the typed idempotency failure. Adjustment documents and
  links preserve the immutable reconciliation snapshot and posting audit.

## Verification evidence

- `dart run build_runner build`: passed; only the existing Drift duplicate
  reference-name warnings were emitted. Generated Drift output was not edited
  manually.
- Focused reconciliation/database Dart analysis: passed with no issues.
- `flutter test`: passed, **62 tests**.
- Targeted reconciliation regression, migration/encryption, Phase 3.4/3.5
  regression benchmarks and the Phase 3.6.1 encrypted benchmark: passed.
- `flutter analyze`: completed with the repository's existing 20
  `deprecated_member_use` info findings and exit code 1; no Phase 3.6.1
  finding was suppressed.
- Android integration/device, release APK, native encrypted ABI and Android
  performance evidence remain unavailable on this Windows host. TLS and
  release acceptance remain blockers; no plaintext or TLS bypass was added.

### Encrypted benchmark

Fixture: 40 products, 20 positive stock projections, 20 zero-stock catalog
products, 30 mixed stock adjustments (including 10 shortages and 10 surpluses),
and 10 cash shortages. SQLite3MultipleCiphers used `chacha20`, WAL and
`synchronous=FULL`
on Windows; 5 warmup reads preceded 30 measured stock iterations.

| Operation | P50 ms | P95 ms | Max ms |
|---|---:|---:|---:|
| Positive stock page | 0.325 | 1.338 | 1.744 |
| Inline zero-stock search | 0.394 | 0.892 | 1.226 |
| Stock snapshot save | 2.189 | 6.836 | 17.046 |
| Stock adjustment confirmation | 3.749 | 7.953 | 8.421 |
| Cash adjustment save | 1.985 | 6.324 | 6.324 |
| Cash adjustment confirmation | 3.560 | 5.373 | 5.373 |

The positive-stock plan used `idx_stock_balances_location_quantity`, the
reconciliation review plan used `idx_stock_reconciliation_lines_document`,
and acquisition-cost lookup used the latest-price projection plus source-event
join. No historical stock-movement scan was used. Database/WAL sizes were
417,792 / 4,214,792 bytes before checkpoint and 421,888 / 0 bytes after;
host RSS was 151,519,232 bytes. These are Windows measurements, not Android
performance claims. Reconciliation-history pagination is not part of the
Phase 3.6.1 contract and was not benchmarked.

## Remaining gates and decisions

- Unsupported surplus valuation remains fail-closed. No manual or zero-cost
  substitute is accepted.
- Exceptional shortage responsibility/person-liability treatment, later
  rebates, corrections, tax, opening-balance offsets, damaged/exceptional
  returns and full reporting remain outside this slice.
- Android encrypted database/device performance, native ABI packaging, TLS,
  backup/restore and commercial release acceptance remain blockers.
- Phase 3.7 was not started.
