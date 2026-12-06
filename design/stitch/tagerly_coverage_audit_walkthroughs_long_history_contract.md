# Tagerly (تاجرلي) — UX Audit, Coverage Matrix, Walkthrough & Flutter Handoff

**Scope:** Design refinement & coverage audit of the 23-screen Tagerly mobile UI prototype (`dir="rtl"`, Arabic-first, Flutter Material 3 target).  
**Important Honesty Note:** This workspace contains static HTML/Tailwind prototypes for visual/UX verification on the Stitch canvas. It does **not** contain a Flutter/SQLite runtime; therefore, database latency, keyset paging queries, and atomic double-entry posting are specified below as the **Flutter/SQLite Engineering Handoff Contract** rather than measured runtime benchmarks.

---

## 1. Requirements-to-Screen Coverage Matrix (BR / UF / S-IDs)

| Doc ID | Requirement / Flow | Target Screen(s) | Status | Notes / Unresolved Policy |
|---|---|---|---|---|
| **BR-01 / UF-A / S01–S02** | Splash & Offline License Activation | `SplashScreen.html`, `LoginActivation.html` | Covered | Single-step license paste + Business Name; EGP & Vehicle prefilled. |
| **BR-02 / UF-Home / S03** | Home Dashboard & 6 Daily Actions | `HomeDashboard.html` | Covered | Live cash, today's sales, receivables, count status, 6 1-tap actions, recent feed. |
| **BR-03 / UF-B / S08** | Purchase / Load Stock (`شراء جديد`) | `NewPurchaseInvoice.html` | Covered | Auto-adds stock; optional `رقم إذن المورد`, `+ هدية`, `ج.م / %` discount, cash/credit/partial. |
| **BR-04 / UF-C / S07** | New Sale Invoice (`بيع جديد`) | `NewSaleInvoice.html` | Covered | 3 tiers (`جملة/نص جملة/تجزئة`), frequent chips, `+ جديد` customer, expanded discount, clear balance split (`السابق / المتبقي / الإجمالي`). |
| **BR-05 / UF-D / S09** | Customer Collection (`تحصيل فلوس`) | `CollectionPayment.html` | Covered | Fast amount entry, prefilled when opened from customer detail, before/after balance. |
| **BR-06 / S10** | Supplier Payment & Expenses | `ExpenseEntry.html` | Covered | Separate `دفع للمورد` (with supplier picker & before/after balance) vs `مصروف تشغيل`. |
| **BR-07 / UF-E / S11** | Supplier & Customer Returns | `ReturnToFactory.html` | Covered | Generic `مرتجع للمورد` + `مرتجع من عميل`, `إرجاع كل البضاعة المتاحة لهذا المورد`, cash vs balance offset. |
| **BR-08 / S04 / S12** | Products Catalog & Vehicle Stock | `ProductsList.html`, `VehicleStock.html` | Covered | `نفد` stock badge, search by name/code, quick count/return shortcuts. |
| **BR-09 / S05 / S06** | Customers, Suppliers & Statements | `CustomersList.html`, `CustomerStatement.html`, `SupplierAccount.html` | Covered | `له عندك` advance copy, multi-year presets (`2021–2026`), supplier discount (`خصم من المورد`). |
| **BR-10 / UF-F / S13–S14** | Daily Stock & Cash Count + History | `DailyStockCount.html`, `DailyCashCount.html`, `CountHistory.html` | Covered | Blank = `لسه متجردش`, `إضافة صنف موجود ولم يظهر`, cash breakdown, immutable count history & `تسوية الفرق`. |
| **BR-11 / S19–S21** | Unified Transactions & Invoice Correction | `TransactionsList.html`, `TransactionDetail.html` | Covered | Multi-year feed, keyset paging states, `تصحيح الفاتورة` (reversal + re-issue). |
| **BR-12 / S22** | Contextual Quick-Add Sheets | `QuickAddSheets.html` | Covered | Inline add customer / supplier / product without losing draft invoice. |
| **BR-13 / S15–S18** | Reports, Monthly Profit, Settings, Backup | `ReportsOverview.html`, `MonthlyProfitReport.html`, `SettingsScreen.html`, `BackupRestore.html` | Covered | Plain-Arabic P&L, local/Drive backup & restore states. |

