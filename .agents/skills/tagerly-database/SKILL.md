---
name: tagerly-database
description: "Use when editing Tagerly Drift or SQLite schema, DAOs, repositories, indexes, read models, projections, search, pagination, constraints or database queries."
---

# Database and query engineering

Read `docs/DATABASE_DESIGN.md`, `docs/DATABASE_PERFORMANCE.md`, `docs/BUSINESS_DECISIONS.md` and the current schema/DAOs/tests. Do not introduce a conflicting second schema. Review PR #2 findings where still relevant. For concrete index/query patterns read `references/query-contracts.md`.

1. Inventory the hot read/write paths and actual access patterns before adding tables or indexes. Specify columns, units, cardinality, filter/order, limit, expected result and historical semantics. Keep source facts normalized; use derived projections only for demonstrated hot paths.
2. Stable IDs and operation identity; explicit FKs, uniqueness, CHECK constraints and nullability. Parent operation unique at header, line unique by source line ID or operation+line, not operation alone. Enforce positive conversion factors, bounded integer values and valid state transitions at correct boundary. Do not cascade-delete posted history. Index child FKs when access/deletion checks warrant.
3. Preserve effective business time, posting order and stable tie-breaker; document time units/timezone and numbering. Store historical snapshots of price, unit/conversion, quantity and cost as needed. Never join to today's product price to compute historical profit. Define how reversals and backdated operations affect projections per approved policies.
4. Use canonical immutable history with same-transaction rebuildable balances and latest-purchase-price projection. Recompute from remaining valid source facts when reversing; distinguish paid commercial unit price from effective cost after bonuses/discounts. Preserve original unit plus conversion; never replace piece price with carton price or zero gift price. Update only after posting succeeds, not drafts or failed writes.
5. One managed Drift lifecycle; native background execution for production, memory DB only for tests. Enable FK on each relevant connection, validated encryption, WAL and FULL durability. No plaintext fallback. All document, stock, account, cash, cost and projection writes belong to one transaction; avoid network or long export inside it. Check mutable preconditions within transaction. Use bound parameters, explicit projections and batch operations where measured helpful; no SQL string interpolation of user input.
6. For schema changes use versioned Drift migrations, generated schema exports and tests; never destructively recreate on failure. Keep generated sources in sync via project generator. Coordinate with data-safety skill for migration/restore.
7. Add or change indexes only with representative plans and benchmarks; verify cursor predicates match order. Avoid redundant prefix indexes unless justified, N+1 and deep OFFSET, but do not ban useful joins or legitimate analytical scans. Keep results bounded; streams observe only required rows. Distinguish quick picker and browsable full search.

## Gate
Real SQLite tests (not only mocks) for constraints, multi-line purchases, rollback, duplicate/conflicting operation IDs, projection rebuild, corrections, units/bonus/backdating as applicable, stable pagination, search, migrations and encryption. Benchmark actual relational encrypted schema; report platform and limits honestly. Read `$tagerly-performance` for measurement and `$tagerly-data-safety` for persistence.
