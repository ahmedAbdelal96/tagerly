# Tagerly UI Reference Mapping and Fidelity Audit

**Role:** UI/UX audit
**Audit date:** 8 December 2026
**Scope:** Stitch reference inventory, Flutter foundation reuse, token comparison and first visual-validation recommendation.

## Evidence inventory

- Stitch HTML root: `design/stitch/`.
- The repository contains **23** HTML exports, each at `design/stitch/<screen>/code.html`; the brief says 18. The filesystem count is authoritative for this audit.
- Reference screenshots: `design/references/stitch/` (23 generated PNGs, one per HTML export).
- Capture manifest: `design/references/stitch/capture-results.json`.
- Capture method: Playwright-managed Chromium CLI, full-page capture at `390x884` CSS pixels.
- Asset note: the Stitch exports request Tailwind from `cdn.tailwindcss.com`, Cairo and Material Symbols from `fonts.googleapis.com`; captures succeeded, but the references remain network-dependent and are not production assets.
- Stitch design-system documents: `design/stitch/design_system_faac02.md`, `design/stitch/tagerly_design_system.md`.
- Product UX documents: `docs/DESIGN_SYSTEM.md`, `docs/COMPONENT_CATALOG.md`, `docs/USER_FLOWS.md`, `docs/UX_SCREEN_SPECIFICATIONS.md`.
- Flutter design system: `lib/design_system/theme/`, `lib/design_system/tokens/`, `lib/design_system/components/`, `lib/design_system/layouts/`.
- Component showcase: `lib/features/showcase/component_showcase_screen.dart` and the debug-only `/dev/showcase` route.

## Design-token comparison

| Area | Stitch export | Approved Flutter/docs token | Audit finding |
|---|---|---|---|
| Primary | `#175CD3` | `#175CD3` | Match |
| Surface/background | `#FFFFFF` / `#F5F7FB` | Same | Match |
| Secondary text | `#5B6A7F` in HTML | `#65748B` in `docs/DESIGN_SYSTEM.md` and `AppColors` | Reconcile before pixel-fidelity work; docs outrank the export |
| Spacing | 4/8/12/16/20/24/32 | `AppSpacing` has the same scale | Match |
| Radii | 4/8/12/16/20 in the exports | 8/12/16 in `AppSpacing` | 4px and 20px variants are not represented centrally |
| Typography | Cairo 400–800; mobile hero 30px/800 | Bundled Cairo 400–700; display 30px/700 | Approved local font is safe, but exact Stitch weight/hero rendering is not identical |
| Primary action | 52px minimum | `primaryActionHeight = 52` | Match |
| Bottom navigation | 68px | Theme navigation bar height 68 | Match |
| Inputs | 40/44/48/52px by context | Global minimum 52px | Flutter favors accessibility; each reference context needs a deliberate check |

The HTML exports load Tailwind, Google Fonts and Material Symbols from the network. Those are visual references only; production UI must continue using the bundled Cairo assets, Flutter icons and centralized tokens.

## Existing reusable foundation

Implemented in the current worktree:

- Theme/tokens: `TagerlyTheme`, `TagerlySemanticColors`, `AppColors`, `AppSpacing`.
- Actions/feedback: `PrimaryButton`, `SecondaryButton`, `DestructiveAction`, `StatusLabel`, `MoneyCard`, `QuickActionTile`, `EmptyState`, `LoadingState`, `ErrorBanner`, `ErrorState`, `AppFeedback`, `ConfirmDialog`.
- Inputs/lists: `AppTextField`, `MoneyInput`, `QuantityInput`, `AppSearchField`, `PagedList`.
- Phase 4.1 additions already present in the worktree: `DiscountEditor`, `PaymentModeControl`, `PagedPickerSheet`, `StickySaveSummary`.
- Shell: `MainNavigationShell` and `EditorScaffold`.

Still missing as shared, production-ready contracts: `AppTopBar`, generic `PartyPicker`/`ProductPicker` APIs, `FilterChips`, `DateRangeControl`, `InvoiceLine`, `InvoiceEditorLayout`, `LedgerRow`, `TransactionRow`, `CountRow`, `BalanceSummary` and a generic count/history composition. The purchase feature currently owns picker and line variants; do not extract policy flags into a universal editor.

