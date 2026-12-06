# Tagerly — Flutter Architecture & Reuse Contract

**Status:** proposed engineering baseline for owner approval, not implemented. Android-first; Windows compatibility is an architectural consideration, not a current deliverable. Product: Tagerly / تاجرلي. Root: `G:\projects\tagerly`. Developer brand: DevSphereX (confirm before signing). This contract supplements, not replaces, the BRD and approved design direction.

## 1. Sources and precedence

Read `docs/BUSINESS_REQUIREMENTS.md`, `USER_FLOWS.md`, `UX_SCREEN_SPECIFICATIONS.md`, `DESIGN_SYSTEM.md` and `TAGERLY_UX_REVIEW_AND_BUSINESS_DECISIONS.md` if present. Read the latest Stitch export under `design/` as visual reference only. Old project names in reference files do not override Tagerly. Confirmed business requirements and data integrity precede UX simplicity, measured performance, then optional features and visual references. Do not fix exported HTML navigation or copy HTML/Tailwind into Flutter. Do not require another design iteration. Preserve open business decisions (BR Q IDs / BD IDs) and do not silently resolve them. The design reference is not proof of performance or usability.

## 2. Architecture decision

Use a feature-first modular Flutter monolith with a shared design system, small presentation controllers, a centralized business engine, and one local data layer. Use Riverpod for dependency injection and UI state, GoRouter for routing, Drift/SQLite for persistence, Material 3 with our own tokens, Dart for deterministic calculations. Verify actual stable SDK/package versions, minimum supported Android, ABI, native encryption integration and Windows compatibility before locking dependencies. Do not introduce Bloc/GetX/Provider as competing state frameworks, a second ORM, a backend, a monorepo, microservices, generic base repository, event bus, DI service locator, or use-case class for every trivial query. Add a library only for a documented need. No mandatory Internet. Keep platform code behind narrow boundaries where it is actually platform-specific.

## 3. Target layout (grow organically; no empty directories)

```text
tagerly/
  AGENTS.md
  README.md
  analysis_options.yaml
  pubspec.yaml
  docs/
  design/                       # reference only, never bundled as runtime assets
  assets/fonts/                  # local font + license
  assets/branding/
  lib/
    main.dart
    app/
      bootstrap/
      router/
      tagerly_app.dart
    core/
      money/
      errors/
      formatting/
      validation/
      pagination/
    design_system/
      tokens/
      theme/
      components/
      layouts/
      patterns/
    l10n/
    data/
      database/
        app_database.dart
        tables/
        daos/
        migrations/
      repositories/
    business/
      sales/
      purchases/
      pricing/
      inventory/
      accounting/
      reconciliation/
    features/
      activation/ onboarding/ home/
      products/ customers/ suppliers/
      sales/ purchases/ payments/ returns/
      inventory/ reconciliation/ transactions/
      expenses/ reports/ settings/
    services/
      licensing/ security/ backup/ export/ updates/
  test/                          # mirrors relevant lib structure
  integration_test/
  android/
```

Example feature only when needed: `features/sales/sale_screen.dart`, `sale_controller.dart`, `sale_state.dart`, `widgets/`. Keep related code together; split into subdirectories as it grows. No empty `domain/data/presentation/usecases/entities` boilerplate per feature. Avoid catch-all `utils.dart` and massive barrel exports. Use `snake_case.dart`, UpperCamelCase types, meaningful methods, package imports across module boundaries. Generated code is not hand-edited; keep generator/version strategy explicit and reproducible. No fixed arbitrary line limits; split by cohesive responsibility.

## 4. Ownership and dependency rules

| Layer | Owns | Must not own |
|---|---|---|
| app | composition, bootstrap, router, app shell, readiness | transaction rules or feature SQL |
| core | pure value objects, parsing, money/quantity, error types, paging contracts | screens, global mutable business state |
| design_system | tokens, Material themes, reusable presentational widgets and stateless/composable UX patterns | SQL, repo calls, posting logic, feature-specific providers |
| features | screen composition, form drafts, controller commands, presentation state, feature-only widgets | direct Drift access, financial formulas, ad-hoc design system |
| business | validated commands, pricing/returns/count policies, accounting and stock effects, orchestration | BuildContext, widgets, navigation or localized display strings |
| data | schema, DAO queries, persistence, migrations, projections and repositories | UI behavior or independent pricing rules |
| services | platform I/O, secure keys, license validation, backups, exports, update handoff | duplicating invoice/ledger calculations |