### Open Accounting & Business Policy Questions (Requires Owner Sign-Off Before Implementation)
- **Q-01 (Costing Method):** Weighted Average vs. strict FIFO for purchase bonus (`+ هدية`) and unit cost updates.
- **Q-02 (Supplier Return Valuation):** Exact credit price when returning items bought across multiple historical batches at different costs.
- **Q-03 (Customer Return Eligibility):** Maximum days allowed for return without original invoice link.
- **Q-04 (Overpayment / Advance Policy):** Whether customer overpayment (`له عندك`) is allowed on all invoices or restricted to `تحصيل`.
- **Q-05 (Void vs. Correction Window):** Whether `تصحيح الفاتورة` is allowed after a closed daily count (`تم الجرد`).
- **Q-06 (Cash Shortage Write-off):** Which account absorbs unresolved cash/stock shortages after `تسوية الفرق`.
- **Q-07 (Decimal Quantities):** Which units (`كيلو` / `لتر`) permit decimals vs. integer-only (`كرتونة` / `علبة`).
- **Q-08 (Supplier Discount Timing):** Whether `خصم من المورد` reduces inventory cost or posts as other income.
- **Q-09 (Multi-Currency / Tax):** Confirmed out of scope for v1 (EGP only, tax-exempt field trade).

---

## 2. Walkthrough & Interaction-Count Report (8 Core Journeys)

| Journey | Path | Taps (Happy Path) | Typing Required | 320–412px & Keyboard Notes |
|---|---|---|---|---|
| **1. New Sale (2 frequent items, cash)** | Home → `بيع جديد` → Customer → 2 Chips → `حفظ الفاتورة` | **5 taps** | 0 chars (optional qty tap) | Sticky bottom bar stays above IME; 2-column grid & flex-wrap chips prevent horizontal scroll at 320px. |
| **2. New Purchase (with `+ هدية`)** | Home → `شراء جديد` → Tap item → `+ هدية` → `حفظ الفاتورة` | **5 taps** | Qty + bonus digits | Supplier preselected; optional `رقم إذن المورد` collapsed/optional. |
| **3. Customer Collection** | Home → `تحصيل` → Customer → Amount → `حفظ التحصيل` | **4 taps** | Amount digits | Quick amount chips (`100`, `500`, `الباقي كله`) reduce typing. |
| **4. Pay Supplier** | Home → `مصروف / دفع` → `دفع للمورد` → Supplier → Amount → Save | **5 taps** | Amount digits | Explicitly separated from operating expenses (`مصروف`). |
| **5. Return All Unsold to Supplier** | Home → `مرتجع` → `إرجاع كل البضاعة المتاحة لهذا المورد` → Save | **3 taps** | 0 chars | Auto-populates only eligible stock for selected supplier; editable before save. |
| **6. Daily Stock & Cash Count** | Home → `جرد` → `مطابق` / actual qty → `جرد الفلوس` → Save | **4–6 taps** | Actual cash / diff qty | Blank stays `لسه متجردش` (never 0); mismatch links to `CountHistory.html`. |
| **7. Find & Correct 2023 Invoice** | Tab `العمليات` → `فترة محددة` (`2023`) / Search → Tap Row → `تصحيح الفاتورة` | **4 taps** | Optional invoice # or name | All-years search + keyset paging; reversal creates audit trail silently. |
| **8. Quick-Add Customer Mid-Sale** | `NewSaleInvoice` → `+ جديد` → Name (+ phone) → `حفظ واختيار` | **3 taps** | Customer name | Returns directly to draft invoice with new customer selected. |

---

## 3. Long-Term Data UX & Flutter/SQLite Handoff Contract (5–10+ Years)

To keep Tagerly fast after 5–10+ years of daily invoices (100k–500k+ SQLite rows) on low-end Android devices:

