# Tagerly business rules and operation contracts

**Status:** Phase 3.8 opening-balance and safe-correction policies approved for the implemented backend slice; remaining Q decisions stay gated.
**Authority:** `docs/BUSINESS_REQUIREMENTS.md`; decision status in `docs/BUSINESS_DECISIONS.md`.
**Scope:** trader-owned buy-and-resell V1, offline Android, one phone, one user activity.

## 1. Shared rules

### 1.1 Ownership and one-operation behavior

- Q-01 is confirmed: a supplier purchase is the trader's owned inventory. There is no V1 consignment, commission or company-stock engine.
- The user records one real event once. A command writes the document, lines, inventory effect, party/cash effect, canonical financial posting and affected projections in one durable transaction.
- Purchase and payment are economically distinct even when a purchase editor captures both. Sale and collection are likewise distinct; a sale's paid amount is not a second collection.
- Drafts have no stock, balance, cash, ledger or report effect. Posted documents are immutable economic history; corrections are linked reversals/replacements, never deletes.
- A durable success message appears only after commit. A retry first resolves `operation_id`; same canonical payload returns the existing result, while a different payload is an idempotency conflict.

### 1.2 Exact values

- Money is a signed 64-bit integer in currency minor units. The first currency is proposed EGP with 100 minor units per pound; tax/currency scope remains Q-09.
- Quantity is a signed fixed-point integer with an explicit per-unit scale (the current core uses milli-units). Non-fractional products reject fractional quantities; fractional units require an approved conversion/precision rule.
- Cost is stored as a total integer minor amount for a movement/layer, not as a `double` unit truth. Unit cost is a rational derived from total cost and exact quantity. Any allocation uses checked integer arithmetic, deterministic rounding and a residual that preserves total-cost conservation.
- Bounds are checked before multiplication, allocation or database write. Overflow is a validation error, never a wraparound or silent clamp.

### 1.3 Master data

- Products have stable IDs/codes, names, base units and active/inactive state. Historical lines snapshot the name, unit label, conversion and effective prices/costs needed to explain the old document.
- Suppliers and customers use stable party IDs. Multiple suppliers are supported; the first UX defaults to one vehicle/location and one usual supplier without hardcoding either.
- Referenced products/parties/locations are deactivated, not deleted. Duplicate names or phones warn; automatic merging is not allowed.
- Price lists (wholesale, semi-wholesale, retail) are configurable proposals from `MD-003..005`. A line stores the selected historical price and any authorized override; changing a master price never rewrites history.

## 2. Operation contracts

The effects below are contracts, not permission to implement a slice whose Q gate is still open.

| Operation | User inputs and validation | Durable effects | Open decision gate |
|---|---|---|---|
| Opening balance | Party/cash/stock target, signed amount or quantity, effective date, reason; no blank-as-zero; duplicate operation rejected | Opening document, inventory/party/cash entries, balanced opening posting and projections | Q-11; otherwise only test fixtures |
| Purchase | Supplier, lines, quantity, gross price, invoice discount, paid amount/mode, location; quantities >0, discount ≤ gross, paid ≤ net unless approved advance | Owned stock increase, historical purchase lines, supplier payable, cash decrease for paid part, inventory cost and balanced posting | Q-04 for later rebate; Q-14 for non-default locations. Q-01 is confirmed. |
| Sale | Price tier, lines, discount, actual cash paid and optional identified-customer credit use; anonymous only when fully paid; stock available, price/qty bounds, named customer for debt/advance | Stock decrease, historical sale lines, cash increase only for actual cash, customer receivable/credit, revenue and historical COGS posting | Q-05 and approved Phase 3.4 Q-08 subset |
| Customer collection | Customer, amount, date/reference; amount >0, party exists | Cash increase, current customer receivable reduction first, excess as identified-customer credit, balanced posting | Approved Phase 3.4 Q-08 subset; invoice allocation is not required |
| Supplier payment | Supplier, amount, date/reference; amount >0, no hidden purchase; negative cash policy explicit | Cash decrease, supplier payable reduction, balanced posting | Q-02 and Q-08 |
| Purchase return | Supplier, source purchase line(s), actual paid/bonus quantity, supplier credit/refund, location; original price is automatic and cumulative quantity cannot be exceeded | Stock decrease, supplier payable/advance or actual cash refund, exact MWA carrying release, source-linked history; nonzero value variance fails closed | Q-03 safe equal-value subset and costing Q-05 |
| Customer return | Original sale line(s), eligible resalable quantity and refund/credit mode; original price/discount are automatic and cumulative quantity cannot be exceeded | Stock increase with original posted COGS, sales-return history, cash refund or customer receivable/credit effect; damaged goods remain gated | Q-05, Q-08 safe subset and damaged-goods policy |
| Later supplier rebate | Supplier, linked invoice/period, amount, settlement mode, reason; no silent invoice mutation | Separate supplier/rebate document, account settlement and approved inventory/COGS allocation | Q-04 |
| Expense | Amount, active practical category, cash source, date, note; not supplier payment/withdrawal/capital | Cash decrease, business-expense posting, category snapshot and report classification | Phase 3.7 approved; later supplier rebate/reimbursement remains gated |
| Owner withdrawal | Amount, cash source, date and optional note; never a business expense | Cash decrease, owner-equity posting and cash-flow classification; no profit effect | Phase 3.7 approved |
| Cash funding | Amount, source (owner capital or borrowing), cashbox and date | Cash increase and equity/borrowing posting; no revenue/profit effect | Phase 3.3/3.7 approved |
| Profit/report read | Half-open business-date range and optional bounded cursor/filter | Exact historical sales, COGS, expense, reconciliation and practical cash/report totals from rebuildable projections | Phase 3.7 approved; tax/rebate policy remains gated |
| Stock/cash count | Selected location/cashbox, expected projection, actual quantity/balance, blank distinct from zero, review status | Immutable multi-line snapshot; bounded positive-stock/zero-stock reads; no stock/cash or profit effect on save | Phase 3.6.1 owner-approved posting policy |
| Approved count adjustment | Count ID, actual values, explicit confirmation and stale-snapshot check | One linked atomic adjustment document; stock/cash projection and dedicated internal variance accounts update; no party/person effect; count remains unchanged | Phase 3.6.1 approved; exceptional responsibility policies remain gated |
| Correction/reversal | Posted document, reason and dependency/backdate checks; unsafe requests are rejected | Original remains readable; Phase 3.5 writes no correction until the approved linked reversal policy exists | Q-05, Q-06 and period/backdating policy |

