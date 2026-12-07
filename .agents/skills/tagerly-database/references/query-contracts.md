# Query design checklist

Adapt names to current schema. These are patterns, not instructions to rename or add duplicate tables.

| Use case | Access contract | Candidate index |
|---|---|---|
| Product detail/current price | by product + selected unit context | product/price projection key |
| Inventory balance | product and location | unique(location_id, product_id) or reverse according to access |
| Product movement | equality on product/location, date range, ordered cursor | (product_id, location_id, effective_at_epoch, posting_sequence, id) |
| Party statement | party + date range + cursor | (party_id, effective_at_epoch, posting_sequence, id) |
| Transaction history | optional type/party, date, descending cursor | (effective_at_epoch, posting_sequence, id); additional selective prefixes if needed |
| Invoice details | header ID + line order | unique(document_id, line_number) |
| Price history | product + relevant unit + valid source, date/order | (product_id, unit_id, effective_at_epoch, posting_sequence, id) where justified |
| Idempotency | lookup operation ID and compare canonical payload | unique operation ID on operation/header |

Use stable unique non-null ordering tuple. Example for descending history:
```sql
WHERE party_id = ?
  AND (effective_at_epoch, posting_sequence, id) < (?, ?, ?)
ORDER BY effective_at_epoch DESC, posting_sequence DESC, id DESC
LIMIT ?
```
First page omits cursor; use page size + 1 or equivalent `hasMore`, return cursor from last displayed row, validate cursor belongs to filters/order. Compare row-value and OR forms with `EXPLAIN QUERY PLAN` and real measurements. Define refresh/snapshot semantics under new inserts and reversals. No full-table count on every page; exact counts only when needed and measured.

Normalize Arabic search keys separately from original display text; preserve identity and exact codes. Test Arabic digits, hamza/diacritics policy, phone and code, duplicates, literal wildcard escapes. Prefer indexed exact/prefix lookup for frequent searches. Substring/FTS only if needed and verified with the encrypted native build. Use deterministic ranking and cursor for full search; cap quick-picker results with clear refine/browse affordance. Do not falsely claim index usage for leading wildcard LIKE.

Inspect `EXPLAIN QUERY PLAN` with real cardinality and skew. Investigate hot full scans, temp sort, correlated loops and deep page slope; do not assert brittle exact plan text across SQLite releases. Measure read and write amplification, file/WAL sizes, cold/warm, and update stats outside the save path if justified. A sequential report scan may be appropriate; large report work should not block interactive posting unnecessarily.

Projection rebuild must be deterministic from canonical facts; compare rebuilt values to stored values including rounding. Avoid duplicating totals with independent write paths. No per-screen database instance, unbounded `.get()`/watch query, or runtime dynamic SQL identifiers from user input.

References: [SQLite query planner](https://www.sqlite.org/queryplanner.html), [row values](https://www.sqlite.org/rowvalue.html), [Drift isolates](https://drift.simonbinder.eu/isolates/), [Drift migrations](https://drift.simonbinder.eu/migrations/).