| Screen | Default Range | Search Scope | Sort & Filter | Paging & Summary Strategy |
|---|---|---|---|---|
| **Transactions (`TransactionsList.html`)** | `النهارده` / `آخر 7 أيام` | All-years FTS5 / indexed search (invoice #, party name, phone) | `created_at DESC, id DESC`; chips: `الكل`, `بيع`, `شراء`, `تحصيل`, `مرتجع`, `مصروف` | **Keyset pagination** (`LIMIT 30` using `(created_at, id)` cursor); no `OFFSET`; show "عرض المزيد" + end-of-history marker. |
| **Customer Statement (`CustomerStatement.html`)** | `الشهر ده` | All-years invoice/receipt search within party | `date DESC, id DESC`; presets: `الشهر ده`, `الشهر اللي فات`, `فترة محددة (2021–2026)`, `كل الفترات` | **O(1) Opening/Closing Balance Projection:** Read period opening balance from monthly/yearly snapshot table, never `SUM()` from day 1. |
| **Supplier Account (`SupplierAccount.html`)** | `الشهر ده` | All-years purchase/payment/return search | `date DESC, id DESC`; tabs for bills, payments, returns, `خصم من المورد` | Same keyset cursor + O(1) supplier balance projection. |
| **Count History (`CountHistory.html`)** | `آخر 30 يوم` | Date / status search | `count_date DESC, id DESC`; filter: `الكل`, `يحتاج مراجعة`, `مطابق` | Immutable snapshot rows; expandable item/cash diff + `تسوية الفرق`. |
| **Reports (`MonthlyProfitReport.html`)** | `الشهر ده` | Month/Year picker (`2021–2026+`) | Chronological months | Pre-aggregated monthly summary table (`monthly_rollups`) updated on transaction commit. |

---

## 4. Complete Screen-to-Route Mapping (23 Screens)

| # | Screen Title | File Path | Flutter Route Name | Bottom Tab |
|---|---|---|---|---|
| 1 | Splash | `screens/splash-screen/SplashScreen.html` | `/splash` | — |
| 2 | Login / Activation | `screens/login-activation/LoginActivation.html` | `/activation` | — |
| 3 | Home Dashboard | `screens/home-dashboard/HomeDashboard.html` | `/home` | `الرئيسية` |
| 4 | Transactions List | `screens/transactions-list/TransactionsList.html` | `/transactions` | `العمليات` |
| 5 | Transaction Detail | `screens/transaction-detail/TransactionDetail.html` | `/transactions/:id` | — |
| 6 | Products List | `screens/products-list/ProductsList.html` | `/products` | `البضاعة` |
| 7 | Vehicle Stock | `screens/vehicle-stock/VehicleStock.html` | `/stock/vehicle` | `البضاعة` |
| 8 | Customers List | `screens/customers-list/CustomersList.html` | `/accounts/customers` | `الحسابات` |
| 9 | Customer Statement | `screens/customer-statement/CustomerStatement.html` | `/accounts/customers/:id` | — |
| 10 | Supplier Account | `screens/supplier-account/SupplierAccount.html` | `/accounts/suppliers/:id` | — |
| 11 | New Sale Invoice | `screens/new-sale-invoice/NewSaleInvoice.html` | `/sale/new` | — |
| 12 | New Purchase Invoice | `screens/new-purchase-invoice/NewPurchaseInvoice.html` | `/purchase/new` | — |
| 13 | Collection Payment | `screens/collection-payment/CollectionPayment.html` | `/money/collect` | — |
| 14 | Expense / Supplier Pay | `screens/expense-entry/ExpenseEntry.html` | `/money/out` | — |
| 15 | Return to Supplier / Customer | `screens/return-to-factory/ReturnToFactory.html` | `/returns/new` | — |
| 16 | Daily Stock Count | `screens/daily-stock-count/DailyStockCount.html` | `/count/stock` | — |
| 17 | Daily Cash Count | `screens/daily-cash-count/DailyCashCount.html` | `/count/cash` | — |
| 18 | Count History | `screens/count-history/CountHistory.html` | `/count/history` | — |
| 19 | Reports Overview | `screens/reports-overview/ReportsOverview.html` | `/reports` | — |
| 20 | Monthly Profit Report | `screens/monthly-profit-report/MonthlyProfitReport.html` | `/reports/profit` | — |
| 21 | Settings | `screens/settings-screen/SettingsScreen.html` | `/settings` | — |
| 22 | Backup & Restore | `screens/backup-restore/BackupRestore.html` | `/settings/backup` | — |
| 23 | Quick-Add Sheets | `screens/quick-add-sheets/QuickAddSheets.html` | `/modals/quick-add` | — |

### Prototype & Export Note
All relative HTML `href` links across the 23 screens are aligned to the folder structure above (e.g., `../transactions-list/TransactionsList.html`). Note that Stitch's canvas **Export → ZIP** packages individual screen assets rather than a single stateful offline SPA, so interactive persistence (saving drafts, live SQLite filtering) is represented as static visual states for Flutter implementation.

