# Phase 3.3 accounting, costing and purchase report

**Role:** Backend Engineering Agent only
**Branch:** `codex/foundation-finalization`
**Scope:** production purchase posting, exact MWA foundation, supplier settlement, explicit cash funding, schema v3 migration, projections, query plans and backend tests. No UI or Phase 3.4 work.

## Approved scope and remaining gates

The owner approval recorded in `docs/BUSINESS_DECISIONS.md` selects trader-owned
inventory (Q-01), perpetual moving weighted average costing (Q-05), actual
paid-amount payment derivation, explicit owner-capital/borrowing cash funding,
negative cash/stock rejection, ordinary supplier settlement and explicit
supplier advances. Q-02 exceptional remittance, Q-03 returns, Q-04 later
rebates, Q-06 shortages, Q-07 expenses, Q-09 tax, Q-11 party opening
directions, licensing and Android/release decisions remain gated. Sales,
collections, returns, rebates, reports, reconciliation and backup UI were not
started.

## Implemented behavior

- Added schema v3 canonical `financial_documents` and immutable
  `purchase_lines`, `inventory_movements`, `supplier_entries`, `cash_entries`,
  `journal_entries`/`journal_lines`, `cash_balances`, and the operation receipt
  result-document link.
- Fixed multi-line purchase identity: `source_operation_id` is not unique;
  each event/line has a unique source-line identity and each document enforces
  `(document_id, line_number)`. Repeated products and different units remain
  separate facts.
- Purchase posting validates active supplier/product/unit/location, exact
  conversion, positive commercial price, bounded quantities, fixed or
  percentage invoice discount, paid amount and cash availability inside one
  transaction. Default active location is resolved automatically.
- Bonus quantity enters stock but does not dilute the latest commercial unit
  price. Paid net acquisition cost is distributed over paid plus bonus base
  quantity. Original unit, conversion, quantity, bonus, price, gross,
  discount and net values are immutable snapshots.
- Latest actual purchase price remains separate from carrying value and net
  acquisition cost. Ordering is effective time, posting sequence and stable
  event ID; a gift-only event cannot replace it.
- `MwaCostPool` uses exact quantity/value, BigInt intermediate arithmetic,
  floor allocation for partial issues and full residual consumption at final
  depletion. No sale command is wired in this phase.
- Purchase journals balance inventory against supplier payable and immediate
  settlement/cash. Supplier payment reduces payable first and records excess
  as a separate supplier advance. Cash funding is classified as owner capital
  or borrowing; no fictitious revenue/expense is created.
- Retried identical operation IDs return the original document; a changed
  semantic payload conflicts. Failed validation/cash checks leave no receipt,
  document, price event, movement, journal or projection effect.

## Changed files

Production code: `lib/data/database/app_database.dart` and generated Drift
code, `lib/business/pricing/moving_weighted_average.dart`,
`lib/data/repositories/purchase_posting_contracts.dart`,
`lib/data/repositories/purchase_posting_repository.dart`, the typed failures,
and the existing read repository/contract for supplier advances and shared
latest-price projection refresh.

Tests: exact MWA tests, real SQLite purchase/payment/funding integration tests,
schema migration regression updates, query-plan assertions and the encrypted
host benchmark.

Documentation: decision register, accounting engine, database design,
performance plan, roadmap, project context, system architecture and this
report. Product simplicity remains mandatory in `AGENTS.md` and the relevant
project skills; no UI files were modified.

## Migration and safety evidence

`AppDatabase.schemaVersion` is now 3. The v2→v3 migration adds the receipt
result link and supplier-advance projection column, creates the new canonical
tables/indexes, and safely creates optional v1 legacy projection tables when
they were absent. The existing v1 fixture migration still preserves historical
purchase-price facts. The encrypted relational test opened the actual
sqlite3mc database with `chacha20`, WAL, `synchronous=FULL` and foreign keys,
and rejected plaintext and wrong-key opens.

## Query and performance evidence

The real SQLite tests verify the supplier document-history query uses
`idx_financial_documents_supplier_history` and the current cash read uses the
cash-balance primary key. The queries are bounded and keyset-compatible; no
history sum is needed for current balances.

Final encrypted Windows benchmark, same schema/path as production factory:

| Dataset | Samples | P50 | P95 | Max | DB/WAL before checkpoint | DB/WAL after checkpoint | RSS |
|---|---:|---:|---:|---:|---:|---:|---:|
| 35 posted purchases, 5 lines each, 20 products, 1 supplier; 5 warmups | 30 | 11.202 ms | 14.108 ms | 14.768 ms | 278,528 / 4,144,752 bytes | 303,104 / 0 bytes | 147,529,728 bytes |

The benchmark measures repository command latency including validation,
projection writes and durable encrypted commits. It is Windows host evidence,
not Android acceptance. The BR target remains ordinary purchase save P95 under
200 ms on agreed release/profile Android hardware; Android device, ABI,
profile/RSS/startup and TLS trust-chain verification are still blocked.

## Verification status

Passed: `dart format` (10 owned Dart files), `dart run build_runner build`,
targeted `dart analyze` (clean), targeted MWA/posting/migration/encryption
tests, query-plan checks, full `flutter test` (39 tests passed), and
`git diff --check`. The full suite also reran the encrypted benchmark and
emitted the final values in the table above.

`flutter analyze` exited 1 with 20 pre-existing Flutter/Material deprecation
infos only; no new analyzer errors or suppressions were added. Android
integration was attempted with `flutter test integration_test/app_smoke_test.dart`
and is blocked: no supported Android device/emulator is connected; Windows,
Chrome and Edge are unsupported targets for this project. TLS trust-chain and
Android native/ABI/release verification remain external blockers.
