# User Flows & Information Architecture

**Product:** Generic mobile sales, distribution, inventory and accounts app (working name undecided)  
**Version:** 0.1 — proposed UX baseline, pending product owner approval  
**Source of truth:** `BUSINESS_REQUIREMENTS.md` v0.1 (BR, WF, UX, SAL, PUR, PRT, DATA, PERF, SEC, BKP, UPD). Business rules prevail over this design.  
**Scope:** Android phone first, offline, Arabic RTL first. Windows is a future platform, not a design deliverable now.

## 1. UX contract

- One real-world operation = one user action, one form and one save whenever practical. Internal inventory and financial effects are automatic and atomic. Never require manual posting, separate loading, shift opening, or daily balance re-entry.
- Default the sole warehouse (vehicle for first customer), cashbox, date, document ID and usual supplier. Default price list by customer or last choice; keep it visibly editable. No internet dependency for work.
- Target users include people with limited literacy and technical experience. Short Arabic verbs, familiar icons with labels, direct quantities, no accounting jargon in routine workflows.
- On save: immediately show pending feedback; acknowledge success only after durable commit. On failure retain draft. Double tap/retry cannot duplicate records.
- No mandatory confirmations for normal save, no forced post-save share or print, no navigation to an internal ledger. Confirm destructive/reversal/restore actions and exceptional discrepancies.
- Returning from picker/search preserves draft and focus; hardware back does not silently discard meaningful changes. Drafts carry no stock or monetary effects.
- Targets (not measured results): simple sale of three known items in 10–15 s; normal invoice durable save P95 <=200 ms on agreed low-end hardware; 60 Hz responsiveness. Verify with field testing, not just emulator.

## 2. Information architecture

Proposed four persistent bottom destinations (RTL order: Home on right). Transaction editor is a focused full-screen route, not a wizard. Secondary destinations reachable via clear labels, not icon-only menus.

| Destination | Contents | Frequent shortcuts |
|---|---|---|
| الرئيسية | Cash now, today's net sales, total customer debt, last count status; recent transactions | بيع، شراء، تحصيل، جرد; دفع للمورد and مرتجع directly accessible, not buried |
| العمليات | Unified transaction history; filter by type and period; invoices, receipts, returns, expenses, adjustments | New sale/purchase; reopen original document |
| البضاعة | Current quantity by item and unit; search; item movements; counts history | Add product, stock count, supplier return |
| الحسابات | Customers, suppliers, cash and balances | Collect, pay, expense, statements |

Reports and settings: labelled shortcuts from Home and the relevant destination; proposed header **التقارير** and **الإعدادات** via clear accessible text/label. Reports not a mandatory daily step. Settings: business details, units, price lists, opening balances, security, backups, activation and updates. First run differs from daily operation.

## 3. Flow notation

Each arrow represents a visible user action or navigation, not a database transaction. Optional pickers and expanded fields are overlays/inline where feasible. A chosen record may be prefilled. Counts of steps below are semantic actions, not guaranteed tap counts; number of item selections/typed digits varies.

### UF-01 First run and activation (SEC-001/MD-001)

`Launch → Activate (copy/share device request → paste signed license) → Business name + currency/defaults → Home`

- Activation is offline; the user obtains a device-bound license from the owner externally. Code entry can accept paste or file import if supported. No repeated activation on each launch.
- Currency EGP and one warehouse/cashbox prefilled; supplier and master data can be added later. Offer optional opening balances and restore instead of requiring full setup before work. Existing backup must not be overwritten silently.
- If already licensed and initialized, open Home directly (or PIN/biometric if enabled). If migration required, a safe recovery screen takes precedence. Invalid license does not erase data.

### UF-02 Purchase / تحميل (PUR-001–004)

`Home: شراء → choose supplier only if needed → select items + quantities (last purchase price suggested) → choose cash/credit/part if needed → save → Home or purchase receipt`

