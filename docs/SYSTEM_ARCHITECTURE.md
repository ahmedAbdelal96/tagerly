# Tagerly system architecture

**Status:** proposed architecture with the Phase 3.3 backend purchase slice implemented; sale/collection, later corrections, backup/restore and Android release gates remain out of scope. This document operationalizes `docs/FLUTTER_ARCHITECTURE_AND_REUSE.md`; it does not replace the business requirements.

## Shape

Use one Android-first Flutter modular monolith. Keep folders cohesive and create them only when the first code in that responsibility exists.

```text
tagerly/
  AGENTS.md  README.md  pubspec.yaml  analysis_options.yaml
  assets/fonts/  assets/branding/  docs/  design/  android/
  lib/
    main.dart
    app/bootstrap/  app/router/  app/tagerly_app.dart
    core/money/  core/formatting/  core/validation/  core/errors/  core/pagination/
    design_system/tokens/  design_system/theme/  design_system/components/  design_system/layouts/
    l10n/
    data/database/  data/repositories/
    business/sales/  business/purchases/  business/inventory/  business/accounting/  business/reconciliation/
    features/activation/  features/onboarding/  features/home/
    features/products/  features/customers/  features/suppliers/
    features/sales/  features/purchases/  features/payments/  features/returns/
    features/inventory/  features/reconciliation/  features/transactions/
    features/expenses/  features/reports/  features/settings/
    services/licensing/  services/security/  services/backup/  services/export/  services/updates/
  test/  integration_test/
```

No feature receives ceremonial `domain/data/presentation/usecases/entities` folders. A small feature can contain its screen, controller/state and a few widgets together; split only when a responsibility or test seam becomes real.

## Ownership and imports

| Area | Owns | Allowed dependencies | Must not do |
|---|---|---|---|
| `app` | bootstrap, readiness, router, shell, composition | all concrete implementations at the composition root | financial rules or feature SQL |
| `core` | money/quantity values, parsing, errors, paging contracts | Dart and narrowly scoped packages | widgets or mutable app state |
| `design_system` | tokens, themes, presentational components and layouts | Flutter/Material, `l10n` contracts if needed for semantics | SQL, repositories, business commands or feature imports |
| `features` | screens, drafts, controllers, presentation state and feature-only widgets | design system, business commands, read repositories | DAOs, posting math, platform I/O |
| `business` | validated commands, pure policies and orchestration | small repository/transaction contracts, core values | `BuildContext`, navigation, localized copy or widgets |
| `data` | Drift schema/DAOs, repositories, migrations, projections | Drift/SQLite and core contracts | UI decisions or duplicate pricing rules |
| `services` | licensing, secure storage, backup/export/update platform adapters | narrow platform/plugin APIs | invoice, ledger or costing calculations |

The composition root wires concrete dependencies through Riverpod. The normal direction is:

```text
View → focused Notifier/Controller → business command or read repository
    → transaction runner / DAO → one SQLite database
    → read model/projection → scoped provider rebuild → View
```

The design system never reaches down into a feature. Shared contracts live with the owner that defines the behavior, not in a catch-all package.

## Database and write boundary

There is one managed Drift database lifetime per activity/workspace initially. The schema is expected to separate immutable business documents and lines from normalized master data, stock/cash/party movements, canonical ledger entries, count snapshots, idempotency keys, and rebuildable balance/report projections. Exact tables and accounting postings wait for the Q decisions and the schema gate.

Every posted command receives a stable operation ID and validates all affected state before opening one transaction. Inside it, the command writes the document, historical values, stock and party/cash effects, canonical ledger entries, and affected projections. Unique constraints make a repeated tap or retry resolve to the existing operation. The UI reports success only after durable commit. A failure leaves no partial effects and preserves the draft.

Counts are separate snapshots. A saved count never silently writes an adjustment. A later approved reconciliation has its own reason, link and atomic effect. A correction is a linked reversal/replacement, never a hard delete.

## Representative flows

### Sale or purchase save

1. The editor owns a draft only; its local preview uses the same pure money/discount/rounding rules the command will validate.
2. The controller submits a typed command with stable IDs, historical prices, quantities, payment information and an idempotency key.
3. The business command checks open policy gates, stock/party/payment constraints and stale state, then calls one transaction boundary.
4. Drift writes the document and lines, movement/ledger rows and affected projections together. Foreign keys, unique keys and checked arithmetic protect invariants.
5. The controller resolves the committed read model, invalidates only affected scoped queries and shows the document reference. If interrupted, it resolves the operation key before retrying.

### Long-history read

The repository queries a purpose-built projection/read model with selected columns, real indexes and a keyset cursor such as `(business_date, stable_id)`. Search uses normalized Arabic keys and does not depend on the loaded page. Statements obtain a validated opening balance/checkpoint plus the bounded period range; reports read committed aggregates. Lists use lazy builders and bounded pages, never an all-history UI collection.

## Routing and state lifetime

GoRouter owns one route registry. A shell preserves the four proposed destinations—`الرئيسية`, `العمليات`, `البضاعة`, `الحسابات`—and their scroll/filter state where useful. Editors, details, count review, backup/restore and activation are focused routes above the shell. Routes carry stable IDs and small query/filter values, never whole mutable objects or list indices.

- App/session state: license/readiness, activity identity, locale and settings; owned by app-scoped providers.
- Screen state: one focused Notifier/AsyncNotifier per meaningful screen or command; immutable state, scoped watchers and disposal of timers/subscriptions.
- Draft state: local to the editor and persisted only when the product explicitly needs resume-after-interruption; drafts have no financial effects.
- Ephemeral state: focus, text controllers, keyboard and animation state stay in widgets.
- Data state: repositories and Drift streams are the source of truth; do not cache all history or create one permanent provider per row.

## Platform boundaries

Use narrow adapters for Android application paths, Keystore/secure storage, biometric/PIN, file selection/share, signed APK handoff and license verification. The database and business policies stay platform-neutral where possible. Encryption, backup, migration and signing are release gates. Windows should reuse core/business/data contracts later but is not implemented or supported by this phase.

## Deliberate exclusions

No backend, sync, network repository, second ORM, service locator, event bus, dynamic form engine, generic base repository, manual journal UI, forced day close/open, annual archive/delete, HTML/Tailwind runtime, or separate page for every S-ID. The 28 S-IDs are QA references; shared editors and variants are expected.