## Stitch-to-Flutter screen mapping

Reference screenshots are generated from the corresponding approved HTML export and committed under `design/references/stitch/`. All captures use the same `390x884` viewport; see `capture-results.json` for the exact source and output path.

| Stitch HTML | Intended UX/S-ID | Intended Flutter screen | Existing implementation | Reuse / missing states | Status |
|---|---|---|---|---|---|
| `01_splash/code.html` | Boot/onboarding precursor | App bootstrap | Platform launch resources only; no custom Flutter splash | Shell loading/recovery state | Reference only |
| `02_activation/code.html` | S01 activation | Activation | `lib/features/activation/activation_screen.dart`, `/activation` | Offline signed-license validation, device/install binding, error/loading | Connected compact state |
| `03_home/code.html` | S03 home | Home dashboard | `lib/features/home/home_dashboard_screen.dart`, `/home` | `MoneyCard`, `QuickActionTile`, `StatusLabel`, recent document and latest cash-count read models | Connected visual-validated |
| `04_products/code.html` | S10 inventory, S17 product edit | Products | `products_screen.dart`, `product_form_sheet.dart`, `/inventory` | Search, bounded paging, create/edit, current stock, units, price tiers and recent movement detail | Connected compact state |
| `05_customers/code.html` | S12/S18 parties | Accounts/customer list | `accounts_screen.dart`, `/accounts` | Party rows, balances, search, empty/error, detail navigation | Connected compact state |
| `06_statement/code.html` | S13 statement | Party statement | `AccountDetailScreen`, `/accounts/:id` | Customer statement and supplier history bounded reads, party details/edit and balance actions; date filtering remains follow-up | Connected compact state |
| `07_new_sale/code.html` | S04 sale | Sale editor | `lib/features/sales/sale_editor_screen.dart`, `sale_editor_controller.dart`, `/sales/new` | Licensed price-list/product/customer reads, invoice lines, payment, discount and atomic `SalePostingCommand` | Connected visual-validated |
| `08_purchase/code.html` | S05 purchase | Purchase editor | `purchase_editor_screen.dart`, controller, supplier/product sheets, `/purchases/new` | Shared editor components, supplier balance, latest-price lines, compact discount/payment group and atomic posting | Connected visual-validated |
| `09_collection/code.html` | S06 collection | Collection editor | `quick_money_editor.dart`, `/collections/new` | Party picker, money input, resulting balance, licensed atomic save/error | Connected |
| `10_expense/code.html` | S07 supplier payment / S16 expense | Money operation editor | `quick_money_editor.dart`, `expense_editor_screen.dart`, `/supplier-payments/new`, `/expenses/new` | Supplier payment and expense category variants, validation, licensed atomic save | Connected compact state |
| `11_return/code.html` | S08 return | Return editor | `lib/features/returns/return_editor_screen.dart`, `return_editor_controller.dart`, `/returns/new` | Purchase/sale source picker, supplier identity, remaining quantities, return-all proposal, refund/credit settlement and atomic return commands | Connected visual-validated |
| `12_vehicle_stock/code.html` | S10/S19 vehicle stock | Stock/location view | `products_screen.dart`, `/inventory` | Current available quantity, unit, latest purchase price, bounded search/paging; V1 uses the approved default vehicle/location | Connected compact state |
| `13_stock_count/code.html` | S09 count | Stock count editor | `reconciliation_screen.dart`, `/reconciliation` | Count rows, blank-vs-zero, review save and typed errors | Connected compact state |
| `14_cash_count/code.html` | S09 count | Cash count editor | `reconciliation_screen.dart`, `/reconciliation` | Expected/actual/difference, explicit review save | Connected compact state |
| `15_reports/code.html` | S20 reports | Reports overview | `reports_screen.dart`, `/reports` | Real profit/operations/product-profit reads, bounded product list, loading/error/empty | Connected compact state |
| `16/code.html` | S20 item profit | Item profit detail | `reports_screen.dart`, `/reports` | Tappable bounded product-profit rows open net sales, COGS, sold quantity and gross-profit detail from `ProductProfitPage` | Connected compact state |
| `17_settings/code.html` | S22 settings/S27 setup | Settings | `settings_screen.dart`, `/settings` | Activation status, reports/reconciliation navigation, honest backup capability note | Connected compact state |
| `18/code.html` | S23 backup/S24 recovery | Backup/restore | `backup_restore_screen.dart`, `/backup` | Encrypted manual/automatic status, preview, confirmed restore and typed failure states | Connected compact state |
| `19_transactions/code.html` | S11 operations | Transactions | `operations_screen.dart`, `/operations` | Bounded typed document history, filters, date grouping, compact rows and detail navigation | Connected compact state |
| `20/code.html` | S14 detail/S26 correction | Document detail | `purchase_detail_screen.dart`, `operation_detail_screen.dart` | Purchase and sale line details plus truthful header details for collections, payments, expenses and returns; correction actions remain gated | Connected read-only |
| `21/code.html` | S15/S21 count review | Count history/review | No dedicated history route | Current reconciliation editor exposes review/stale/settlement state; historical count browsing remains an approved follow-up and is intentionally not claimed as implemented | Partial — follow-up |
| `22/code.html` | S12/S13 supplier account | Supplier account | `AccountDetailScreen`, `/accounts/:id` | Supplier balance, statement rows, edit and supplier-payment action; date filtering remains follow-up | Connected compact state |
| `23/code.html` | S25 quick add/states | Shared picker/feedback states | `PagedPickerSheet`, customer/supplier pickers, `party_form_sheet.dart` | Customer and supplier quick-add, loading, empty, error and validation states | Connected compact state |

