# Tagerly (تاجرلي) — UX Architecture, Flows & Field Simplicity Guide

**Platform:** Android Mobile (Offline-First, Flutter Material 3)  
**Language & Direction:** Arabic-First RTL (`dir="rtl"`)  
**Target User:** Field sales representatives, van distributors, and small traders working one-handed in bright sunlight on economical Android devices.

---

## 1. UX Summary & Core Philosophy

Tagerly is built around a single non-negotiable rule: **one real-world business event equals one fast screen and one tap to save.**  
While the internal engine maintains double-entry accounting, costing rules, vehicle inventory movements, and party ledgers atomically, the user never sees accounting ledgers, posting steps, or multi-step ERP wizards.

- **Zero-Friction Daily Loop:** Every morning/day task (Buy from supplier/factory, Sell to shop, Collect debt, Pay supplier, Return unsold stock, Count cash & goods) is reachable in **1 tap** from the Home dashboard.
- **Smart Defaults Everywhere:** Warehouse (`العربية`), cashbox (`الخزنة`), date, document number, usual supplier, and customer's preferred price tier (`جملة` / `نص جملة` / `تجزئة`) are pre-selected automatically.
- **Thumb-Zone Ergonomics:** Primary save actions sit pinned at the bottom above the keyboard/navigation bar (`min-height: 52px`), while search and selectors sit comfortably within reach.

---

## 2. Information Architecture & Primary Navigation

### Persistent Bottom Navigation (4 Tabs, RTL Order)
1. **الرئيسية (Home — `HomeDashboard.html`):** Live cash on hand (`الفلوس اللي معاك`), today's net sales, total customer receivables (`ليك عند العملاء`), last count status badge, 6 direct daily action tiles, and recent activity preview.
2. **العمليات (Transactions — `TransactionsList.html`):** Unified chronological feed of all sales, purchases, collections, supplier payments, returns, and expenses across 5–10+ years, with multi-year date presets, all-years search, filter chips, and tap-to-open detail/reversal (`TransactionDetail.html`).
3. **البضاعة (Stock & Products — `ProductsList.html` / `VehicleStock.html`):** Live vehicle stock quantities by product, instant search by name/code, quick stock count & supplier return shortcuts, and product catalog management.
4. **الحسابات (Accounts — `CustomersList.html` / `SupplierAccount.html`):** Segmented switch between **العملاء** (with receivables summary) and **الموردين** (with payables summary & supplier discount/settlement), plus quick access to `تحصيل`, `دفع للمورد`, and `مصروف`.

### Secondary & Focused Routes (No Bottom Nav)
- **Full-Screen Task Editors:** `بيع جديد`, `شراء جديد`, `تحصيل`, `دفع للمورد`, `مرتجع للمورد / من عميل`, `مصروف`, `جرد البضاعة`, `جرد الفلوس`. Hiding the bottom bar in editors prevents accidental tab switches and leaves room for the sticky **Save + Totals** bar above the keyboard.
- **Detail, Audit & Sheet Routes:** `TransactionDetail.html` (تفاصيل وتصحيح الفاتورة), `CountHistory.html` (سجل الجرد ومراجعة الفرق), `QuickAddSheets.html` (إضافة عميل / مورد / صنف سريع بدون فقدان المسودة).
- **Header Utilities:** `التقارير` (`ReportsOverview.html` & `MonthlyProfitReport.html`) and `الإعدادات` (`SettingsScreen.html` & `BackupRestore.html`) are accessible via clearly labeled header buttons on Home—never buried in an icon-only hamburger drawer.

---

## 3. Main User Flow Summaries

| Flow | User Journey (Minimum Steps) | Automatic System Effects |
|---|---|---|
| **A. Activation & Setup** | Launch → Copy/Paste Offline License Key → Enter Business Name (EGP & Vehicle prefilled) → Home | Unlocks local DB; no cloud login required. |
| **B. Purchase / Load Stock** | Home `شراء` → Supplier preselected → Tap items + enter qty/cost (optional `+ هدية` / خصم) → Save | +Vehicle Stock, +Supplier Payable (or -Cash if paid). |
| **C. New Sale** | Home `بيع` → Pick Customer (or `+ جديد`) → Confirm Price Tier (`جملة`/`نص جملة`/`تجزئة`) → Tap frequent items + qty → Cash/Credit/Partial → Save | -Vehicle Stock, +Cash (paid part), +Customer Debt (remaining), records COGS & Profit. |
| **D. Collection & Supplier Payment** | Home `تحصيل` / `دفع للمورد` → Pick Party (prefilled if opened from detail) → Enter Amount → Save | +Cash / -Cash, updates running party balance (never classifies supplier payment as expense). |
| **E. Return to Supplier / From Customer** | Home `مرتجع` → Choose `مرتجع للمورد` or `مرتجع من عميل` → Tap `إرجاع كل البضاعة المتاحة لهذا المورد` (or edit eligible qty) → Toggle Cash Refund vs Balance Offset → Save | Updates Vehicle Stock & Supplier/Customer Balance accurately. |
| **F. Daily Reconciliation & History** | Home `جرد` → Tap `مطابق` on matching items, type actual count for differences (`لسه متجردش` if blank) → Enter actual cash → Save → Review in `سجل الجرد` | Saves immutable snapshot; flags `مطابق` / `عجز` / `زيادة` without silently altering ledgers. |