Composition root injects dependencies using Riverpod. Screens -> controllers -> business command or read repository -> DAOs -> SQLite. Business may depend on small repository/transaction contracts and pure models; data implements these. Place shared contracts near their owner and wire concrete dependencies in composition; no import cycles. Straightforward reads may go controller -> repository without ceremonial service. Do not expose generated Drift rows to UI; project to purpose-built read models if useful. A single business command owns the atomic boundary (through the shared database transaction runner); DAOs called within it must participate in the same transaction/connection. Do not let repositories independently commit parts of an invoice. Pure business logic should run in Dart tests without Flutter binding. Interface abstractions are justified by platform substitution, data boundaries, or meaningful test seams, not by class count.

## 5. Design system is real executable code, not a PDF or screenshot

Start from `DESIGN_SYSTEM.md`. Establish one `ThemeData`/`ColorScheme`, `TextTheme`, component themes and small `ThemeExtension` for semantic colors and non-Material tokens as appropriate. Prefer native Material widgets with central themes; wrap only recurring UX behavior. All feature widgets consume tokens/theme; no inline brand colors, duplicated button styles, ad-hoc spacing scales, remote fonts, custom UI framework or screen copies. Keep light mode as first baseline; dark theme only when scope is approved and all states validated.

| Token group | Baseline |
|---|---|
| Primary / pressed / container | #175CD3 / #1246A0 / #EAF2FF |
| Background / surface | #F5F7FB / #FFFFFF |
| Primary / secondary text | #152238 / #65748B |
| Success / warning / danger | #15803D / #B45309 / #B91C1C |
| Spacing | 4, 8, 12, 16, 20, 24, 32 logical px |
| Radii | 8, 12, 16 |
| Gutter | 16; 12 on narrow screens if required |
| Touch target | minimum 48x48 dp; primary CTA min height 52 dp |
| Typography | local Cairo, licensed required weights, validate Arabic/numeric readability |
| Motion | minimal, 0–180 ms feedback; reduced motion; no artificial waits |

Use native `EdgeInsetsDirectional`/`AlignmentDirectional` and adaptive constraints, not hardcoded left/right. Localized ARB files and generated Flutter localization for visible copy, errors and pluralization; Arabic first, Egyptian-friendly but generalizable. No raw localized strings in business services. Central formatting of currency/quantities/dates and bidi-safe identifiers; input parser supports configured Arabic and Western digits, decimal separators and bounds. Test long names, huge values, narrow widths (320/360/412 logical px), text scale up to 200% and keyboard/IME, SafeArea and TalkBack. No mandatory horizontal scroll in routine editors. Status always explicit text + icon, not color alone. Verify contrast and outdoor readability. Avoid hardcoded brand terms for specific industry: use configurable stock location and units; default generic labels المورد، البضاعة، جرد البضاعة.

### Shared component catalog (implement incrementally)

| Component / pattern | Reuse / contract |
|---|---|
| `AppScaffold`, `AppTopBar`, `MainNavigationShell`, `EditorScaffold` | consistent shell, RTL back behavior, four tabs, focused full-screen editor, adaptive insets |
| `PrimaryButton`, `SecondaryButton`, `DestructiveAction` | native theming, accessible pending/disabled, repeat-save guard via controller |
| `QuickActionTile`, `MoneyCard`, `StatusLabel` | shared visual semantics and balance labels |
| `AppSearchField`, `FilterChips`, `DateRangeControl` | consistent clear/filter/search and date ranges from actual data; no hardcoded years |
| `AppTextField`, `MoneyInput`, `QuantityInput` | localized direct typing, validation, numeric keyboard, optional +/-; never require repeated taps for bulk amounts |
| `PartyPicker`, `ProductPicker` | paged lookup, recent items, quick-add and draft/focus preservation; feature integration supplies data callbacks |
| `PriceTierControl`, `PaymentModeControl`, `DiscountEditor` | reusable input controls, cash/credit/partial; amount OR percent, no business arithmetic inside widgets |
| `InvoiceLine`, `StickySaveSummary`, `InvoiceEditorLayout` | shared composition for sales/purchases/returns with typed configurations; not a mega editor full of flags |
| `LedgerRow`, `TransactionRow`, `CountRow`, `BalanceSummary` | use consistent direction/status labels; blank count distinct from actual zero |
| `PagedList`, `EmptyState`, `LoadingState`, `ErrorState`, `ErrorBanner` | first load/empty/no results/retry/load-more/error/end states; bounded list, preserve previous results and scroll |
| `ConfirmDialog`, `AppFeedback` | routine save no extra confirm; confirm reversal, destructive restore or material exception; real success only after durable commit |

Generic UI belongs in design_system; business-specific shared pattern may live in the owning feature or a narrow shared feature module if it needs controllers. Never make the design system import a feature or repository just to reuse a picker. Use data/callbacks and thin feature-specific bindings. Compose reusable parts first, extract shared logic where behavior is truly identical, keep legitimate business differences explicit. Avoid base screens, dynamic form engines, and `isSale/isPurchase/isReturn` flag explosion. Create a lightweight internal component showcase (dev/test only, not production navigation) to exercise states. Maintain `docs/COMPONENT_CATALOG.md` as components become real, with API, usage, states, owning file and tests. Do not wrap every Flutter widget.

