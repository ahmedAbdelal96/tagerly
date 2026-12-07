---
name: tagerly-engineering
description: "Use when adding, reviewing, refactoring or organizing Tagerly Dart or Flutter code, including naming, dependencies, ownership, APIs and shared abstractions."
---

# Tagerly engineering

## Workflow
1. Read root `AGENTS.md`, `docs/PROJECT_CONTEXT.md`, `docs/SYSTEM_ARCHITECTURE.md`, and only relevant sections of the requirements. Inspect current code and tests before proposing files or names.
2. Identify the authorized phase and agent role. Backend tasks cannot implement screens; UI tasks cannot change financial policies or database writes. Escalate cross-layer changes to the owner; keep independent work moving.
3. Locate an existing owner for each behavior. Extend it before introducing new abstractions. Use `references/dart-conventions.md` for naming, comments and examples.
4. Keep one coherent vertical change. Reuse established values, errors, pagination and dependency composition. Validate boundaries and tests before delivery.

## Architecture invariants
- Retain the existing modular monolith. `app` composes concrete dependencies and routes; `core` holds narrowly reusable Dart primitives; `design_system` owns visual primitives; `features` owns presentation and focused state; `business` owns policies and commands; `data` owns persistence; `services` owns platform adapters.
- Feature controllers call commands or read contracts, not SQL or generated Drift rows. Business code does not import Flutter, routes, ARB or platform plugins. Business contracts must not depend on concrete database types. Data implements contracts and does not import presentation. Design system cannot import features or data. Keep the dependency graph acyclic.
- Use existing Riverpod composition root and GoRouter. One managed DB lifetime. No alternate state manager, second ORM, global mutable service locator, event bus, generic base CRUD layer or universal mega-form. Add a contract only for a meaningful boundary or test seam.
- Share by behavior, not by visual similarity. Keep feature-specific code local until a genuine shared pattern exists. Favor composition and small explicit functions; do not force a folder per class, a use-case per getter, arbitrary line limits or blanket interface/implementation pairs.
- Do not invent a new project structure or move existing files merely to match examples. A migration of public APIs, dependencies or cross-layer contracts needs a reason, tests and explicit scope.
- Prefer immutable typed values and focused public APIs; use nullability intentionally, exhaustive states, meaningful typed failures. No unchecked casts, `dynamic` in domain APIs, swallowed exceptions, unexplained `!`, or generic catch-all `utils.dart` / `helpers.dart` / `manager.dart` dumping grounds. Dispose resources at their owner.
- Treat product simplicity as a mandatory acceptance criterion: Tagerly serves field sales representatives and ordinary traders, not accountants. Keep advanced accounting and valuation internal, and keep presentation-facing APIs practical, task-oriented and free of technical values the user does not need.
- Use pinned compatible tooling, lockfile and existing code generation policy. Verify dependency license/platform support and necessity; no unrelated upgrades. Never hand-edit generated files. Use the generator prescribed in the repo.

## Completion gate
Review imports, naming, API docs, error semantics, ownership, duplication, generated changes and tests. Confirm the feature minimizes taps/typing, automates known values, uses sensible defaults and does not leak accounting complexity through public contracts. Report exceptions with reason. Do not claim architectural conformance from formatting alone. Use `$tagerly-testing` and `$tagerly-delivery` for verification and handoff.
