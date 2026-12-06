# Mobile UX & Screen Specifications

**Version:** 0.1 — design brief (not implemented)  
**References:** `BUSINESS_REQUIREMENTS.md`, `USER_FLOWS.md`, `DESIGN_SYSTEM.md`. Android-first offline Arabic RTL. No extra accounting workflows exposed.

## 1. Screen inventory

IDs are stable design/QA references, not separate mandatory navigation steps. Editor variants can share one component. P0 = frequent/essential; P1 = supporting screens required where corresponding business scope is included; priority here is UX attention, not a delivery schedule.

| ID | Screen / component | Priority | Main purpose |
|---|---|---|---|
| S01 | التفعيل | P0 | Device request, signed license import/paste |
| S02 | إعداد النشاط | P0 | Minimal one-time defaults / restore |
| S03 | الرئيسية | P0 | Six visible daily actions; essential balances |
| S04 | بيع جديد | P0 | Single editor, customer + price tier + lines + payment |
| S05 | شراء جديد | P0 | Single editor, supplier + quantities + costs + payment |
| S06 | تحصيل | P0 | Customer + amount, live resulting balance |
| S07 | دفع للمورد | P0 | Supplier + amount, live resulting balance |
| S08 | مرتجع | P0 | Supplier/customer variants, linked source, all remaining shortcut |
| S09 | جرد | P0 | Actual stock/cash, differences, save count |
| S10 | البضاعة | P0 | Search, stock balances and item access |
| S11 | العمليات | P0 | Paginated transaction history, filters |
| S12 | الحسابات | P0 | Customers/suppliers/cash with balances |
| S13 | كشف حساب | P0 | Current balance and historical transactions |
| S14 | تفاصيل مستند | P0 | Read-only committed values, share, correct |
| S15 | سجل الجرد | P0 | Historical counts, daily shortage/surplus and links |
| S16 | مصروف | P1 | Amount, category, optional note |
| S17 | إضافة/تعديل صنف | P1 | Unit, purchase and price tiers; more details optional |
| S18 | إضافة/تعديل عميل أو مورد | P1 | Stable code, identity/contact, defaults |
| S19 | حركة صنف / خزنة | P1 | Running balance, paged source-linked movements |
| S20 | التقارير | P0 | Monthly item quantities, cost/sales/profit, balances, daily shortages |
| S21 | مراجعة وتسوية فرق | P0 | Exceptional reconciliation, review and reason |
| S22 | الإعدادات | P1 | Business, lists/units, security, license, backup/update |
| S23 | النسخ والاستعادة | P0 | Backup status, export, verified restore |
| S24 | تحديث/ترحيل/استرداد | P0 | Safe migration progress, error recovery |
| S25 | البحث والاختيار | P0 | Reusable sheet or route, recent items, direct add |
| S26 | التصحيح/الإلغاء | P0 | Committed document reversal with preview |
| S27 | قوائم الأسعار والوحدات والأرصدة الافتتاحية | P1 | Rare setup; not daily workflow |
| S28 | القفل والترخيص | P1 | PIN/biometric if enabled, activation status |

## 2. Home layout (S03)

Mobile layout, RTL, top to bottom:

```text
[اسم النشاط / الرئيسية]               [الإعدادات]
[             الفلوس اللي معاك                     ]
[                   21,500 ج.م                     ]
[مبيعات النهارده]             [ليك عند العملاء]
[       بيع       ]              [      شراء      ]
[     تحصيل      ]              [   دفع للمورد   ]
[     مرتجع      ]              [       جرد       ]
[مصروف]   [التقارير]   [آخر جرد: فرق / مطابق]
[آخر العمليات — عدد محدود، عرض الكل]
[الرئيسية] [العمليات] [البضاعة] [الحسابات]
```

The six daily actions are visible without navigating through module menus. On very short screens scroll naturally; no shrink-to-unreadable. Avoid large chart hero or decorative stock images. Cash balance may be masked with explicit toggle (optional privacy setting). No fake live values; while DB loads use bounded skeleton and accessible loading state. Home summary from consistent projections, not full ledger recomputation.

## 3. Shared invoice editor (S04/S05)

