# Phase 3.1 UI density and operational UX correction

Status: implemented on `feat/ui-fidelity`; visual approval remains a separate review gate.

The correction keeps the existing connected production experience and applies compact mobile rules to home, sale, purchase, operations, accounts, returns, reconciliation and reports. Home quick actions adapt between three columns at normal text scale and two columns when the viewport or text scale requires it. Editors use one product-search control, compact line groups and a three-value sticky summary. Empty and review states now stay actionable without decorative hero cards.

Operational reads remain bounded: operations search invoice/party references and date ranges in the repository query, accounts apply kind/balance filters in SQL, and return-source search is no longer limited to the already loaded page. Reconciliation can add an active catalog item with zero stock while preserving blank-versus-zero input and requires explicit confirmation after the review snapshot.

Evidence:

- `artifacts/visual_qa/compact-v3/home/` contains real Home captures at 320, 360, 390 and 430 logical pixels.
- `artifacts/visual_qa/compact-v3/{sale,purchase,operations,returns}/` contains the updated 390px production captures; the existing phase goldens remain the comparison baseline.
- `test/database/backend_read_repository_test.dart` covers repository-level history search/date filtering and account balance filtering.
- The focused widget and repository tests pass after golden regeneration. Full-suite encrypted benchmark runs remain subject to the existing Windows file-lock timeout when run concurrently with the visual suite.

No production mock records, new financial rules or database schema changes were introduced.