## Current purchase-screen audit

## Phase 6 acceptance mapping update

The classifications above were rechecked against the actual Flutter routes and
production read/write boundaries during Phase 6. A route or screenshot was not
counted as implementation by itself: activation and backup now point to the
connected encrypted workflows, inventory points to the real bounded product
stock read, and item-profit detail is interactive. Count history/review remains
the only approved reference in this table without a dedicated historical list;
the existing reconciliation editor still owns the live review and settlement
workflow.

`lib/features/purchases/purchase_editor_screen.dart` is the best first validation target because it is connected to the licensed session and real posting contract. It already composes `EditorScaffold`, supplier/product pickers, quantity/price inputs, `DiscountEditor`, `PaymentModeControl`, `StickySaveSummary`, typed failure localization and retry-preserved operation identity. Its business logic and posting boundary must remain unchanged during visual refinement.

The purchase reference is `design/references/stitch/08_purchase.png`. The Flutter implementation now presents the same primary hierarchy at the reference viewport: supplier card, product search affordance, purchase lines, discount/payment surfaces and a fixed save summary. The supplier-reference field and 44px controls remain deliberate adaptations: the current posting contract cannot persist a supplier reference, and Tagerly keeps the approved 48dp minimum touch target for production controls. Latest-price context is shown from the existing product read model.

## Repeatable visual-verification workflow

1. Resolve the row in this mapping and open its actual `code.html`.
2. Record the reference viewport and inspect HTML tokens/layout; do not copy Tailwind or static business values.
3. Render the Flutter route at the same logical viewport, first at 390x884 and then at 320/360/412dp.
4. Capture the Flutter screenshot and compare hierarchy, spacing, typography, RTL order, touch targets, keyboard/footer behavior and long Arabic values.
5. Check loading, empty, error, disabled and pending states using real typed contracts or test-only fakes.
6. Run the relevant widget/functional tests and record visual inspection separately from device validation.

## Purchase visual artifacts

- Flutter render at the reference viewport: `artifacts/visual_qa/purchase/purchase_flutter_390x884.png`.
- Reference/Flutter comparison: `artifacts/visual_qa/purchase/purchase_side_by_side.png`.
- The Flutter artifact is produced by the connected purchase widget test through Flutter's golden matcher. The test explicitly loads the committed Cairo font assets; Android/profile rendering is still a separate device-validation step.
- A Chrome render was attempted but is unavailable for this repository: web support is not configured and the imported SQLite layer requires `dart:ffi`. No web-specific code or dependency was added to bypass that boundary.

## Audit conclusion and blockers