```text
[رجوع]  بيع جديد                            [مسودة]
[اختيار العميل / المورد + الرصيد السابق إن وجد]
[جملة | نص جملة | تجزئة]  (بيع فقط)
[بحث عن صنف / إضافة صنف]
[اسم الصنف                  متاح: ...]
[الكمية (إدخال مباشر) | السعر | المجموع]
[إضافة صنف آخر]   ... list of selected lines ...
[+ خصم] [+ ملاحظات]  (expand only if tapped)
[كاش | آجل | دفع جزء]  [المدفوع if partial]
[الصافي / المدفوع / الباقي من هذه الفاتورة]
[               حفظ الفاتورة                        ]
```

### Input and defaults

| Input | Required? | Default / behavior |
|---|---|---|
| Customer | Required for credit/partial; cash identity per approved rule | Recent list; customer detail prefills |
| Supplier | Yes for purchase | Usual supplier if defined |
| Warehouse/cashbox | Internal | Default hidden unless multiple configured; no loading step |
| Price tier | Sale only | Customer/last tier, visible selection |
| Item + quantity | At least one valid line | Quantity editable directly; keyboard appropriate to unit |
| Unit price | Yes (may be defaulted) | Sale tier or last purchase price; historical value saved |
| Discount | Optional | Zero; amount or percentage, expandable |
| Free units | Optional purchase/sale | Actual received/sent quantities and price total according to approved rule |
| Payment type | Yes | Proposed cash for sale, supplier preference for purchase; visible |
| Paid amount | Only partial | Empty until entered; cash/credit computed |
| External invoice ref/note | Optional | Hidden under additional details |
| Document number/date | Automatic | Date override only deliberate and allowed by correction policy |

### Editor behavior

- Fast item selection with recent/frequent list and search; selected lines stay on form. If adding item from picker, preserve all existing entries. Show available stock for sale and unit beside quantity. Don't require user to use plus/minus repeatedly for large values.
- Recompute preview locally with exact financial rules. Switching tiers updates default-priced lines; warn before overwriting manually edited prices. Show invalid/missing price inline.
- Discount input accepts 0 and caps valid range; reject over-total / >100%, not silently clamp. Paid amount must be nonnegative and within invoice total (advance/excess is separate explicit workflow). Required quantities >0. Decimal quantities only for supported units. Clarify previous balance vs new invoice balance.
- One primary save button. It remains reachable when keyboard open and at 320 logical px; fixed area above safe inset where feasible. If keyboard obscures content, scroll focused input into view. Prevent accidental second save. Save confirmation only after commit; no mandatory PDF or second confirmation.
- When save fails keep draft, show actionable message, re-enable safe retry. If result unknown due to interruption, reconcile operation identifier before retrying. Success returns to origin or short receipt with optional share/new invoice.

## 4. Quick money editors (S06/S07/S16)

- Customer/supplier preselected when launched from account. Show party name, current balance, one numeric amount field autofocus only when no picker is necessary, new balance preview, optional note. Save is primary action.
- Collection reduces customer debt and increases cash. Supplier payment reduces cash and updates supplier account. Expense uses a recognizable category and reduces cash; distinguish owner movements. Show approved overpayment/advance treatment explicitly. Never treat supplier payment as an operating expense.
- Do not display debit/credit terminology in common screens.

## 5. Return editor (S08)

- Two clear entry actions **رجوع للمورد** and **مرتجع من عميل**; if launched from original invoice skip choice.
- Supplier return shows available eligible stock, original cost/credit and editable quantities. **إرجاع كل البضاعة** fills eligible quantities; review then save. No automatic zeroing. Cash refund toggle only when actual cash received. Resolve original reference automatically where reliable.
- Customer return shows original lines/eligible quantities and refund method. Damaged condition only if relevant. If original cost/reference is ambiguous show a targeted field, not a universal wizard.
- Show shortage still unresolved separately; no implicit loss posting.

## 6. Count editor / history (S09/S15/S21)

```text
[جرد اليوم]   [التاريخ]
[البضاعة — بحث]
[الصنف | المتوقع | الفعلي | الفرق]  (stack on small width)
[... relevant items ...]
[الفلوس: المتوقع | الفعلي | الفرق]
[العجز بالقيمة] [الزيادة بالقيمة]
[حفظ الجرد]
```

