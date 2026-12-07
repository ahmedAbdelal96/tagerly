# Tagerly accounting and inventory engine

**Status:** proposed pure-Dart engine contract; no production posting code is implemented.
**Authority:** `BUSINESS_REQUIREMENTS.md`, confirmed Q-01 in `BUSINESS_DECISIONS.md`, and owner approval for every remaining policy.
**Currency/scale in examples:** EGP minor units (1 EGP = 100 minor units); examples are synthetic.

## 1. Design boundary

The engine is one shared, deterministic Dart module consumed by commands and draft previews. It knows no `BuildContext`, widget, localized string, DAO or route. A command supplies a typed input and a transaction runner; the engine returns a posting plan/read model or a typed failure. The data layer persists the plan atomically.

Q-01 is settled: purchased goods are the trader's inventory. There is no consignment/commission posting path in V1. Costing (Q-05), later rebates (Q-04), return valuation (Q-03), shortage liability (Q-06), cash/advance policy (Q-08), taxes (Q-09) and opening directions (Q-11) remain explicit gates.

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
| Purchase return | Dr Supplier payable or Cash for accepted credit/refund; Cr Inventory for carrying value; explicit variance if values differ | Reduce stock; update supplier/cash; preserve source link | Q-03, Q-05 |
| Customer return, resalable | Dr Sales return/contra-revenue; Cr Cash or Customer receivable for refund/credit; Dr Inventory / Cr COGS using original posted cost | Stock and customer/cash change; original sale remains | Q-05, Q-08, damaged-goods policy |
| Later supplier rebate | Separate Dr Supplier payable/Cash or rebate receivable; Cr approved rebate account, with separate inventory/COGS allocation if selected | Settlement and cost projections update atomically | Q-04 |
| Expense | Dr approved expense account / Cr Cash or payable | Cash and P&L update | Q-07, Q-08 |
| Count snapshot | No journal | Store immutable expected/actual snapshot only | Q-06 not needed to save snapshot |
| Approved count adjustment | Dr/Cr approved loss, gain or responsible party account / opposite Inventory or Cash | Stock/cash/party and P&L update | Q-06 |
| Correction/reversal | Reverse original posting and add replacement in one transaction, linked to source | Rebuild/invalidate affected projections | Q-05/Q-06/backdating policy |

## 4. Costing alternatives — Q-05 remains open

### Candidate A: perpetual moving weighted average

Maintain a quantity/cost pool per product and location. Each receipt increases both; each sale releases a deterministic proportional cost. It is operationally simple for the single default vehicle and avoids exposing lots, but a backdated receipt can change later COGS and requires bounded downstream recomputation.

### Candidate B: FIFO cost layers

Create a cost layer for each receipt/approved return and consume oldest remaining layers on sale. It explains historical purchase batches and supports lot-linked returns naturally, but increases rows, write work and correction complexity. Layer exhaustion, bonus goods and differing supplier return credits still need explicit policy.

The engine contract stores the posted COGS and source allocation so reports do not recalculate history from current product prices. The owner must select one policy after both candidates pass the worked fixtures and a long-history benchmark. No sale implementation may quietly choose one.

### Phase 3.1 experimental MWA proof — not production policy

`lib/business/pricing/experimental_mwa_costing.dart` is an isolated exact
arithmetic experiment for Q-05. It is not imported by application composition
or a posting command. The test fixture receives 100 units at 400 EGP and 100 at
500 EGP, then issues 80 at 600 EGP revenue. It produces 120 units and 5,400,000
minor units of remaining inventory value, releases 3,600,000 minor units as
COGS, and therefore yields 1,200,000 minor units gross profit. The separate
latest actual purchase price is 500 EGP and the remaining MWA average is 450
EGP. BigInt is used for the intermediate allocation; the deterministic floor
remainder rule is experimental and requires owner approval before production.

## 5. Worked end-to-end fixture

The following is an **illustrative assumption set**, not approval of Q-03–Q-08: one product, one default location, one supplier, resalable goods, discount allocated to inventory, proportional integer allocation, no tax, no expense, supplier return credit equals carrying value, customer return is account credit, and no anonymous/negative-cash exception.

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
- Approved expenses: `0`; count shortage: excluded because it is unresolved; net profit is therefore not reduced by that count.
- Cash movement from the shown events: `+2,000,000 + 1,000,000 - 1,500,000 = +1,500,000` minor. Supplier return is an account credit in this variant, not cash.
- Ending customer receivable: `1,500,000`; ending supplier payable: `1,399,807`; ending inventory: one unit at `38,156` minor.

### 5.3 Required alternative outcomes, not hidden choices

- **Q-03:** if supplier accepts `1,100,000` for the 27 returned units while carrying value is `1,030,193`, the `69,807` difference must be an explicit approved variance/rebate treatment. It must not rewrite the original purchase or silently change COGS.
- **Q-04:** a later `200,000` supplier rebate may be allocated to remaining inventory and historical/current COGS, or recognized as a separate rebate account. Each choice produces different reports and requires owner approval plus a linked document.
- **Q-05:** with multiple receipts, FIFO and moving average can produce different sale COGS and remaining stock value. The fixture is insufficient to choose; add at least two differently priced receipts to the policy test pack.
- **Q-06:** the one-unit count remains a snapshot. One approved policy may debit shortage loss and credit inventory; another may create a responsible-party receivable. Both must retain the count and cannot be implemented until selected.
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

