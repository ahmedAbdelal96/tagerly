# Mobile Design System — Blue / Arabic First

**Version:** 0.1 — proposed design tokens, pending approval and prototype validation  
**References:** `BUSINESS_REQUIREMENTS.md`, `USER_FLOWS.md`, `UX_SCREEN_SPECIFICATIONS.md`  
**Design direction:** Light, modern, calm, readable outdoors, minimal, familiar to field distributors. Flutter Material 3 foundation with custom theme. Android phone first; no desktop layouts in current scope. Color blue requested by product owner; exact shades and typeface are proposals.

## 1. Design principles

- Speed and readability before decoration. No gradients, glass effects, heavy shadows, large decorative imagery, animated chart dashboards or network-loaded fonts/assets in core screens.
- One dominant action per screen; use recognizable icons accompanied by short Arabic labels. No hidden gesture required for important operation. Consistent back behavior and focus.
- Business values prominent, not jargon; use whitespace and hierarchy rather than many borders and competing colors. Light theme baseline for field use; optional dark theme after equivalent contrast and readability testing, not a blocker for prototype.
- Use semantic tokens throughout; never hardcode hex values inside feature widgets. Native Material behavior where suitable, no custom control if simple standard control works better.

## 2. Light palette

| Token | HEX | Usage |
|---|---|---|
| primary | `#175CD3` | Main action, selected state, links |
| onPrimary | `#FFFFFF` | Text/icon on primary |
| primaryPressed | `#1246A0` | Pressed main action / emphasis |
| primaryContainer | `#EAF2FF` | Selected backgrounds, soft highlight |
| onPrimaryContainer | `#1246A0` | Text on selected light blue |
| background | `#F5F7FB` | App backdrop |
| surface | `#FFFFFF` | Cards, editor surfaces |
| surfaceVariant | `#EDF1F6` | Subtle secondary areas |
| textPrimary | `#152238` | Main Arabic labels and financial values |
| textSecondary | `#65748B` | Secondary supporting text (white surface; use darker on tinted surfaces) |
| textMutedOnTint | `#49586C` | Secondary text where background is tinted |
| outline | `#C9D3E0` | Decorative dividers/borders only |
| outlineStrong | `#748297` | Interactive input outline / clear boundary |
| success | `#15803D` | Successful action / positive balance indication with label |
| successContainer | `#ECFDF3` | Subtle positive background |
| warning | `#B45309` | Needs review / alert |
| warningContainer | `#FFF4E5` | Warning background |
| danger | `#B91C1C` | Validation, shortage or destructive action |
| dangerContainer | `#FEF2F2` | Error background |
| focus | `#175CD3` | Focus indicator |

Primary blue is a visual identity, not used for every value. Neutral financial figures by default. Green does not mean every cash inflow is profit; red is not automatically every payable. Show text (عجز، زيادة، عليك، ليك) with icons/signs. White on primary and primary text on white are the default action/body pairs. Validate all actual text/background states for contrast; target >=4.5:1 normal text, >=3:1 large text/essential control indicators, including disabled-state usability and outdoor readability. Borders with low contrast are decorative, not the sole way to identify input. Color alone never carries status.

## 3. Dark theme (proposed token starting point)

If included in release, validate independently, not simply invert colors.

| Token | HEX |
|---|---|
| background | `#101827` |
| surface | `#182338` |
| primary | `#8BB5FF` |
| onPrimary | `#102447` |
| primaryContainer | `#203C68` |
| onPrimaryContainer | `#DCEAFF` |
| textPrimary | `#F4F7FC` |
| textSecondary | `#B1C0D4` |
| outlineStrong | `#8798AF` |
| success | `#86EFAC` |
| warning | `#FCD34D` |
| danger | `#FCA5A5` |

## 4. Typography

Proposed Cairo font bundled locally (verify redistribution license and include license notice; ship only required weights). Evaluate actual Arabic numeral legibility with users. Alternative system font if Cairo increases app size or harms readability. No internet font fetch.

| Role | Size (logical px) | Weight | Use |
|---|---:|---:|---|
| Financial hero | 30–32 | 700 | Cash, key balances |
| Page title | 22 | 700 | Main screen |
| Section title | 18 | 600–700 | Group headings |
| Primary body/input | 16 | 400–600 | Main labels, values, typing |
| Button | 16–18 | 600–700 | Short action |
| Secondary body | 14 | 400–500 | Supporting information |
| Caption | 12–13 | 400–500 | Dates/metadata only, not essential action |

