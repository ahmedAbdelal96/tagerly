# Tagerly agent rules

These rules apply to all future work in this repository. This file is persistent guidance, not an implementation plan.

## Authority and scope

- The current product is Tagerly / تاجرلي, an Arabic-first, offline Android sales, inventory and accounts app for one phone. Windows, sync, cloud, multi-user and multi-branch work are future considerations only.
- Read `docs/PROJECT_CONTEXT.md` first, then the requirement documents it identifies. `docs/BUSINESS_REQUIREMENTS.md` is the business source of truth; `docs/FLUTTER_ARCHITECTURE_AND_REUSE.md` is the proposed engineering contract; `docs/DESIGN_SYSTEM.md`, `docs/USER_FLOWS.md` and `docs/UX_SCREEN_SPECIFICATIONS.md` describe the proposed UX.
- Resolve conflicts in this order: data and financial integrity, confirmed business requirements, simple real-world workflow, measured performance, optional features, then visual references.
- `design/stitch/` is advisory visual material only. Do not copy HTML/Tailwind, repair its routes, treat static values as live behavior, or infer financial policy from a mockup. The Stitch Q labels do not override the BR Q IDs.
- Preserve open BR Q/BD decisions. Never silently turn an assumption into a financial rule. If a decision affects only one slice, gate that slice rather than stopping unrelated foundation work.
- During Phase 2, use `docs/BUSINESS_DECISIONS.md`, `BUSINESS_RULES.md`, `ACCOUNTING_ENGINE.md`, `DATABASE_DESIGN.md`, `DATABASE_PERFORMANCE.md`, `SECURITY_AND_LICENSING.md`, `BACKUP_AND_MIGRATION.md` and `IMPLEMENTATION_ROADMAP.md` as cross-referenced engineering documents; `BUSINESS_REQUIREMENTS.md` remains the business source of truth.

## Phase and change discipline

- Phase 1 foundation validation is complete and Phase 2 is documentation/engineering-design only until the owner approves an affected implementation slice. Do not add live financial workflows, final production schema/migrations, dependencies, or UI features during Phase 2.
- Before changing a document, preserve confirmed requirements and record the reason and affected IDs. Keep one authoritative location for each rule; cross-reference instead of duplicating long policy text.
- Do not create empty module trees or speculative abstractions. Add a package only for a documented need, with compatibility and license evidence.
- Never delete posted business data or rewrite Git history. Treat existing user changes as owned by the user.

## Architecture and dependency direction

- Use a feature-first modular Flutter monolith: `app`, `core`, `design_system`, `l10n`, `data`, `business`, `features`, and `services`. Grow the tree only as code requires it.
- Keep dependencies flowing inward: app composition → features/controllers → business commands or read repositories → data repositories/DAOs → Drift/SQLite. `design_system` depends on Flutter/theme primitives only; it never imports features, business, repositories or SQL.
- Use Riverpod for dependency composition and focused UI state, one centralized GoRouter registry, and one managed Drift database lifetime. Do not add Bloc/GetX/Provider, a second ORM, a service locator, an event bus, a backend, generic base repositories, giant base screens, or use-case classes for trivial queries.
- Screens do not access DAOs, generated Drift rows, platform plugins or financial formulas. Project data into UI read models where that protects boundaries. Business code is pure Dart where possible and has no `BuildContext`, widgets or localized strings.
- One business command owns one durable transaction and all related writes. DAOs used by it participate in the same transaction/connection; repositories must not commit parts independently.

## UX and reusable design system