### 2.1 Phase 3.8 opening and correction rules

- Opening cash accepts a known nonnegative amount for one cashbox. Zero is a
  no-op; positive cash is an opening fact, not funding, sales or profit.
- Opening stock accepts multiple products, exact unit conversion and a
  trustworthy positive acquisition cost. It never creates a supplier, purchase
  price event or artificial current price. Unknown cost fails closed.
- Opening customer/supplier balances use practical receivable, credit, payable
  or advance directions. They update statements and current balances without
  creating sales, purchases, expenses or profit. Each cashbox, product/location
  and party can be opened only once, independently of operation ID.
- Cancellation and replacement are available only for supported posted
  operations with no dependent return, later affected stock/account activity or
  unsafe current balance. The original stays immutable; a linked reversal and,
  for replacement, a new posted operation are written atomically. Reports use
  one signed adjustment so the original and reversal are not double counted.
- Funding, withdrawal, return and confirmed-reconciliation correction requests
  remain explicitly blocked. Cross-period correction is rejected until a
  broader period/backdating policy is approved.

## 3. Validation and failure behavior

- Validate IDs, active master records, currency, date bounds, quantity precision, price/discount limits, available stock, party/payment direction and stale projections inside the transaction, not only in widgets.
- A failed transaction leaves no partial rows or projection changes. The editor draft remains available for retry when the UI owns it; an unknown result resolves by `operation_id` before another write.
- Low storage, interruption, malformed input, wrong key and migration failure are explicit error states. The app must not initialize a fresh database after a recoverable failure.
- Status uses Arabic text plus icon; color alone never indicates posted, draft, review, shortage or correction.

## 4. Simple mobile workflows

- Purchase: `العمليات → شراء → supplier + lines + discount + payment → حفظ`.
- Sale: `العمليات → بيع → customer/approved cash identity + price list + lines + payment → حفظ`.
- Collection/payment/expense/withdrawal: one focused editor with amount, party/category where needed and visible practical before/after balance; known values are automatic.
- Count: show expected and actual side-by-side; save the snapshot; review and confirm from the same workflow. Blank remains uncounted, zero is explicit absence, and unsupported adjustments stay gated.
- Use existing `EditorScaffold`, `MoneyInput`, `QuantityInput`, pickers, invoice line/summary, `PrimaryButton`, feedback and paged list components. Do not create a universal sale/purchase/return mega-form.

## 5. Acceptance mapping

| Requirement/acceptance | Rule to verify |
|---|---|
| `PUR-001..004`, `AT-01` | Owned purchase enters stock once; paid/unpaid supplier effect is exact; bonus quantity and discount conserve cost |
| `SAL-001..005`, `AT-02..04` | Sale posts stock, revenue, COGS, cash and customer balance once; collection is separate and exact |
| `PRT-001..004`, `SRT-001`, `AT-05` | Return cannot exceed eligible quantity; original history and cost/refund decisions remain linked |
| `REC-001..005`, `AT-06..07` | Blank is not zero; count is immutable; adjustment is explicit and not double-counted |
| `AT-08`, `BR-004` | Repeat tap/unknown result resolves by operation ID; no partial effects |
| `AT-09`, `AT-16` | Core save is offline; failure preserves data and never creates a fresh DB |
| `ACC-001..004`, `PROF-001..003`, `AT-17..18` | Statements/reports use historical snapshots, opening balance and approved cost/rebate policies |

## 6. What is deliberately not a rule yet

Moving weighted average is selected for V1 costing. For the implemented
purchase and sale slices, supplier/customer advances are explicit and negative
cash/stock are blocked. Later rebate allocation, supplier return variance,
shortage responsibility/value beyond the approved trader account, exceptional
party opening offsets, tax treatment, licensing terms and minimum Android/ABI
support remain in `BUSINESS_DECISIONS.md`. A
screen or mockup cannot close them.
