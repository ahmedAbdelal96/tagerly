# TAGERLY — Phase 4.1: Flutter UI Foundation & First Connected Workflow

## Role and baseline
- UI/UX Agent ONLY: senior Flutter engineer and mobile product designer.
- Project root: `G:\projects\tagerly`.
- Backend handoff baseline: local commit `532ed51`. Verify the actual working tree and baseline before editing. Preserve pre-existing untracked files and local history.
- Host backend acceptance and UI handoff readiness were reported PASS/READY. Android build/runtime and commercial release remain blocked/unverified. Do not treat host tests as Android evidence.

## 1. Read the project before changing it
Read root `AGENTS.md`, `docs/PROJECT_CONTEXT.md`, `docs/BACKEND_UI_HANDOFF.md`, `docs/BACKEND_FINAL_AUDIT_REPORT.md`, current UX screen specifications, user flows, design system, component catalog, implementation roadmap and relevant business decisions. Locate actual paths in the repository; do not invent files or API names. Inspect the current Flutter shell, theme, providers, router, localization, components, and representative Stitch references under `design/`.

Load these project skills: `$tagerly-engineering`, `$tagerly-flutter-ui`, `$tagerly-mobile-ux`, `$tagerly-performance`, `$tagerly-testing`, `$tagerly-delivery`. Consult `$tagerly-business-engine`, `$tagerly-database`, and `$tagerly-data-safety` for boundary, session and integrity requirements, not to change backend behavior.

Stitch designs are visual references, not a pixel-perfect implementation contract. Approved business rules, usability, performance, accessibility and the existing design system take precedence. Do not fix or recreate Stitch HTML or spend the phase on documentation alone.

## 2. Product principle — mandatory
The user is a field sales representative, not an accountant. Design for independent use without training, low literacy, one-handed mobile interaction, minimal taps and typing. Natural, concise Egyptian Arabic; Arabic RTL; consistent numeric and currency presentation. Use existing local Cairo fonts and established blue design tokens. No ornamental complexity, dashboards packed with charts, redundant steps, or accountancy terminology. No required open-day/close-day workflow.

Expose a single practical purchase price (`purchasePriceMinor` from the actual handoff contract), not default purchase price, average cost or historical valuation fields. Initial price behavior follows the backend; edits in a purchase do not silently edit previous invoices. Never duplicate financial rules, calculations or journal logic in UI.

## 3. Audit and reuse the existing UI foundation
Inspect before creating anything. Reuse existing `lib/design_system/`, app shell, localization, Riverpod and GoRouter. Improve shared components only when actual screens justify it. Keep feature presentation files focused; follow Dart naming and existing structure. Do not create a mega invoice editor with dozens of mode flags, parallel themes, competing state management, generic helper dumps or unnecessary abstractions. Use composition: picker, quantity entry, price field, invoice line, totals, party selection, primary action, list states and confirmation components where shared behavior warrants it.

Keep existing four-tab navigation (الرئيسية / العمليات / البضاعة / الحسابات), subject to approved UX docs; do not introduce arbitrary routes or features. Ensure consistent RTL, readable hierarchy, minimum 48dp targets, safe areas, keyboard handling, 320/360/412dp widths, 200% text scaling, visible focus and meaningful accessibility labels. Keep bottom actions reachable with keyboard open. Avoid hardcoded UI strings outside the established localization mechanism. Use lazy lists and scoped state updates; no full-history loads.

## 4. Connect presentation to the real backend
`LicensedDatabaseSession` is mandatory for every production read/write. Inspect its actual lifecycle and bootstrap contracts. Reuse approved repository/service interfaces from `BACKEND_UI_HANDOFF.md`; do not construct unlicensed DB connections, bypass activation, access SQLite from widgets, or create alternative financial engines. Do not expose database keys, recovery credentials or licenses in logs. Do not bundle developer private signing keys. Test fakes are allowed only in tests or strictly isolated non-production previews; no fake production dashboard or pretend successful saves.

Use backend preview/post commands, actual typed error results, stable operation identity, stale-preview protection and retry behavior. On a lost response retry the same operation identity/payload through the existing contract, not a fresh invoice. Prevent repeated taps while pending. Preserve draft input on recoverable failures. Refresh affected providers/read models only after successful posting. Render prices and totals returned by the domain; never use floating-point to recreate authoritative financial totals. Handle loading, empty, error, blocked, unauthorized and retry states naturally.

