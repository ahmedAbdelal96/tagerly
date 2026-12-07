# Tagerly accounting and inventory engine

**Status:** Phase 3.8 purchase, sale, collection, exact MWA, safe returns, reconciliation adjustments, expenses, withdrawals, opening balances, safe corrections and historical profit reports implemented; later rebates and release policies remain gated.
**Authority:** `BUSINESS_REQUIREMENTS.md` plus the owner approvals recorded in `BUSINESS_DECISIONS.md`.
**Currency/scale in examples:** EGP minor units (1 EGP = 100 minor units); examples are synthetic.

## 1. Design boundary

The engine is one shared, deterministic Dart module consumed by commands and draft previews. It knows no `BuildContext`, widget, localized string, DAO or route. A command supplies a typed input and a transaction runner; the engine returns a posting plan/read model or a typed failure. The data layer persists the plan atomically.

Q-01 is settled: purchased goods are the trader's inventory. Q-05 is now
perpetual moving weighted average for V1. The production commands implement
purchase, ordinary supplier settlement, explicit cash funding, sale, customer
collection and identified-customer credit usage. Later rebates (Q-04), return
valuation variance (Q-03), exceptional shortage liability beyond the approved trader account (Q-06), taxes (Q-09), party opening
offsets (Q-11) and corrections remain explicit gates. Phase 3.6.1 uses the
owner-approved trader stock-shortage/surplus and cash-variance accounts without
assigning a person or party. Phase 3.8 implements the approved opening and safe
correction subset described below; unsupported correction types remain gated.

Phase 3.8 resolves the approved opening slice with separate cash, stock and
party source facts. Opening values use internal owner-capital/clearing journal
lines and never enter revenue, purchase totals, expense totals or historical
COGS. Supported corrections append a `return_correction` reversal and a
signed report adjustment; replacement posts a new typed operation in the same
transaction. Original documents, source prices and posted COGS remain intact.

## 2. Exact arithmetic and posting convention

- `MoneyMinor` is a checked signed 64-bit minor-unit integer. `QuantityUnits` is a checked signed fixed-point integer with a declared scale; the current core's milli-unit value is suitable for the first engine contract.
- A line stores integer total amounts and exact quantities. A unit price/cost may be displayed as a rational; it is never persisted as a `double` financial truth.
- Invoice discounts are allocated deterministically to lines (proposed: proportional to pre-discount line value, floor each allocation, then distribute the residual by largest remainder and stable line number). The sum equals the document discount exactly.
- A cost pool/layer stores `quantity_milli` and `cost_minor`. Releasing quantity uses checked integer allocation and carries the residual to the remaining pool or final release. The sum of released cost plus remaining cost always equals the original cost.
- Internal journals use `debit_minor >= 0`, `credit_minor >= 0`, and `sum(debit) = sum(credit)` per posting. User-facing statements use simple labels: customer amount owed to trader is positive receivable; supplier amount owed by trader is positive payable.

### 2.1 Latest actual purchase price is not carrying cost

The Phase 3.1 backend foundation exposes a product price snapshot with two
separate concepts:

- `latest_actual_purchase_price`: the actual agreed unit price from the newest
  valid posted purchase line, ordered by effective business time, posting
  sequence and stable source-event ID. Drafts, failed writes and reversed
  price events cannot become the projection source.
- `line_net_amount_minor` plus `received_quantity_milli`: retained source data
  for a future exact net/landed-cost view. It does not overwrite the actual
  agreed unit price and does not rewrite historical sale prices or COGS.

The immutable `purchase_price_events` rows remain available when the latest
projection is recomputed after a reversal. This satisfies the product lookup
requirement without treating a current product price as historical costing.

### Proposed minimal account classes

| Class | Examples | Normal effect |
|---|---|---|
| Asset | cashbox, customer receivable, inventory | Debit increases |
| Liability | supplier payable, approved customer credit/advance | Credit increases |
| Revenue/contra-revenue | sales, sales returns/discounts | Credit / debit respectively |
| Cost/expense | COGS, operating expense, approved shortage loss | Debit increases |
| Equity/other | opening capital, owner withdrawal, approved gain/variance | Policy-specific, always balanced |

The chart is internal and automatically generated from user operations. Normal screens never expose manual journal entry.

## 3. Operation posting matrix