- One purchase screen. No separate loading voucher, warehouse entry or posting step. External supplier reference is optional. Invoice discount collapsed unless needed; amount or percentage. Free units or net received quantity/total recorded in same form (cost rule in business doc).
- The committed purchase increases stock and adjusts supplier/cash together. Receipt confirmation offers optional details/share; no mandatory second action.
- If cash was already paid separately, purchase must not deduct it twice: UI shows unpaid purchase or clear linkage to prior payment as permitted by approved accounting rule.

### UF-03 Sale (SAL-001–005)

`Home: بيع → choose customer → confirm/choose price list → select items + quantities → cash / credit / partial → save`

- Price list visible at top (جملة / نص جملة / تجزئة); customer's preference preselected if available. One tap on a product from recent/frequent list, direct quantity keyboard, plus/minus convenience. Multiple lines in same editor. Search large catalog without loading it all.
- Price, stock availability, line total; discount only if expanded; total and save pinned above keyboard/safe area. Cash default proposed, clearly visible; credit requires customer. Partial reveals amount only. Immediate preview of remaining debt for this invoice; previous debt separate.
- If customer absent, compact inline create name (code auto, address/phone later) returns to invoice without losing draft; anonymous cash sale is optional pending approval. Missing price or insufficient stock blocked with specific remedy. Save creates all effects in one transaction, then optional share/view/new sale.

### UF-04 Collection (customer payment)

`Home: تحصيل → choose customer → amount → save`

Show current debt and expected new balance; one input after choice. Customer detail shortcut preselects customer. Existing debt collection is separate from cash already included in an invoice. Overpayment treated as clear customer credit only if approved; never silently truncate. No product entry.

### UF-05 Supplier payment

`Home: دفع للمورد → select supplier (default) → amount → save`

Show current payable and resulting balance. Payment affects supplier and cash, not stock or expense. If amount is advance rather than debt repayment label it. Any short cash policy must follow approved business rule. No purchase required.

### UF-06 Return to supplier (PRT-001–004)

`Home: مرتجع → للمورد → choose supplier → إرجاع كل البضاعة or enter quantities → check total → save`

- One return form; all available eligible items may be prefilled, editable. User records actual physical return, not an automatic zero operation. Original purchase/cost automatically resolved where unambiguous; ask only when ambiguity affects amount. Cash refund choice if actually received; otherwise supplier credit.
- Show unresolved discrepancies separately; do not zero stock by deleting movements. If discrepancy prevents return, link to relevant count/review; avoid forcing daily count on every normal return.
- Next purchase is independent and can be started from success shortcut, not required step.

### UF-07 Customer return

`مرتجع → من عميل → choose customer/original invoice → select returned items/quantity → refund or account credit → save`

Prefill historical price and relevant cost from original sale; allow approved exception only via explicit route. Show condition if damaged and return to saleable stock only if appropriate. Original sale remains accessible. No new sale required.

### UF-08 Daily count (stock + cash)

`Home: جرد → select date/current day (default) → enter physical quantities + cash → see differences inline → save count`

- Single screen with stock and cash sections; if large catalog, search/virtualized rows, only relevant stock plus add unexpected item. Expected, actual and difference per row. Blank is **not zero**; explicit zero or reviewed match. Optional fill expected values only as explicit action and visibly marked; review before save.
- Show stock shortage/surplus and cash discrepancy separately. Store immutable count context/time and expected quantities. Counts do not silently adjust actual ledger. User can review related invoices and resolve difference separately only when needed; zero difference needs no extra confirmation.
- If movements change after count loaded, detect stale snapshot and show refresh/review; do not silently overwrite new baseline. Adjustment requires explicit choice, reason and confirmation; history retains original count and linked resolution.
- Daily count not mandatory to open or close a sales day. Continue across days. Prior counts searchable by date and status.

### UF-09 Expense

`الحسابات / Home quick action → مصروف → amount + category → save`

