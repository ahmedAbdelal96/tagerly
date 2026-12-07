# Benchmark evidence template

- Commit / dirty status / tool command:
- Target / device model / OS / CPU / RAM / storage free:
- Flutter/Dart/SQLite versions, mode, encryption/cipher, WAL, synchronous, FK:
- Fixture generation seed, counts per table, data distribution, date range:
- Warmups, sample count, cache state, concurrency and timing boundary:

| Operation | Dataset | Target | Median | P95 | Max | Errors | Notes |
|---|---|---|---|---|---|---|---|
| Cold startup | | | | | | | |
| Product search | | | | | | | |
| Invoice atomic save | | | | | | | |
| First/deep page | | | | | | | |
| Monthly report | | | | | | | |

Record query plans, DB/WAL bytes, migration time, peak and steady RSS, frame build/raster timings, dropped frames, concurrent save behavior. Compare same environment/baseline. Distinguish passed target, regression, unmeasured, blocked. No synthetic CLI number as Android release evidence. Include artifacts/log paths without secrets or personal data.