Line height ~1.45–1.6 depending on Arabic glyph metrics; use text scale and avoid fixed row heights that clip. Currency and numbers use consistent formatting, logical bidi isolation for code/phone/reference; amount and currency accessible together. Accept Arabic-Indic and Western digits in numeric inputs, normalize internally, show chosen numeral format consistently (default Western digits proposed for financial readability, confirm user preference). Never truncate critical money values; wrap or adapt. Tabular figures if font supports them.

## 5. Layout and tokens

| Token | Value |
|---|---|
| spacing scale | 4, 8, 12, 16, 20, 24, 32 logical px |
| screen gutter | 16 (12 on narrow width where needed) |
| card padding | 12–16 |
| radius small / medium / large | 8 / 12 / 16 |
| primary action height | min 52 (48 absolute touch minimum) |
| input min touch height | 48–52 |
| icon | 24 default; 20 compact; 28–32 daily action |
| touch target | min 48 × 48, even if visible icon smaller |
| motion | 0–180 ms short feedback; respect reduced motion; no artificial save delay |
| elevation | 0–1 subtle; avoid blurred shadows |

Responsive based on available logical width, not phone brand. 320 px narrow: stack rows and money fields; 360–412 normal mobile: two-column home quick actions; larger screens use bounded content with safe spacing, not desktop tables. Keyboard and system insets respected; avoid persistent bottom nav in full-screen editor when competing with save. RTL uses start/end not left/right hardcoding. Test text scale up to 200% where platform permits, with wrapping/reflow. No horizontal scroll for primary operations.

## 6. Core reusable components

| Component | Contract |
|---|---|
| PrimaryButton | Filled blue; one per screen; idle / pressed / pending / disabled / focus; spinner only while actual save pending |
| SecondaryButton | Outline or tonal; optional share, add line, alternate actions |
| DestructiveAction | Red text/outline; confirmation for irreversible or reversal actions; never routine save |
| QuickActionTile | Icon + Arabic verb, large target; blue primary icon, avoid six unrelated brand colors |
| MoneyCard | Neutral/blue prominent number + explicit balance direction and currency |
| SearchField | Clear button, numeric/text search, focus, recent and empty state |
| PartyPicker | Search + recent + simple add, returns ID to origin without losing draft |
| ProductPicker | Search + recent/frequent + price/unit/stock, paged list |
| QuantityInput | Direct numeric entry + optional +/-; supports valid precision; large touch targets |
| PriceTierControl | Three readable segmented options; selected default clear; wrap/use accessible dropdown on small screen |
| PaymentModeControl | كاش / آجل / دفع جزء; only partial reveals amount |
| DiscountEditor | Collapsed zero state; fixed/% mutually exclusive; inline validation |
| InvoiceLine | Name, unit, quantity, price, total; clear remove draft line, not committed delete |
| StickySaveSummary | Net/paid/remaining + single save; adapt to keyboard and narrow screens |
| LedgerRow | Date, movement type, signed value, running balance; open source document |
| StatusLabel | Text + icon; مسودة / محفوظة / يحتاج مراجعة / تمت التسوية / ملغاة |
| CountRow | Expected, actual (blank distinct), delta with text; explicit match/zero |
| EmptyState | One clear explanation + relevant action, no illustrations needed |
| ErrorBanner | Short problem + next action; preserve entered values |
| Snackbar | Non-blocking success with reference, accessible announcement; no fake undo of posted docs |
| ConfirmDialog | Only rare destructive/reversal/restore or material exception; impact preview |
| BottomNavigation | Four destinations with icon+label; keep state between tabs |
| LoadingState | Minimal skeleton/pending indicator; no fixed delays, large animations or blank blocked UI |

## 7. Arabic copy guidelines

| Use | Avoid in daily flows |
|---|---|
| بيع، شراء، تحصيل، دفع للمورد، مرتجع، جرد | ترحيل قيد، حركة مدينة، إجراء إضافة مخزون |
| الفلوس اللي معاك / رصيد الخزنة | النقدية المتاحة للمطابقة المحاسبية |
| ليك عند العملاء / عليك للمورد | ذمم مدينة / دائنة without explanation |
| المتبقي من الفاتورة | رصيد سابق combined without distinction |
| حفظ الفاتورة | اعتماد وترحيل المستند |
| الكمية الفعلية / المتوقعة / عجز / زيادة | Variance without Arabic label |