For small screens item card: name/unit then expected vs actual numeric input then labelled difference. Don't treat blank as zero; explicitly enter zero or mark reviewed match. If expected values visible, use distinct actual input style. Unexpected stock item can be added to count. Cash and inventory results distinct, no mixing units. Save count stores snapshot and status; does not silently post an adjustment. Count can be completed with differences and reviewed later per BR. If zero differences, no additional approval. If user chooses to adjust, show linked history, reason, effect and confirm. Preserve original count after adjustment. Stale snapshot detection on save. History filters date and unresolved status; each opens original movements/fact vs book figures and resolution.

## 7. Lists and details (S10–S14/S19/S25)

- Lists use lightweight rows/cards, not horizontal desktop tables. Item name, unit, available quantity and key price if relevant; customer name, code and balance with direction label; supplier analogue; transaction type/date/party/total/status.
- Search by normalized Arabic name, code, phone where applicable; retain original spelling. Debounce for long search, cancel stale results, bounded page and keyset paging. Search clear accessible; recent data only when query blank. No images required per product.
- Customer detail has prominent **تحصيل** and **بيع** buttons, current balance, history rows with running balance and date filter. Suppliers: دفع/شراء/مرتجع. Tap row opens immutable original document. Statements use approved dates/order, page results; don't calculate entire history on UI thread.
- Document details show historical unit price, quantity, discounts, paid/remaining, date, reference, status, source links. Action menu: optional PDF/share, correct/reverse (not delete). Draft editing available only for drafts.

## 8. Reports (S20)

Default current month; one date filter, no multiple mandatory filters. Cards: صافي البيع، تكلفة البضاعة المباعة، المكسب، المصروفات، العجز المعتمد، صافي المكسب. Clearly distinguish customer receivables, supplier payables and cash from profit. Item report list: sold quantity + unit, average actual net sale and cost, gross profit; tap to see breakdown. Counts daily history and cash discrepancies accessible directly. PDF/Excel optional with progress outside sale transaction, no automatic sharing. Financial terms and values use approved BR rules; pending differences are not booked losses.

## 9. Setup, settings and recovery (S01/S02/S22–S24/S27–S28)

One-time onboarding minimal. No compulsory logo/address/welcome carousel. Add optional opening balances and import later with preview. Product/party codes automatically generated, immutable IDs. Unit/category/price-list editing rare settings. First-run empty states include contextual add, not large forms.

Backup screen shows last successful external/local backup separately, location, create/export, restore, instructions for recovery password. Never promise external backup when only local file exists. Restore preview shows date, activity and version; confirm replacement; preserve current DB until candidate passes validation. Update screen may link official signed APK; migration progress accessible and safe to recover. No uninstall instructions. License activation screen device ID + copy/share request + paste/import license; private signing key never on client. PIN/biometric optional, recovery policies approved separately.

## 10. Accessibility and usability acceptance

- Arabic-first RTL, sensible bidi formatting for currency/Latin codes. Touch targets >=48 logical px; body >=16 logical px default, numeric values prominent; large text and system font scaling without clipping. Use labels with icons and statuses with text, not color alone.
- Test 320, 360, 393/412 logical px, keyboard, landscape/large screen fallback, TalkBack, high text scale, bright outdoor light, one-handed use, low-end phone. Core touch actions should remain reachable without horizontal scrolling.
- Use loading only for actual pending work; no fake progress or fixed delay; compact feedback. Routine success via snackbar plus visible document reference. Inline errors, focus and recovery. Avoid color-only red/green differences.
- Record real task completion and interaction counts. Validate against BR and USER_FLOWS before producing polished mockups. No extra dialogs or stages merely because internal layers exist.

## 11. Proposed decisions / exclusions

Four-tab structure, cash default, simple icons, reports placement and exact labels are proposed, to be tested. S-IDs are not a promise of 28 independently built pages; reusable forms/pickers/variants reduce duplication. Advanced settings, multi-warehouse, Windows, sync, automatic target offers and tax integration remain outside current UX unless approved. Accounting ambiguities remain in BUSINESS_REQUIREMENTS. No visual prototype or benchmark has been created yet.