## 6. Navigation and user flow rules

GoRouter with one centralized route registry and state-preserving shell where beneficial. Four persistent tabs (RTL): الرئيسية، العمليات، البضاعة، الحسابات. Home directly exposes six frequent actions; reports/settings labeled and accessible, not buried. Full-screen editors have one clear save and keep drafts on picker/quick-add/back/interrupt. No forced opening/closing day, no separate receiving/stock posting stage, no manual journals, no ERP-style approval flows. One purchase -> inventory + supplier + cash effects automatically; one sale -> inventory + customer + cash + cost + journals automatically. Show prices and previous/current balances clearly; defaults are visible and editable. Separate historic count from corrective posting; matched counts do not create pointless adjustment. Do not auto-reverse existing invoices before successful replacement. Keep no extra confirmation for normal saves; show preview/confirm only for consequential corrections. Shared bottom sheets may simplify selection; preserve back and keyboard behavior. Preserve filters, list scroll and date window when returning. Use stable IDs in routes, not whole mutable objects or list indices.

## 7. State, business rules and data

- Riverpod provides app-level dependencies and focused per-screen Notifier/AsyncNotifier (choose supported stable API), immutable screen states and scoped watchers/select. Use local widget state for ephemeral focus/controller details. Dispose controllers, search timers/subscriptions and inactive provider families. Avoid global lists, entire-dashboard rebuilds on a quantity edit, one provider per database row indefinitely, indiscriminate keepAlive or caching all history. Keep only active drafts and necessary navigation state. Persist meaningful drafts locally, explicitly no financial effects until commit.
- One pricing/discount/rounding implementation shared by draft preview and posting validation. Store money as integer minor units; quantities and fractional costs as defined fixed-point or exact rational representations with checked bounds and explicit rounding/allocation. Persist historical actual prices, costs and discount allocations. Never store double as financial truth. Verify credit, payment direction, stock availability and unit conversions in engine, not only UI. Keep costing, rebate, returns and ownership policies provisional until business decisions confirmed; no unsupported calculation disguised as final.
- One logical SQLite database per activity/workspace initially; one managed lifetime owner, not per-page instances. Drift typed queries; native background executor verified against encryption choice. Canonical ledger/historical documents, rebuildable balance projections and daily/monthly aggregates in the same atomic transaction. Idempotent operation key and unique DB constraints; duplicate taps/retries cannot double-post. Show pending immediately, success after durable commit. Transaction failures preserve draft. Correction is reversal + replacement atomically if approved policy permits; retain references and count history. No arbitrary destructive changes.
- SQLite foreign keys, appropriate constraints, WAL and durable synchronization settings as compatible and benchmarked (default priority to FULL for financial durability). No raw DB copy ignoring WAL, no destructive migrations or silent reset. Safe migration from all supported versions, encrypted pre-migration snapshot, validated restore to new device, stable Android application ID/signing. Database encryption and backup key design must be proven before real financial data. No secret signing key in repository/client. License verification offline, independent from data restoration; no delete on license error. Services for platform-specific paths/keys/exports; future Windows adapter can reuse core logic without implementing Windows today.

## 8. Performance contract — long history is a first-class scenario

Use indexed selective projections, stable keyset cursor `(business_date, unique_tiebreaker)` where appropriate, query plans and representative datasets. Full-history indexed search independent of loaded UI, normalize Arabic search keys without corrupting source values. Keep current balances fast; arbitrary historical opening balance uses prior checkpoint + bounded range or validated alternative; handle backdated invalidation correctly. No annual reset, forced archive or deleting old invoices. Lists use `ListView.builder`/slivers, stable IDs, bounded page/window caches, tested scroll restoration and paging with overlapping edits (avoid duplicate/missing rows). No `shrinkWrap` on large nested lists; no reading entire history for search/sort/report. Debounce text lookup only as appropriate, cancel/ignore stale responses, do not add fixed delay for save. Limit observers to visible/needed rows and invalidate affected queries only; benchmark Drift reactive query scope. Preserve data on retry and offer explicit load-more fallback where useful.

Keep DB and heavy work off UI isolate (Drift background execution, measured worker for large export/crypto, no spawn per keystroke). Limit concurrent heavy jobs to avoid CPU, IO and memory pressure; prioritize saving over export/backup, bounded chunks/streaming, handle cancellation and low storage. Keep fonts/icons local; no network assets or mandatory update check at startup. Use `const` and targeted rebuilds, no decorative heavy effects; no premature blanket caching or RepaintBoundary everywhere. Profile actual frames and heap rather than assuming.