| Operation | Proposed posting/effects | Projection effects | Gate |
|---|---|---|---|
| Owned purchase, unpaid | Dr Inventory at accepted net cost; Cr Supplier payable | Add stock quantity/cost; increase supplier payable | Q-01 confirmed; Q-04/Q-14 as applicable |
| Purchase with immediate payment | Purchase posting plus Dr Supplier payable / Cr Cash for paid amount | Supplier payable is net of settlement; cash decreases once | Q-02 normal-payment boundary, Q-08 cash policy |
| Sale | Dr Cash for paid part; Dr Customer receivable for unpaid part; Cr Sales for net revenue; Dr COGS / Cr Inventory for posted cost | Decrease stock; increase cash/receivable; update revenue/COGS | Q-05, Q-08 |
| Customer collection | Dr Cash / Cr Customer receivable, or approved advance/credit account | Cash and party balance change once | Q-08 |
| Supplier payment | Dr Supplier payable / Cr Cash | Cash decreases and payable decreases once | Q-02, Q-08 |
| Purchase return | Dr Supplier payable/advance or Cash for accepted credit/refund; Cr Inventory for exact MWA carrying value; reject nonzero variance | Reduce stock; update supplier/cash; preserve source line/document link | Q-03 safe equal-value subset, Q-05 |
| Customer return, resalable | Dr Sales return; Cr Cash or customer receivable/credit; Dr Inventory / Cr COGS using original posted cost | Stock and customer/cash change; original sale remains immutable | Q-05, Q-08 safe subset; damaged-goods policy gated |
| Later supplier rebate | Separate Dr Supplier payable/Cash or rebate receivable; Cr approved rebate account, with separate inventory/COGS allocation if selected | Settlement and cost projections update atomically | Q-04 |
| Expense | Dr business expense / Cr Cash | Cash and P&L update once; category label is snapshotted for history | Phase 3.7 owner approval |
| Owner withdrawal | Dr owner withdrawal / Cr Cash | Cash and owner equity movement; never P&L | Phase 3.7 owner approval |
| Cash funding | Dr Cash / Cr owner capital or borrowing | Cash and equity/liability movement; never revenue or P&L | Phase 3.3/3.7 approval |
| Count snapshot | No journal | Store immutable expected/actual/variance and carrying-cost/source snapshots only; save has no projection effect | Q-06 not needed to save snapshot |
| Approved count adjustment | Shortage: Dr stock-shortage expense / Cr Inventory at captured MWA cost. Surplus: Dr Inventory / Cr stock-surplus adjustment at documented acquisition cost. Cash variance: dedicated cash-shortage or cash-surplus variance account against Cash. | Update only the confirmed stock/cash balance; preserve expected/actual/variance, links and immutable count. No customer, supplier or employee balance and no historical COGS rewrite. Missing surplus cost fails closed. | Phase 3.6.1 owner approval; exceptional person-liability treatment remains gated |
| Correction/reversal | Preserve original; Phase 3.5 rejects unsafe/backdated/dependent corrections before writes | No projection mutation until correction policy and dependency checks are approved | Q-05/Q-06/backdating policy |

### 3.1 Opening and correction posting contract

Opening cash debits cash and credits owner capital; opening stock debits
inventory and credits owner capital; customer receivable and supplier payable
openings debit the practical balance and credit owner capital, while customer
credit and supplier advance openings use the inverse direction. These are
internal balanced facts only.

Cancellation reverses every canonical cash, party, stock and journal delta and
creates a linked immutable document. Purchase price events receive a reversal
and the latest-price projection is refreshed. A replacement performs that
reversal and the new ordinary command atomically. Dependency checks reject
later affected activity, linked returns, unsafe balances and unsupported
corrections; no arbitrary MWA replay is attempted.

### 3.2 Historical profit/report contract

The report read model aggregates the immutable posted sales totals, discounts,
source-line COGS, return settlements and approved internal reconciliation
variance facts by business date. It subtracts operating expenses and adds or
subtracts separately identifiable stock/cash variance gains and losses. Current
purchase price, current MWA and later master edits never rewrite a historical
period. The daily aggregate is rebuildable from canonical rows and is updated
inside the same transaction as each financial operation.

## 4. Costing policy — Q-05 selected for V1

### Candidate A: perpetual moving weighted average

Maintain a quantity/cost pool per product and location. Each receipt increases both; each sale releases a deterministic proportional cost. It is operationally simple for the single default vehicle and avoids exposing lots, but a backdated receipt can change later COGS and requires bounded downstream recomputation.

### Candidate B: FIFO cost layers

Create a cost layer for each receipt/approved return and consume oldest remaining layers on sale. It explains historical purchase batches and supports lot-linked returns naturally, but increases rows, write work and correction complexity. Layer exhaustion, bonus goods and differing supplier return credits still need explicit policy.

The engine contract stores the posted COGS and source allocation so reports do
not recalculate history from current product prices. The owner selected MWA;
the Phase 3.4 sale command consumes the same exact pool and stores line COGS.

### Phase 3.3–3.4 production MWA

`lib/business/pricing/moving_weighted_average.dart` exports the production pure
engine used by purchase projections and sale posting. It stores exact
quantity/value, uses BigInt for intermediate multiplication, floors partial
issue cost, and consumes all remaining value on final depletion.
The worked fixture receives 100 units at 400 EGP and 100 at 500 EGP, then
issues 80 at the derived 3,600,000-minor-unit cost, leaving 120 units worth
5,400,000. A rounded average is never persisted. The old experimental class
remains as compatibility evidence for the Phase 3.1 tests.

## 5. Worked end-to-end fixture

The following remains an **illustrative assumption set** for the later
sale/return/report slices. Phase 3.3 approves the purchase-side subset: one
default location, discount allocated to inventory, proportional integer
allocation, no tax/expense in the purchase document, and no negative cash.
Supplier-return valuation and customer-return treatment remain gated.

### 5.1 Transactions and exact conservation