- Arabic RTL is the first experience. Use generated ARB localization, `EdgeInsetsDirectional`/directional alignment, bidi-safe codes and phone numbers, and short Egyptian-friendly operational copy. Never put user-facing strings in business services.
- Use Material 3 with centralized tokens and theme extensions where needed: primary `#175CD3`, light surfaces, 4/8/12/16/20/24/32 spacing, 8/12/16 radii, 48dp minimum touch targets, and a 52dp primary CTA. Bundle a locally licensed Cairo font only after license verification; no remote fonts/assets in core workflows.
- Reuse real components: app shell, buttons, fields, money/quantity inputs, pickers, invoice lines/summary, ledger/count rows, paged lists, empty/loading/error states and feedback. Prefer native Material widgets and callbacks over wrappers around every primitive.
- Keep editors focused and one-handed: direct quantity entry, visible defaults, optional fields collapsed, keyboard-safe sticky save, draft preservation, no routine confirmation and no fake success. Status always has text and an icon, never color alone. Test 320/360/412 logical pixels and up to 200% text scale.
- Do not make a universal mega-form with sale/purchase/return flags. Share identical behavior; keep legitimate business differences explicit in the owning feature.
- Phase 3 mobile density contract: use 12–16dp screen gutters, 6–8dp control gaps, 10–12dp row/card padding, 48dp minimum touch targets, 48–56dp app bars, 56–64dp standard rows and 56–72dp product rows. Prefer compact lazy lists over oversized standalone cards; preserve readable Arabic wrapping at 320/360/412dp and 200% text scale.
- Phase 3.1 UI correction evidence lives under `artifacts/visual_qa/compact-v3/`; keep production screens backed by real bounded reads, DB-level filters/keyset paging, compact empty/review states, and explicit reconciliation confirmation.
- Phase 3.2 density evidence lives flat under `artifacts/visual_qa/compact-v4/` (no per-screen subfolders); keep grouped invoice lines, complete sticky footer label/value pairs, one operations filter row, and adaptive Home quick actions backed by the existing real reads and posting contracts.
- Final targeted UI corrections keep the balance card on explicit on-dark foreground tokens, invoice lines on a shared equal-width numeric grid with product/remove and total cells, and sticky footer metrics keyed and asserted with rendered values. Fresh viewport evidence belongs under `artifacts/visual_qa/final-corrections/`.

## UI reference and visual-fidelity rules

- Before implementing or materially refining a UI screen, locate its corresponding Stitch reference in `design/stitch/`, inspect the HTML and any committed reference screenshot, and record the mapping in `docs/SCREEN_MAPPING.md`. If a screenshot is missing, do not invent one or claim pixel fidelity.
- Reuse the approved Flutter design-system tokens and components after inspecting their current implementation and showcase states. Do not copy Stitch HTML/Tailwind, network font links, static mock values or visual-only routes into production Flutter code.
- Validate rendered Flutter output against the reference viewport with screenshot comparison before claiming visual fidelity. Check Arabic RTL order, 320/360/412dp widths, 200% text scale, keyboard-safe actions, long values, loading/empty/error/pending states and accessible touch targets.
- Preserve approved business logic, licensed session boundaries, read models, posting contracts, retry/idempotency behavior and localized copy while making visual changes. UI refinement must not introduce mock production data or alter financial rules.
- Run the relevant functional/widget tests for the screen and report visual inspection, widget evidence and Android/device evidence separately. Do not weaken tests to accommodate a visual change.
- Do not independently redesign a Stitch-referenced screen. If the reference conflicts with confirmed requirements, accessibility, performance or the approved design-system document, resolve the conflict using the repository authority order and document the affected S/UF/BR IDs.

## Product simplicity acceptance criterion

- Tagerly is for ordinary traders and field sales representatives, not professional accountants. Product simplicity is mandatory acceptance criteria for every feature, not an optional visual preference.
- Prioritize minimum taps, minimum typing, automatic calculations, sensible defaults, clear natural Egyptian Arabic and independent use without training or external explanation.
- Keep advanced accounting, valuation, costing and financial movement details internal. Presentation-facing contracts expose only practical, task-oriented values; never require a user to understand accounting terminology or choose a value the system already knows or can calculate.
- Show one practical latest valid commercial purchase price where a purchase price is needed. Calculate inventory valuation, weighted-average/FIFO policy, historical COGS and financial movements automatically under the approved internal rules.
- Common operations stay straightforward. Advanced options appear only when necessary for a real exception or corrective workflow. This criterion must be reviewed alongside financial correctness, accessibility and performance.

## Financial and data invariants

- Store money as integer minor units. Store quantities and unit costs using an explicit fixed-point/exact representation with checked bounds and documented rounding/allocation. Never use `double` as financial truth.
- A sale, purchase, collection, supplier payment, return, expense or approved correction is one user save with atomic document, lines, stock movement, party balance, cash, ledger and affected projections. No manual posting, hidden stock receipt, duplicate effect or partial success.
- Maintain canonical immutable documents/ledger history plus rebuildable balance and report projections in the same transaction. Enforce foreign keys, unique document/operation keys, stable IDs, historical prices/costs and audit links. Resolve retry or unknown-result saves by operation ID before allowing a retry.
- A count stores an immutable expected/actual snapshot; blank is not zero. Saving a count does not silently adjust stock or cash. Adjustments are explicit, stale snapshots are detected, and the original count remains linked. Corrections reverse/link history rather than deleting it.
- V1 ownership is owner-confirmed: goods bought from suppliers are owned by the trader and sold for the trader's account; consignment, commission and company-owned-stock engines are out of scope. Do not invent costing, supplier discount, return valuation, advance, negative-cash or tax behavior. Phase 3.6.1 owner-approved stock/cash reconciliation variance accounts are implemented without assigning a person or party; map any other financial policy to the approved BR Q decision before implementing the affected command.

