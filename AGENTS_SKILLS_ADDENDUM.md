# Skills routing and engineering gates — merge into existing AGENTS.md

Do not replace existing AGENTS.md. Merge this section once; preserve all business decisions, architecture, release restrictions and history. Resolve any stale phase wording only with owner-approved current scope.

## Project skills and task discipline
- At task start, inspect current branch/status and declare responsible role: Backend, UI/UX, Integration, QA or Release. Follow the authorized phase. Backend and UI agents work sequentially; no UI implementation during backend phase. Do not start future phases implicitly.
- Apply `tagerly-engineering` to all code changes; `tagerly-testing` and `tagerly-delivery` to all implementation handoffs. Load relevant additional skills, not every file indiscriminately:
  - Flutter components/theme/navigation/presentation: `tagerly-flutter-ui`.
  - Mobile workflows/Arabic copy/accessibility: `tagerly-mobile-ux`.
  - Drift/SQLite schema/queries/repositories: `tagerly-database`.
  - Financial and inventory rules: `tagerly-business-engine`.
  - Performance or large-data paths: `tagerly-performance`.
  - Encryption/licensing/backup/migration/update: `tagerly-data-safety`.
- Skills live in `.agents/skills/<name>/SKILL.md`. If automatic discovery fails, read the relevant file directly. Explicit skill invocation never overrides phase/owner approval or confirmed business rules. Use the latest authoritative project docs, not examples in skills, to decide business policy.
- Maintain Effective Dart naming, meaningful English contract comments, centralized Arabic localization and design tokens, reusable components and a simple acyclic modular architecture. Do not create duplicate abstractions or change unrelated files.
- Database history and exact arithmetic are non-negotiable. Latest purchase price is separate from carrying/COGS; one save is one atomic transaction; queries are bounded and tested. Report actual tests and measured performance, not assumed pass. No TLS bypass, destructive Git action, plaintext fallback or silent data loss.
- Skills are guidance, not automatic enforcement. Use the existing analyzer, tests, diff review and applicable quality gates; strengthen them in the authorized implementation slice rather than claiming enforcement from documentation alone.