| Step | Exact event | Stock quantity | Inventory cost (minor) | Customer receivable | Supplier payable | Cash delta |
|---|---|---:|---:|---:|---:|---:|
| 1 | Buy 100 paid units × 40,000 minor (EGP 400), receive 3 bonus; invoice discount 70,000 minor (EGP 700). Net cost = 3,930,000. | +103 | 3,930,000 | 0 | +3,930,000 | 0 |
| 2 | Sell 80 units × 60,000 minor (EGP 600); net sale 4,800,000, paid cash 2,000,000, credit 2,800,000. | 23 | 877,573 | +2,800,000 | +3,930,000 | +2,000,000 |
| 3 | Collect 1,000,000 from customer. | 23 | 877,573 | +1,800,000 | +3,930,000 | +1,000,000 |
| 4 | Pay supplier 1,500,000. | 23 | 877,573 | +1,800,000 | +2,430,000 | -1,500,000 |
| 5 | Customer returns 5 resalable units; credit customer 300,000; reverse 190,776 cost under the stated deterministic proportional rule. | 28 | 1,068,349 | +1,500,000 | +2,430,000 | 0 |
| 6 | Count expected 28, actual 27. Save snapshot only; one-unit shortage is not posted. | 28 expected / 27 actual | 1,068,349 | unchanged | unchanged | unchanged |
| 7 | Return the 27 physically remaining units to supplier; illustrative carrying-value credit = 1,030,193. One count shortage remains historical. | 1 | 38,156 | +1,500,000 | +1,399,807 | 0 |

Allocation details:

- Purchase cost per whole unit is `3,930,000 / 103 = 38,155 remainder 35`; the representation is a cost pool, not a rounded unit truth.
- Sale COGS is `floor(3,930,000 × 80 / 103) = 3,052,427`; remaining pool is `877,573`, and conservation is exact.
- Return COGS reversal is `floor(3,052,427 × 5 / 80) = 190,776`; remaining inventory pool becomes `1,068,349` for 28 units.
- Supplier return carrying value is `floor(1,068,349 × 27 / 28) = 1,030,193`; one unit retains `38,156` minor cost. A different residual assignment must still conserve the same total.

### 5.2 Monthly report under the illustrative assumptions

- Net sales: `4,800,000 - 300,000 = 4,500,000` minor.
- Net COGS: `3,052,427 - 190,776 = 2,861,651` minor.
- Gross profit: `1,638,349` minor.
- Approved expenses: `0`; no count-adjustment event is included in this illustrative baseline. A later approved shortage posting would reduce profit through the dedicated internal shortage account.
- Cash movement from the shown events: `+2,000,000 + 1,000,000 - 1,500,000 = +1,500,000` minor. Supplier return is an account credit in this variant, not cash.
- Ending customer receivable: `1,500,000`; ending supplier payable: `1,399,807`; ending inventory: one unit at `38,156` minor.

### 5.3 Required alternative outcomes, not hidden choices

- **Q-03:** if supplier accepts `1,100,000` for the 27 returned units while carrying value is `1,030,193`, the `69,807` difference must be an explicit approved variance/rebate treatment. It must not rewrite the original purchase or silently change COGS.
- **Q-04:** a later `200,000` supplier rebate may be allocated to remaining inventory and historical/current COGS, or recognized as a separate rebate account. Each choice produces different reports and requires owner approval plus a linked document.
- **Q-05:** the owner selected moving weighted average for V1. Sale/return tests must use the exact pool and preserve the posted cost; backdated correction policy remains separate.
- **Q-06:** Phase 3.6.1 uses a trader stock-shortage expense account and captured MWA cost, with no responsible-party receivable. Future person-liability or exceptional responsibility policies remain separate and cannot be inferred.
- **Q-08:** if the customer return reduces cash instead of receivable, cash changes by the refund and the party balance does not; an advance/anonymous sale must use a separately approved account, never a negative unexplained customer balance.

## 6. Invariants and corrections

1. Every posted operation has balanced journal lines and one durable operation receipt.
2. Document net = sum(line gross) − sum(discount) with exact residual allocation; no line total is recomputed from current masters.
3. Inventory quantity projection equals opening quantity plus immutable movement deltas; inventory cost is conserved across receipt, issue, return and approved adjustment.
4. Customer/supplier/cash projections equal their canonical entries and can be rebuilt without changing source history.
5. A duplicate operation with the same canonical payload returns the existing document; a different payload for the same operation ID is rejected.
6. A posted correction creates linked reverse/replacement events. It never deletes the source, double-reverses a return, or silently changes a prior report.
7. A backdated correction marks affected projections/reports for bounded rebuild from the earliest affected date; a period-lock rule remains an owner decision.
8. Count snapshots and unapproved differences never enter COGS, cash, profit or stock projections.

## 7. Engine test contract

Pure Dart tests must cover exact allocation residuals, overflow, negative/blank values, discount caps, payment limits, cost conservation under repeated partial issues, FIFO/average alternatives, return eligibility, stale counts, correction links and idempotency. Real SQLite tests must then prove that one command persists the engine result atomically and that rebuilds match incremental projections.