---

## 4. Key UX Decisions & Rationale

1. **Direct Numeric Entry + Stepper Hybrid:** Relying only on `+` / `-` buttons for 60 cartons is painful; relying only on typing for 1–2 pieces is slow. Each quantity control supports direct numeric tap **and** large `+/-` buttons.
2. **Collapsed Optional Complexity:** Invoice discounts (`+ خصم` with `ج.م / %` toggle), notes (`+ ملاحظات`), optional external supplier doc number (`رقم إذن المورد`), and free bonus units (`+ هدية`) are collapsed behind single-tap pills so the 90% standard invoice stays clean.
3. **Explicit Balance Direction, Never Raw Debit/Credit:** Instead of `مدين / دائن` or ambiguous red/green numbers, every balance carries an explicit Arabic phrase: `عليه 4,200 ج.م` (customer owes you) or `له عندك 500 ج.م` (customer advance/credit).
4. **Blank ≠ Zero in Daily Count:** During stock reconciliation, an empty input means `لسه متجردش` rather than `0`, preventing accidental massive shortages if a rep saves mid-count.
5. **Contextual Inline Add:** If a rep is mid-sale and meets a new shop owner, tapping `+ جديد` opens a compact bottom sheet (Name + optional Phone/Address) and returns directly to the draft invoice without losing added items.

---

## 5. Practical Arabic UI Copy Dictionary

| Concept | Approved Field Copy | Avoid (ERP Jargon / Typos) |
|---|---|---|
| Cash on hand | الفلوس اللي معاك | رصيد النقدية بالخزينة |
| Customer receivables | ليك عند العملاء | ذمم مدينة |
| Customer advance / credit | له عندك | رصيد دائن للعميل |
| Supplier payables | عليك للمورد | ذمم دائنة |
| New sale | بيع جديد | إصدار فاتورة مبيعات |
| Purchase / Load stock | شراء جديد | أمر توريد مخزني |
| Collect debt | تحصيل فلوس | سند قبض عميل |
| Pay supplier | دفع للمورد | سداد ذمم دائنة |
| Return goods | مرتجع للمورد / مرتجع من عميل | إشعار خصم مشتريات |
| Vehicle inventory | بضاعة العربية | رصيد المستودع المتنقل |
| Out of stock | نفد | نفذ (typo) |
| Uncounted item | لسه متجردش | لم يُعد |
| Daily reconciliation | جرد اليوم | مطابقة الجرد الدفتري |
| Net profit | صافي مكسبك | صافي الربح التشغيلي |
| Validation (stock) | المتاح 12 قطعة. قلّل الكمية إلى 12 أو أقل. | الكمية المطلوبة تتجاوز الرصيد المتاح |
| Save success | تم حفظ الفاتورة رقم 125 | تم ترحيل القيد بنجاح |

---

## 6. Recommendations for Speed & Low-End Android Performance

- **Pre-computed Balance Projections:** Home KPIs (`الفلوس اللي معاك`, `ليك عند العملاء`, `مبيعات النهارده`) and multi-year statement opening balances read from O(1) summary rows updated inside the atomic save transaction—never summing 500k historical rows on launch.
- **Recent & Frequent Chips:** In `بيع جديد` and `شراء جديد`, display the rep's top 6 most-sold items as 1-tap chips right above the search bar so 80% of invoices need zero typing.
- **No Heavy Visuals:** Zero network fonts (bundle Cairo locally), zero blurred shadows, zero animated charts on Home, and keyset pagination on all transaction/statement lists.

---

## 7. Complexity Critique of Source Documentation

While `BUSINESS_REQUIREMENTS.md`, `USER_FLOWS.md`, and `UX_SCREEN_SPECIFICATIONS.md` are thorough, several areas risk overwhelming a basic-literacy field rep if exposed literally in the UI:

1. **28 Separate Screen IDs (`S01–S28`):** Building 28 distinct navigation destinations creates deep menus. *Simplification:* Consolidate into 4 root tabs + shared reusable editors (e.g., `بيع` and `شراء` share one Invoice Editor pattern; `تحصيل` and `دفع للمورد` share one Quick Money Editor; `جرد البضاعة` and `جرد الفلوس` are accessible side-by-side).
2. **Reconciliation Status Lifecycle (`غير مكتمل / محفوظ للمراجعة / تمت التسوية / ملغى`):** Four formal audit states confuse field reps. *Simplification:* Show two plain states in daily UI—`مطابق` (Matched) and `يحتاج مراجعة` (Needs Review, with a single `تسوية الفرق` action in `سجل الجرد`).
3. **FIFO Batch Selection on Supplier Returns (`PRT-002`):** Asking a rep in a van to pick which historical purchase batch a returned carton came from is unrealistic. *Simplification:* Auto-resolve cost silently when origin is unambiguous, and only show accepted credit value if the supplier gives a different price.
4. **Opening Balances & Capital Accounting (`MD-002`):** Mentioning "رأس المال أو حساب مقابل" during onboarding will stall non-accountants. *Simplification:* Ask only for Business Name during setup, and offer optional "بضاعة وفلوس البداية" inside Settings later.
5. **Reversal / Audit Terminology (`SRT-002`):** Expose only **"تصحيح الفاتورة"** in plain Arabic inside `TransactionDetail.html`; handle the immutable reversal + re-issue entries silently in the database.

