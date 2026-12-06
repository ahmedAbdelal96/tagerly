# Tagerly — Agent Mission: Technical Foundation & Reusable Architecture

Open the existing root `G:\projects\tagerly`. This is Tagerly / تاجرلي, a commercial Arabic-first offline Android sales, inventory and accounting app. The owner prioritizes one-handed field UX, minimal input, durability and high performance on inexpensive phones with years of historical records. Windows is a future target, not current delivery. No compulsory cloud/backend.

## Read first

Inspect the actual directory and Git status without modifying anything. Read all existing `docs/*.md`, especially BUSINESS_REQUIREMENTS, USER_FLOWS, UX_SCREEN_SPECIFICATIONS, DESIGN_SYSTEM, Tagerly UX review/decision register if present, and `FLUTTER_ARCHITECTURE_AND_REUSE.md` (provided separately in docs). Read the latest Stitch reference under design/ selectively as needed. Stitch is not a binding implementation or interactive prototype; do not repair HTML routes or implement HTML/Tailwind. Do not start another UI design round. If any file is absent, state that clearly and use available evidence; do not invent its contents. The current brand supersedes old names in prior documents.

## Goal and phase boundary

Produce a practical technical foundation plan and durable agent rules before implementing Flutter screens or financial operations. The architecture contract is the proposed baseline; validate it against real tooling, business requirements and official package documentation, simplify where justified and record deviations. Do not run flutter create, install dependencies, modify production source, commit, or build the full application in this documentation-only pass. No additional formal UI audit. Read local SDK/Flutter/Git version commands if available without installation; report actual results and blockers. If the environment cannot access the web or tools, mark package compatibility unverified, not verified.

## Required architecture

Feature-first modular monolith: app, core, design_system, l10n, data, business, features, services. Flutter/Dart, Material 3, Riverpod, GoRouter, Drift/SQLite. No needless abstractions, repeated feature boilerplate, giant BaseScreen/BaseRepository, extra state frameworks, event buses or networking layers. Dependency composition via Riverpod, central routing, generated localization, pure tested financial rules, one managed database lifetime. UI does not access DAOs or calculate posted money. One business command performs all related writes atomically. No copies of button styles, calculations, validators, date/currency formatting or list paging. Reuse real components but avoid a universal mega-form with flags. Create the smallest set of modules as needed; do not populate empty folder trees. Do not make design_system depend on domain services or features. Platform-specific adapters only where needed.

## Design system implementation plan

Translate design tokens into ThemeData/ColorScheme/TextTheme + ThemeExtension where justified; native Material components before custom wrappers. Primary #175CD3; use existing design token palette, local Cairo with verified font license, directional layout, ARB Arabic realistic copy, consistent large controls, 320/360/412dp and up to 200% text scale. Four main destinations: الرئيسية، العمليات، البضاعة، الحسابات. Focused editors, direct quantity typing, smart defaults, optional fields, keyboard-safe sticky save, preserve drafts on quick-add/back. Specify public component API, ownership, states, example screens and tests in a compact catalog. Include reusable buttons, shell, fields, money/quantity formatting, pickers, invoice line/summary, ledger rows, count rows, status, paged lists, empty/loading/error and feedback. Make one initial dev-only showcase a planned deliverable; production UI cannot display fabricated success. No inline brand styling in feature code. Avoid abstracting every Flutter primitive.

## Non-negotiable business/data/performance rules

- One real operation, one user save: purchase adds inventory and updates supplier/cash automatically, sale updates stock/customer/cash/cost, payment/return/expense likewise. No manual posting or extra stock receipt. Count snapshot separate from approved correction where applicable. Do not treat unknown actual quantity as zero. Preserve original document until atomic successful correction. No hidden destructive action.
- Currency minor-unit integers, fixed precision quantities/costs, checked arithmetic, consistent discount and historical price rules. Canonical ledger plus rebuildable projections maintained atomically; unique operation keys; correct retry and rollback. No fake success. Unresolved BD/Q policies remain explicitly open, blocking only affected business implementation. Never infer ownership, costing, rebates, return pricing or shortage liability from design mockups.
- Background Drift database access, scoped Riverpod rebuilds, indexed queries, keyset pagination, bounded-memory lists, full-history search, date range opening balances, validated projections, no forced annual reset/deletion. Reports/exports/backup off UI isolate with constrained resource competition. Validate encryption compatibility and safe backup/migrations before real data. Offline licensing and portable encrypted restore independent of device signing keys; no keys in Git. Android signed direct distribution and updates preserve data.
- Use actual device release/profile benchmark plan (low-end 2GB RAM target and mid-range, not compatibility guarantee), 1/5/10/15-year fixtures. Ten-year example 547,500 sale documents and 2,737,500 lines plus all other records. P95 targets in BRD; document actual vs proposed. Do not reduce durability to hit a metric or claim zero freezes.

## Deliverables (Markdown only; keep concise, cross-reference instead of repeating)

1. Root `AGENTS.md` — persistent actionable rules for all coding agents: precedence, architecture, reusable design system, UX, database/financial invariants, performance, tests, migration, secrecy and scope. If existing, merge carefully without removing relevant instructions.
2. `docs/PROJECT_CONTEXT.md` — concise current scope, decisions, sources and reference hierarchy, including Stitch advisory status.
3. `docs/SYSTEM_ARCHITECTURE.md` — proposed directory tree, ownership/import direction, dependency composition, representative save/read flows, routing, state lifetime, platform boundaries, deliberate exclusions. Reference the supplied contract rather than duplicating all rules.
4. `docs/TECH_STACK.md` — package decisions with official sources, actual SDK observations, version-selection/lock strategy, Android/ABI/encryption/Windows checks and unknowns. Avoid speculative pinning. Explain why each dependency is necessary.
5. `docs/COMPONENT_CATALOG.md` — map existing design system spec to planned Dart themes and reusable components, inputs/states, ownership, target screens and tests. Label planned vs implemented; list exceptions only with reason. Include Arabic microcopy and shared format/parser strategy by reference.
6. `docs/TECHNICAL_FOUNDATION_GATES.md` — prioritized next engineering tasks for database design, accounting policies, security, backup/migrations, test/performance and roadmap. List open business decisions with IDs and affected slices; separate engineering investigations. Define criteria for starting code, storing live data and releasing APK. Propose a minimal first executable foundation milestone and how to validate it. No full implementation roadmap yet; later owner approval.

Update existing docs only if needed, preserving confirmed requirements and recording differences. Do not create redundant documents if equivalent ones already exist: update/merge explicitly and report the mapping. Keep future agents able to find one authoritative location for each rule. Do not spend time creating visual assets or fake screens. Do not stop unrelated foundation planning for unanswered accounting questions.

## Final report

Summarize repo state and files read/created/updated, proposed structure and why it is not overengineered, dependency and compatibility evidence, reusable component plan, unresolved business/engineering risks, deviations from contract, and the exact recommended next milestone. State commands actually run and unavailable checks. Do not claim implementation or test success. Stop after this documentation phase.