## Performance and reliability

- Query only visible/needed data. Use real indexes, query plans, normalized Arabic search keys, keyset pagination with a stable tie-breaker, bounded caches and lazy lists. Never load or sum all history on the UI isolate or reset history annually.
- Keep database and heavy export, backup, report and crypto work off the UI isolate where measurement supports it. Bound concurrency and chunks; prioritize financial saves; do not add artificial delays or hide failures.
- Treat BR P95 numbers as targets until measured on agreed release/profile hardware, with encrypted DB and representative 1/5/10/15-year fixtures. The ten-year fixture is 547,500 sale documents and 2,737,500 five-line items before other records. Report actuals separately from targets.
- Preserve drafts on failure, distinguish pending from durable success, and never create a fresh empty database after migration, corruption or low-storage failure.

## Tests, migrations, security and release

- For each slice run the available `dart format`, `flutter analyze`, `flutter test` and relevant integration tests; record unavailable commands and actual measurements. Test exact arithmetic, transaction rollback/idempotency, projections, corrections, migrations, RTL components, keyboard/overflow, accessibility, paging and interruption.
- Use real SQLite integration tests, encrypted release-device checks, migration fixtures from every supported version, backup/restore verification and update-over-existing-APK tests before live data. Use mock repositories only for dev/test; never show fabricated success in production UI.
- Enable and test SQLite foreign keys, durable transaction settings, WAL/encryption compatibility and safe backups before storing real financial data. A raw DB copy that ignores WAL is not a backup.
- Keep signing keys, license private keys, recovery secrets and customer data out of source control, logs and unprotected temporary files. License failure must not erase data; restore must not silently move a device license.
- No commercial release is allowed until data-preservation and migration
  acceptance passes for every supported upgrade path, including encrypted
  fixtures, failure/retry recovery and update-over-existing-APK evidence.
- Meaningful business operations, database lifecycle transitions, migrations,
  backup/restore workers and critical error paths must use the centralized
  privacy-safe diagnostic logger. Do not log secrets, customer data, financial
  values or raw database contents, and never make accounting behavior depend on
  diagnostic storage.

## Review checklist

For every screen, command or PR, identify the BR/UF/S IDs, reuse opportunities, open decisions, import direction, transaction boundary, retry behavior, visible-data query scope, small-screen/RTL/large-text states, and tests actually run. Update the relevant documentation and status when an assumption or measured result changes.

For every feature and presentation-facing contract, verify the Product Simplicity acceptance criterion: minimum taps/typing, automatic known values, sensible defaults, natural Egyptian Arabic, practical values only and no training-dependent accounting terminology.

## Project skills and task discipline

- At task start, inspect the current branch/status and declare the responsible role: Backend, UI/UX, Integration, QA or Release. Follow the authorized phase. Backend and UI agents work sequentially; no UI implementation during backend phases. Do not start future phases implicitly.
- Apply `tagerly-engineering` to all code changes; apply `tagerly-testing` and `tagerly-delivery` to implementation handoffs. Load relevant additional skills rather than every file indiscriminately:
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

## Current phase handoff boundary

- Phase 3.1 through Phase 3.8 backend slices are preserved, and the owner-approved Phase 3.9 security, licensing and simple-backup slice is now implemented on the host. Stop after Phase 3.9 unless a new phase is explicitly authorized.
- Q-01 and Q-05 are confirmed for V1; ordinary supplier settlement, explicit owner-capital/borrowing cash funding, actual-paid payment derivation, anonymous fully paid sales, named customer credit/collections, identified-customer credit usage, source-priced returns, negative-cash/stock guards, Phase 3.6.1 variance policies, Phase 3.7 reporting policies and Phase 3.8 opening/safe-correction policies are approved for the current slices. Supplier value variance, damaged-goods treatment, later rebates, tax, licensing and release decisions remain gated where recorded.
- The Phase 3.1 price-event adapter remains backward-compatible foundation infrastructure; production operations, openings and safe corrections write canonical facts, linked reversals, stock, party, cash, journal and report-projection effects in atomic transactions. Phase 3.9 adds permanent signed activation, Keystore-backed key storage, licensed operation gating and one shared encrypted backup/restore service. Android Keystore/worker/share/update verification and TLS remain release blockers and must not be bypassed.