Use concise Egyptian-friendly Arabic for operational actions but broadly understandable Arabic for commercial reuse. English localization remains future/optional as per BR proposal; never hardcode user-facing strings in business logic. RTL/LTR aware. Examples:

- Success: «تم حفظ الفاتورة رقم 125» (only after durable commit).
- Validation: «المتاح 12 قطعة. قلّل الكمية إلى 12 أو أقل.»
- Failed save: «الفاتورة لم تُحفظ. بياناتك ما زالت موجودة، حاول مرة أخرى.» Only say draft preserved when true.
- Low storage: «مساحة الهاتف غير كافية للحفظ. وفر مساحة وحاول مرة أخرى.»
- Backup: «آخر نسخة خارج الهاتف: 6 ديسمبر» or «لم تحفظ نسخة خارج الهاتف بعد».
- Count: «عجز 2 قطعة — يحتاج مراجعة»، not just red -2.

## 8. Performance-related design rules

Use lazy builders, bounded list queries, stable row keys, scoped reactive updates, avoid rebuilding whole invoice on typing, and keep local preview calculations inexpensive and exact. No network font, image or analytics in core workflows. No automatic PDF export on save. Background work must not compete unboundedly with transaction save; storage/CPU budgets measured. Show real durable save result, not optimistic financial success. Do not add packages just for visual embellishments. Keep Flutter UI independent of DB schema/internal accounting implementation. Release/profile trace validation required.

## 8.1 Phase 3 density and operational scalability contract

Phase 3 applies the following compact mobile contract to daily trader workflows:

- Screen gutters are 12–16dp; repeated controls use 6–8dp gaps; row and compact-card internals use 10–12dp padding.
- App bars stay 48–56dp, standard rows 56–64dp, product rows 56–72dp, and every actionable target remains at least 48dp.
- Titles stay compact at 18–20sp for screen and section headings. Avoid decorative oversized cards, gradients, huge hero numbers, and repeated labels that consume the working viewport.
- Large histories, accounts, products, and report results use bounded repository queries, keyset cursors, lazy builders, stable keys, and visible-row projections. The UI never loads or sums the full history.
- Purchase and sale editors use compact invoice lines, a horizontal three-price selector that degrades safely on narrow widths, a restrained sticky summary, and a green-tinted bonus input only where the business meaning is explicit.
- Empty, loading, error, pending and review states retain the same density and explain the next action in short Egyptian Arabic. Blank count input remains distinct from explicit zero.
- Phase 3.1 adds compact account balance filters, operation search/date/type filters, report periods, human return references, catalog zero-stock reconciliation add, and an explicit review-to-confirm reconciliation step. These remain presentation controls over existing read/posting contracts; they do not create mock data or alter financial policy.
- Phase 3.2 tightens the operational density contract: Home quick actions are vertical icon-above-short-label tiles, purchase/sale/return lines are grouped invoice rows with shared headings, discount/payment controls are collapsed summaries until edited, and sticky summaries keep complete label/value pairs including zero values.
- Phase 3.2 operations use one search field plus one compact period/type row with advanced choices in a sheet. Final compact-v4 captures are kept directly in one folder, `artifacts/visual_qa/compact-v4/`, without screen subfolders.
- Final targeted correction contract: dark gradient surfaces use explicit `onDarkForeground` tokens for every label and amount; invoice lines use one shared equal-width numeric grid for headings and values, with a 48dp product/remove row and line-total cell; sticky summaries render and test net, paid, and remaining amounts for zero, partial, and large values.
- Visual QA records the Stitch reference and the rendered Flutter artifact under `artifacts/visual_qa/v2/`; reference similarity never overrides confirmed business, accessibility, or data-integrity rules.

## 9. Design QA / deliverables before coding

Wireframe S03/S04/S05/S06/S07/S08/S09/S13/S15/S20/S23 and their empty/error/keyboard states. Build clickable prototype of complete daily journey. Test with first user before approval; record revisions and freeze versioned tokens/components. Verify small screen, RTL, text scale, TalkBack, contrast, numeric input, no extra mandatory screen, simple terms, tap/task time. Validate on actual low-end phone later. This file is a proposed design system, not a rendered prototype or implemented Flutter theme. No exact contrast test results or performance measurements claimed here.