Category defaults to recent, notes optional. Cash decreases and expense recorded. Supplier payment, owner withdrawal and expenses have different accounting effects; expose clear terms and separate rare actions.

### UF-10 Customer statement

`الحسابات → customer → current balance + first page of transactions → filter dates (optional) → tap transaction or share statement`

Display running balance and invoice/collection/return labels; prior balance separate. Open original transaction directly and return retaining scroll/filter. Export is optional background work, never part of invoice save.

### UF-11 Stock/product and supplier history

`البضاعة → search item → balance + recent movements → optional date filter → source document`

`الحسابات → supplier → payable/credit + movements → optional date filter → document`

Product management: simple name/unit, purchase/default sell prices (three price tiers), code automatic; additional details collapsed. Add or edit does not retroactively change saved invoices or cost history. Disable instead of delete when referenced.

### UF-12 Monthly results / daily shortage history

`Home or destination → التقارير → month defaults to current → المكسب / المبيعات حسب الصنف / الجرد / الأرصدة → optional filter/share`

Show units sold, actual average net selling price, cost of goods sold and gross profit by item. Separate net profit/expenses/approved loss. Show historical count date, actual vs expected, resolution and related invoices. Don't mix quantities of incompatible units into one total. Show currency and period.

### UF-13 Correct an approved transaction

`العمليات → document → تصحيح / إلغاء → reason + impact preview → confirm → corrected/reversal record`

No hard deletion of posted records. Draft editable freely; committed correction is linked and auditable. Check downstream stock/returns/payments and prevent impossible reversal; offer actionable explanation. Keep original document accessible.

### UF-14 Backup / restore / update

`الإعدادات → النسخ الاحتياطي → احفظ نسخة → choose export location → success verified`

`الإعدادات / first run → استعادة نسخة → select file → enter recovery password → preview/check → confirm → verified restore`

Restore is exceptional and warrants confirmation; preserve current DB, check integrity and migrate temp copy before switch. Separate license for new device. Show last external backup date; local backup not disaster recovery. No forced login; cloud export optional. Automatic backup should not block sale/collection; show simple progress/status and recoverable failure.

`الإعدادات → تحديث التطبيق → optional link/download → OS confirms install → backup + migration if needed → ready`

Manual offline installation of newer signed APK works without in-app updater. Same app identity/signing. Never ask user to uninstall or clear data to update. On migration failure show recovery, no fresh database initialization.

## 4. Navigation edge cases and feedback

| Condition | Expected experience |
|---|---|
| Offline | Full business functionality; no persistent offline banner clutter |
| Empty masters | Contextual add customer/product/supplier; return to origin |
| Low storage / save failed | Explain no record saved, preserve draft if possible, offer retry/storage remedy |
| Double tap / app killed after commit | Resolve operation ID to existing document; no duplicate |
| Price missing / quantity invalid | Inline specific error; focus field |
| Back or phone call | Preserve local draft, offer resume/discard; no partial posting |
| No report data | Clear zero/empty distinction, date/filter visible |
| Large dataset | Paged results, cancel stale searches, no endless global spinner |
| Invalid license | Activation/recovery route; preserve data; backup access policy to be decided |

## 5. UX validation tasks

Observe a representative distributor using a small phone in release build, no network. Ask them to buy 2 products, sell 3 products with one credit/partial sale, collect previous debt, return stock, count cash and goods, find a previous day's shortage, and view a customer statement. Record time, field entries, taps, backtracks, errors, help requests. Repeat with historical data and interruption. Targets are provisional; iterate before locking prototype. No accounting training required for common tasks.

## 6. Decisions still open

Four-tab navigation and defaults are proposed; verify with first customer. Anonymous cash sales, exact cash default, treatment of supplier advances/discounts, ownership vs consignment, costing and return valuation, negative cash policy, count discrepancy settlement and expired-license recovery are pending business approval. Do not invent financial rules in UI prototype. Keep Windows adaptation and multi-device sync out of this release.