If an API is missing, verify in source and handoff, report the exact missing contract and minimal backend request; do not bypass the session or silently rewrite the backend. Keep working on independent UI portions. Backend changes require separate owner authorization and assignment to the Backend Agent.

## 5. Bounded implementation scope for this phase
Deliver a polished, connected first vertical slice rather than 23 disconnected screens:
1. Verify application shell, navigation, theme, shared components, Arabic localization and presentation-side session bootstrap/gate. Implement the minimum activation/session presentation necessary to enter the real app, using existing contracts. Do not change cryptography or platform services.
2. Build the home dashboard from real backend read models: concise key balances, sales/collections/profit as distinct concepts and prominent shortcuts to available operations. No fake metrics; incomplete destinations must be explicit and not masquerade as functional. Keep the visual hierarchy simple.
3. Implement product list/search and the product create/edit interaction using real master-data contracts; show one purchase price and approved selling prices/units. Use bounded cursor pagination and stable list keys. Ensure a trader can create the products needed for a purchase without unnecessary navigation.
4. Implement the first complete connected purchase flow: select/create supplier through supported master-data contracts, multi-line product picker, quantity and unit, prefilled latest valid commercial purchase price, editable actual purchase price, optional bonus quantity and discount, cash/credit/partial payment, backend preview, atomic save, success and return to relevant updated views. Reuse inline/compact selection where feasible. If the initial cash balance is insufficient, present the existing approved funding operation access without inventing a cash override. Support the minimum supplier setup needed for this flow; do not build all account screens yet.
5. Validate real saved purchase detail/history for the workflow and stock/dashboard refresh through existing read models. Show actionable backend failures without technical jargon or raw exception text.

Do not implement all sales, returns, reconciliation, reports, backup UI or other screens in this phase. Do not create unnecessary routes or placeholder workflows to inflate coverage. Later UI batches will reuse the first slice. No changes to financial policies, schema, SQL, native security/backup scheduling, or business engines.

## 6. Future UI invariants to preserve in shared components
- Sale price tier selected once per invoice with approved overrides; anonymous cash sales permitted, customer required for credit.
- Both return types are multi-line, full/partial, original prices automatic and not editable. Return-all is a quick proposal subject to actual quantities and reliable source invoice links.
- Stock count lists only positive on-hand products; add an existing zero-stock product inline; explicit zero is absent, blank is uncounted; review and settle in the same workflow without another screen or manual cost input.
- Backup is simple: one background automatic latest-successful copy at target 02:00 and one manual share action through system share sheet; restore separately only as needed; no cloud integration, history or schedule settings.
- Supported corrections use simple actions; blocked corrections explain why, without promising unsupported edits.

## 7. Testing and visual acceptance
Use the existing test conventions and actual backend contracts. Add widget tests for RTL, narrow widths, text scaling, form validation, loading/error states, picker pagination, draft preservation, duplicate submit protection, stale previews and successful refresh. Cover the connected purchase flow against production services with a safe encrypted test database/session fixture where possible; verify persisted results independently. Do not weaken production licensing for test setup. Use test-only injected dependencies.

Run formatting, targeted analysis, full `flutter analyze`, full `flutter test`, generation if needed, and `git diff --check`. Report existing 20 deprecation infos separately; never suppress findings to get a clean exit. Do not change dependencies unless demonstrably required and allowed by project policy. Review actual screen renders or widget screenshots where the environment supports them; distinguish visual inspection, widget tests, and real device tests. Record unverified items rather than inventing screenshots or FPS. Android/TLS blockers remain: no TLS bypass, no claim of APK build, native Keystore or on-device acceptance without evidence. Do not add a Windows/web production target just to avoid the Android blocker.

## 8. Delivery
Make a focused local commit after applicable gates pass. Do not push or merge main without authorization. Preserve existing untracked files. Report actual screens/routes, components reused/added, exact backend contracts connected, tests, visual checks, blocked features and any needed backend changes. Keep documentation minimal: update existing roadmap/context and provide a concise phase report only if needed. No new architecture documentation or redesign of working backend. Stop after Phase 4.1. Do not start the next UI batch or commercial release.

Acceptance: the implemented screens are consistent, fast-feeling, accessible and understandable without accounting knowledge; purchase is a single real operation with multiple products and automatic accounting; all production access remains licensed; no backend engine or schema changes; no fabricated Android validation.
