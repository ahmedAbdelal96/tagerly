# Phase 3.5 returns and corrections report

**Date:** 7 December 2026
**Role:** Backend Engineering Agent
**Base:** Phase 3.4 commit `4ba3085`
**Scope:** Backend only; no Flutter screens, routes, design-system or Stitch files changed.

## Delivered

- Added schema v5 with native `purchase_return` and `sale_return` documents,
  immutable return-line snapshots, source-document links, return-aware inventory
  movements and the `sales_returns` journal role.
- Added `ReturnPostingRepository` and simple command/result contracts. Return
  inputs contain source line IDs and quantities only; original unit price,
  discount, net amount, unit conversion and historical cost are resolved from
  canonical source rows.
- Purchase and sales returns support multiple lines, repeated products, full
  and partial cumulative quantities, exact fixed-point conversions, idempotent
  operation receipts, atomic stock/party/cash/journal projections and bounded
  stale-preview checks.
- Supplier reward goods remain ordinary purchase lines with free/bonus
  quantities. No incentive or rebate subsystem was added.
- Added bounded source search/detail and return-all candidate read contracts;
  source ambiguity is surfaced instead of silently choosing a source.
- Sales totals now reverse sale-return revenue, cash refunds and historical
  COGS without rewriting the original sale.
- Corrections are deliberately fail-closed. No posted history is mutated until
  dependency, backdating, damaged-goods and variance policies are approved.

## Financial safeguards

- Supplier returns issue current stock through exact MWA and reject a nonzero
  settlement-versus-carrying difference (`supplier_return_value_difference`).
- Customer returns reverse the immutable sale-line COGS allocation; account
  credit reduces receivable first and then creates customer credit. Cash refund
  requires a fully paid identified sale and sufficient cash.
- Over-return, duplicate source lines, wrong party, missing source, unavailable
  unit/location, stale preview, idempotency conflict and negative projection
  paths fail before or within the owning transaction.
- Latest actual purchase price is not changed by a return.

## Verification evidence

- Targeted return and migration tests: **all passed**.
- Encrypted benchmark: sqlite3mc `chacha20`, WAL and `synchronous=FULL`; 24
  products, 24 purchase sources, 24 sale sources and 38 return saves.
  Purchase-return latency P50/P95/max: **4.882/8.070/8.070 ms**. Sale-return
  latency: **5.261/6.452/6.452 ms**. Source-detail read latency:
  **0.638/3.622/3.622 ms**.
- Return aggregation plan used
  `idx_purchase_return_lines_source`. Encrypted DB/WAL bytes were
  **389,120 / 4,235,392** before checkpoint and **393,216 / 0** after;
  measured RSS was **151,875,584 bytes** on Windows.
- Migration test verifies the v1 chain reaches schema v5 without losing price
  history. Existing purchase and sales/collection tests remained passing.
- Full `flutter analyze` retains the repository's existing Flutter/Material
  deprecation infos; no analyzer errors are suppressed. Android integration,
  Android encryption/release-device performance and TLS trust-chain checks are
  still unavailable blockers, not bypassed.

## Remaining decisions and blockers

- Q-03 supplier settlement/carrying variance classification remains gated;
  nonzero differences are rejected rather than silently posted.
- Damaged/non-resalable customer goods, later rebates, opening-balance offsets,
  tax, shortage treatment, licensing/release policy and correction/backdating
  dependency policy remain unresolved where recorded.
- No Android device/emulator was available for integration or encrypted
  release-device verification; the existing TLS/Gradle trust-chain blocker is
  unchanged.