Proposed benchmarks from BRD: 1–10 item invoice durable save P95 <=200ms; search <=100ms excluding explicit debounce (also measure end-to-end); current balance/first history page <=200ms; dashboard <=500ms after DB ready; normal monthly report <=1s; cold start <=2s excluding clearly indicated recovery/migration; target 60Hz frame budget ~16.7ms, no visible stalls. Define real hardware (2GB RAM target if supported, mid-range), storage headroom, encrypted DB, release/profile mode, dataset and measurement sample size. These are acceptance targets, not guarantees. No lowering durability or hiding failure for benchmark. Test 1/5/10/15 years. At 150 daily sales ×365×10 with five lines, 547,500 invoices + 2,737,500 lines before ledger/movements; include realistic purchases, returns, payments, counts, projections and corrections. Measure DB size, memory, frame times, startup, sustained scrolling, backup/restore and low disk; document misses and remedies.

## 9. Tests and quality gates

- `dart format`, `flutter analyze`, `flutter test` and appropriate integration tests on every slice. No ignored errors or lint disabling without written rationale. Commit lockfile for app and keep reproducible setup. Prefer official Dart/Flutter lint defaults with focused project rules. Do not alter user files or Git history without approval.
- Unit tests for exact money, quantity, discounts, allocation/rounding, balances and engine invariants. Integration tests on actual SQLite path for transactions, FK, idempotency, failure/rollback, corrections, migrations and projections; separate encrypted release-device tests. Contract tests for repository boundaries where needed.
- Widget tests for design components/RTL, keyboard/overflow, error/empty/loading, tap target and accessibility; golden tests only for stable critical layouts (controlled fonts and locale); avoid huge fragile screenshot suite. Test core one-save flows, quick-add, interruptions, repeat tap, historical filters, load more, error retry, low storage and no Internet. Verify no hardcoded color/style outside design system except explicitly documented one-off graphics or test fixtures. Run small-screen layout and text scale checks.
- Acceptance requires correct real state transitions, not a pretty screen with static demo data. UI showcase and any mock repositories are explicitly dev/test and never imply posted financial data. No placeholder success. Track tests run vs unavailable and actual measured numbers separately from target numbers. Gate business operations on unresolved applicable BD/Q rules, not the entire unrelated foundation.

## 10. Foundation sequencing (not full implementation roadmap)

1. Read sources, audit current repo, validate tooling/package choices and preserve existing files; resolve conflicting names/decisions in documentation.
2. Document module boundaries, theme tokens, catalog, routing/state/data policy and benchmark plan. Plan accounting/schema and security/migrations before irreversible production decisions.
3. After implementation approval, create only required project shell, theme/localization, routes, foundational controls, dev component showcase and representative tests. Establish exact build/lint commands. Use one or two representative mock-only slices to validate reuse, not 23 independent pages.
4. Implement vertical business slices once affected rules confirmed, each using shared pieces and atomic data operations; extract real reuse gradually and test after each slice. Security/backup/migration infrastructure must exist before live data, not bolted on at release.

## 11. Agent review checklist for every screen/PR

- Which requirement IDs and flow does this cover? Can an existing widget, formatter, validator, query or command be reused? Are differences justified?
- Does UI stay free of SQL, posting math and platform I/O? Does design_system remain independent of features? Are there import cycles or duplicate business logic?
- Are one-handed Arabic copy, keyboard, 320px, large text, pending/retry/empty and no duplicate-save handled? Are optional steps removed?
- Does the read path scale with visible data, not total history? Is durable write atomic and tested? Does any correction invalidate projections correctly?
- Are tests/analysis actually run? Which device/performance/security assumptions remain unverified? Is documentation updated without replacing confirmed business requirements?

## 12. Official engineering references

- Flutter app architecture: https://docs.flutter.dev/app-architecture/guide
- Flutter architecture recommendations: https://docs.flutter.dev/app-architecture/recommendations
- Flutter performance: https://docs.flutter.dev/perf/best-practices
- Flutter adaptive best practices: https://docs.flutter.dev/ui/adaptive-responsive/best-practices
- Drift native/background execution: https://drift.simonbinder.eu/platforms/vm/ and https://drift.simonbinder.eu/isolates/
- Drift transactions: https://drift.simonbinder.eu/dart_api/transactions/
- Drift encryption: https://drift.simonbinder.eu/platforms/encryption/
- Riverpod: https://riverpod.dev/docs/concepts/about_code_generation

The sources support architectural patterns and APIs; the precise structure, component names, libraries and budgets are Tagerly-specific recommendations. Validate compatibility against installed SDK, actual device and database implementation before claiming support.

