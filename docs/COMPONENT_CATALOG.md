# Tagerly component catalog

**Status:** the Phase 1 executable foundation implements the shared theme, shell, buttons, inputs, feedback, paging and showcase components listed below; invoice, ledger, count and picker components remain planned until their owning business slices are approved. This catalog translates `docs/DESIGN_SYSTEM.md` and the architecture contract into small, testable Dart ownership units. It is not a promise to build one widget per S-ID.

Implemented foundation locations include `lib/design_system/theme/`, `lib/design_system/tokens/`, `lib/design_system/components/`, `lib/design_system/layouts/`, and the dev-only showcase under `lib/features/showcase/`. The exact implemented set and tests are recorded in `docs/FOUNDATION_IMPLEMENTATION_REPORT.md`.

## Public planned components

| Component/API shape | States and behavior | Owner / target screens | Tests |
|---|---|---|---|
| `TagerlyTheme.light()` + semantic `ThemeExtension`; spacing/radius constants | light baseline, focus, disabled, error, success, warning; RTL and licensed local Cairo | `design_system/theme`; all screens | token/contrast checks, RTL, 320/360/412 widths, 200% text |
| `AppScaffold`, `AppTopBar`, `MainNavigationShell`, `EditorScaffold` | shell, directional back, safe areas, preserved tab state, keyboard-safe editor save area | design system; S03, S04–S09, S10–S24 | route/shell tests, back/draft retention, IME/insets |
| `PrimaryButton`, `SecondaryButton`, `DestructiveAction` | idle, focused, pressed, pending, disabled; pending blocks repeat save | design system; every command screen | semantics, min 48dp/primary 52dp, no duplicate callback |
| `QuickActionTile`, `MoneyCard`, `StatusLabel` | icon + text, neutral money, explicit direction/status text and icon | design system; S03, S12–S15, S20 | Arabic labels, color-independent status, overflow |
| `AppTextField`, `MoneyInput`, `QuantityInput` | direct typing, localized digits/separators, empty/invalid/bounds, supported precision, +/- convenience | design system; invoice, money and count editors | parser/formatter, keyboard, errors, large values, blank ≠ zero |
| `AppSearchField`, `FilterChips`, `DateRangeControl` | clear, focus, no-results, date presets/custom range, stale-search cancellation supplied by controller | design system; S10–S15, S19–S20, S25 | semantics, paging/filter preservation, narrow layout |
| `PartyPicker`, `ProductPicker` | recent, search, paged results, empty/error/retry, quick-add callback, returns stable ID | design system via feature callbacks; S04–S08, S12, S18, S25 | draft/focus retention, callback contract, bounded page |
| `PriceTierControl`, `PaymentModeControl`, `DiscountEditor` | selected/default/manual override, cash/credit/partial, amount/% validation, collapsed optional state | design system; sale/purchase editors | no business math in widgets, visible defaults, invalid ranges |
| `InvoiceLine`, `InvoiceEditorLayout`, `StickySaveSummary` | historical line values, remove draft line, net/paid/remaining, pending/failure feedback slot | design system; S04/S05/S08 | line rendering, keyboard reachability, no mega-form flags |
| `LedgerRow`, `TransactionRow`, `CountRow`, `BalanceSummary` | signed direction labels, source link, status, expected/actual/delta where blank differs from zero | design system; S11–S15, S19, S21 | immutable display, bidi IDs, zero/empty/status cases |
| `PagedList`, `EmptyState`, `LoadingState`, `ErrorState`, `ErrorBanner` | first-load, empty, no results, retry with old data, load-more/end, bounded memory | design system; all lists/reports | async transitions, scroll restoration, accessibility |
| `ConfirmDialog`, `AppFeedback` | impact preview only for reversal/restore/material exception; snackbar after durable commit with reference | design system; S14, S21, S23/S24 | no routine confirmation, no fabricated success, announcement semantics |

## Ownership and API rules

Components accept values, callbacks and small typed view models. They do not import a repository, DAO, business command or feature provider. A feature binds `ProductPicker` to its own paged read provider; the picker does not know where data comes from. Business-specific compositions such as a supplier-return eligibility card stay in the owning feature until identical behavior is proven.

Use native Material `TextField`, buttons, chips, lists and navigation where central theming is enough. Add a wrapper only for repeated behavior (for example localized numeric parsing, pending-save semantics or a consistent picker result). Do not create a universal form engine or a base screen.

## Arabic copy and formatting

Visible copy belongs in generated ARB localization. Reuse the central core formatters/parsers for money, quantity, date, phone, document codes and bidi isolation. Representative approved copy includes `بيع جديد`, `شراء جديد`, `تحصيل فلوس`, `دفع للمورد`, `الفلوس اللي معاك`, `ليك عند العملاء`, `عليك للمورد`, `حفظ الفاتورة`, `حفظ الجرد`, `عجز`, `زيادة`, `لسه متجردش` and `يحتاج مراجعة`. The business layer returns typed errors/causes; the feature maps them to localized text.

## Dev-only showcase

After implementation approval, add one internal route or test harness that exercises every component state with deterministic fixtures. It must be excluded from production navigation and must never imply that fabricated invoices, balances or success messages are real. Keep the catalog updated with the owning file and tests once components exist.

## Exceptions

- A one-off screen-specific layout may use a Material primitive directly when extracting it would reduce clarity.
- A feature may own a composed picker/editor variant when its business policy differs; share inputs and visual primitives, not policy flags.
- Dark theme, PDF/Excel-specific controls and advanced multi-warehouse widgets are not baseline components until scope and all states are approved.