- Recommended first screen: **S05 purchase (`08_purchase`)**; Phase 2 now also has connected Home, Sale and Return editor routes with deterministic visual artifacts.
- The 23 reference screenshots are generated and committed from the approved HTML sources. Purchase, Home, Sale and Return routes have Flutter renders and side-by-side artifacts; Android/profile typography and device parity remain unverified.
- The working tree contains user-owned Phase 4.1 changes; this audit did not reset, rewrite or redesign them.
- `flutter analyze` currently exits 1 for the repository baseline: 37 deprecation infos from the Flutter 3.50 migration surface; there are no analyzer errors or warnings in the Phase 2 code.
- The shell/showcase, Phase 2 core-screen and connected Phase 4.1 purchase widget tests pass in the targeted run. The purchase test now also validates Cairo-loaded visual output.
- Android/device rendering, APK build and TalkBack validation remain unverified in the current environment.

## Phase 2 core-screen visual artifacts

- Home: `artifacts/visual_qa/home/stitch-reference.png`, `flutter-actual.png`, `comparison.png`, `visual-differences.md`.
- Sale: `artifacts/visual_qa/sales/stitch-reference.png`, `flutter-actual.png`, `comparison.png`, `visual-differences.md`.
- Return: `artifacts/visual_qa/returns/stitch-reference.png`, `flutter-actual.png`, `comparison.png`, `visual-differences.md`.

## Phase 2.1 corrected visual artifacts

- Home: `artifacts/visual_qa/corrected/home/`.
- Purchase: `artifacts/visual_qa/corrected/purchase/`.
- Sale: `artifacts/visual_qa/corrected/sales/`.
- Return: `artifacts/visual_qa/corrected/returns/`.

## Phase 3 visual artifacts

- The Phase 3 remaining-screen widget test is `test/widget/phase_3_remaining_screens_test.dart` and captures all routes at 390x884 with local Cairo and Material icon fonts.
- Home, purchase, sale and return refreshed artifacts plus the new operations, accounts, reports, reconciliation and settings captures are under `artifacts/visual_qa/v2/`.
- The v2 captures use the corresponding Stitch references for hierarchy comparison. The new routes are validated for compact RTL layout and real repository states; Android/profile device parity remains unverified because no Android device is connected.

## Phase 3.2 compact density artifacts

- Final compact-v4 captures are intentionally flat in one folder: `artifacts/visual_qa/compact-v4/`.
- Home: `home-320x884.png`, `home-360x884.png`, `home-390x884.png`, `home-430x884.png`.
- Operations: `operations-390x884.png`.
- Editors: `purchase-390x884.png`, `sale-390x884.png`.
- The Phase 3.2 widget evidence uses real bounded repository fixtures, including 20 operation rows and ten-line purchase/sale editors. It is evidence of the rendered Flutter implementation, not a claim of final Stitch pixel approval.

## Final targeted correction artifacts

- Fresh full-viewport evidence is under `artifacts/visual_qa/final-corrections/`.
- The final correction test covers Home widths 320/360/390/430, 200% Home text scale, full Operations with bottom navigation and date groups, ten-line Purchase/Sale partial-payment editors, and a populated Return editor.

## Final targeted correction artifacts

- Fresh full-viewport evidence is under `artifacts/visual_qa/final-corrections/`.
- The final correction test covers Home widths 320/360/390/430, 200% Home text scale, full Operations with bottom navigation and date groups, ten-line Purchase/Sale partial-payment editors, and a populated Return editor.

The captures use deterministic fixtures posted through the production repositories. The visual test explicitly loads the bundled Cairo weights and local Material icon font so golden output cannot silently replace glyphs with tofu squares.
- The core-screen widget test loads the committed Cairo font assets before capture. The deterministic return capture intentionally stops before source selection because no posted source document is fabricated.

## Phase 4 implementation and evidence

- Master-data coverage now includes product create/edit/detail and party create/edit/detail on the licensed read/write repositories; no accounting formulas or posting rules were changed.
- Operations keeps bounded search, pagination, date filtering and compact rows. Purchase details remain on the existing screen; sale details use the production sale read model; other operation types show truthful document header details.
- Reports now expose the existing dashboard cash, customer due, supplier owed and inventory-value read models in addition to period totals. Settings continues to state backup capability honestly; backup/restore UX remains Phase 5.
- Current full-viewport captures copied from the inspected Flutter renders are under `artifacts/visual_qa/phase-4/` with a timestamp manifest. They are evidence captures, not Android/device claims.
