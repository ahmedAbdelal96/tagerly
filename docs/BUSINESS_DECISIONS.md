# Tagerly business decision register

**Status:** Phase 3.3 purchase posting slice recorded; sale, returns, rebates, reports and release policies remain gated.
**Authority:** `docs/BUSINESS_REQUIREMENTS.md` plus explicit owner decisions recorded here.
**Updated:** 7 December 2026

## Decision policy

Each row preserves the original BR Q identifier. A decision is **confirmed** only when the owner has explicitly answered it; a **proposal** is an engineering recommendation for review; **open** means implementation must not guess. A decision blocks only the operations listed in its scope. Stitch coverage labels are visual references and never create or rename BR decisions.

## Confirmed decision

| ID | Original question | Confirmed answer | Evidence and affected requirements |
|---|---|---|---|
| Q-01 | Is supplier loading a true purchase or consignment/amanah stock? | **True purchase. The trader owns the goods and resells them for the trader's account.** V1 is not a commission, consignment or company-owned-stock system. | Owner confirmation in `docs/AGENT_PHASE_2_BUSINESS_DATABASE_ENGINEERING.md §1`; BR `PUR-001..004`, `INV-001`, `PROF-001`; purchase creates owned inventory and a supplier payable/cash effect. |

Consequences of Q-01: purchased quantity and carrying cost enter the trader's inventory; sale creates the trader's revenue and COGS; an unpaid purchase is a supplier payable; payment later settles that payable and is not a second purchase or expense. No parallel consignment ledger or commission calculation is to be designed for V1.

### Phase 3.3 owner approvals

The owner approved the Phase 3.3 scope used by
`docs/AGENT_PHASE_3_3_ACCOUNTING_COSTING_PURCHASES.md`: purchased goods are
owned inventory (Q-01); perpetual moving weighted average is the V1 costing
method (Q-05); ordinary supplier payment is settlement of trader-owned debt;
cash funding is explicit owner capital or borrowing; negative cash and stock
are prohibited; purchases support cash, credit and partial payment; supplier
advances are represented separately and are not silently auto-applied; and a
purchase may use a default active location without a day-opening step. The
approved purchase slice records one practical latest valid commercial price
while keeping net acquisition cost and carrying value internal.

This approval does not authorize sale, collection, returns, rebates, expense,
tax, shortage, licensing, backup UI or general journal editing. Fully paid
anonymous cash sale semantics and customer opening balances are recorded for
the later sale slice but are not implemented here. Exceptional supplier
remittance remains outside V1 until separately defined.

### Phase 3.1 price semantic clarification

For product master/read-model use, the latest actual purchase price is kept
separate from costing: it is the agreed unit price on the newest valid posted
purchase line, selected by effective business time, posting sequence and stable
source ID. Invoice-wide discount/free-quantity dilution belongs to a separate
net/effective-cost value. The source purchase-price fact is immutable and a
reversal recomputes the projection from remaining valid facts. This clarification
does not by itself define a sale workflow; the separate Phase 3.3 owner
approval selects MWA for the later sale slice.

## Remaining decisions and blocking scope

| ID | Exact question from BR | Evidence / current boundary | Recommended resolution to review | Affected operations | Status / owner action |
|---|---|---|---|---|---|
| Q-02 | Is supplier remittance settlement of purchase debt or delivery of collected proceeds? | Ordinary supplier payment is approved as settlement of trader-owned purchase debt; exceptional remittance is not defined. | Keep the normal action **دفع للمورد** as supplier-payable settlement. Do not hide an agency/remittance case in payment. | Supplier payment, cash, supplier statement, reports | **Partially resolved:** ordinary settlement implemented; exceptional remittance remains gated. |
| Q-03 | Is a supplier return valued at net purchase cost or another supplier-agreed value? | BR `PRT-002..003` requires original linkage where possible and records differing supplier value explicitly. | Use the original carrying value as the default proposal, but store supplier credit/refund separately so a difference becomes an explicit variance. Owner must approve variance treatment. | Purchase return, inventory, supplier balance, cash | **Open, blocks returns.** |
| Q-04 | Is a later supplier discount tied to an invoice or a later rebate, and how is it received? | BR `PUR-006..007` confirms manual discount entry and rejects silent invoice edits; allocation to sold/remaining goods is open. | Treat a later rebate as a separate document linked to invoice/period. Evaluate allocation to remaining inventory vs COGS and account-level settlement; do not post until selected. | Supplier rebate, cost pools, COGS, reports | **Open, blocks later-rebate slice.** |
| Q-05 | FIFO or perpetual moving weighted average? | The owner approved perpetual moving weighted average for the V1 costing method. Exact cost pools keep quantity/value and derive issue cost without a rounded stored average. | Use exact MWA for future sale/return slices. Backdated cost-affecting corrections remain gated until their recomputation policy is approved. | Purchase, sale, returns, stock value, COGS, reports | **Confirmed for V1 costing; sale/return implementation remains phase-gated.** |
| Q-06 | Who bears shortage and at what value? | BR `REC-001..005` confirms count snapshots and separate review; liability/value are open. | Save count without financial effect. Offer an explicit approved adjustment whose account, responsible party and valuation are selected by owner; never infer liability from a return or count. | Count adjustment, stock, cash/party balance, profit | **Open, blocks approved shortage adjustment.** |
| Q-07 | Which expenses are trader vs supplier responsibility and how classified? | BR `CASH-003`, `PROF-002` separate expense, owner movement and supplier payment, but responsibility is not final. | Start with trader operating expense categories only after owner confirms; keep supplier-funded amounts as a separate rebate/credit operation, not an expense shortcut. | Expense, cash, P&L, supplier rebate | **Open, blocks expense/report finalization.** |
| Q-08 | Anonymous cash sales, advances and negative cash? | Owner-approved rule for this phase: cash/credit/partial payment is derived from actual paid amount; negative cash is blocked; supplier advances are explicit. Fully paid anonymous cash sales are allowed in the later sale slice. | Implement the approved sale/collection behavior only in its later phase. Do not auto-apply advances or create a negative cash balance. | Sale, collection, cash, customer balance | **Partially resolved:** cash guard and supplier advance behavior implemented; sale/customer edge cases remain later-slice work. |
| Q-09 | Tax/VAT or formal invoice requirements? | BR scope excludes automatic tax/e-invoicing unless separately required. | Record V1 as non-tax invoice only if owner confirms; otherwise define tax fields/rules before document schema. | Documents, totals, reports, export | **Open, release/schema boundary; not a blocker for internal engine design if explicitly out of V1.** |
| Q-10 | Are phone/address mandatory at first party creation? | BR `MD-008..009` makes identity primary and suggests later completion. | Require name/code; keep phone/address optional with visible completeness warning unless owner changes it. | Party master, quick-add, search | **Open, not a financial blocker.** |
| Q-11 | Can customer/supplier opening balances be debit or credit? | Owner approved explicit cash funding sources (owner capital or borrowing) for initialization. Customer/supplier opening directions and labels are not needed by the purchase slice. | Keep party opening-balance import and statement semantics explicit before implementing them; never infer a party direction. | Onboarding, statements, reports, reconciliation | **Partially resolved:** explicit cash funding implemented; party opening balances remain gated. |
| Q-12 | License duration, transfer, support and recovery? | BR `BR-005` confirms device-bound commercial licensing; policy details remain open. | Use offline signed license verification with no private key in app; define transfer/recovery and expired-license data access before release. | Activation, backup/restore, updates, support | **Open, commercial-release blocker; not a business-engine blocker.** |
| Q-13 | Minimum Android, CPU ABIs and encryption library? | Foundation report proves Windows only; Android APK/native packaging is blocked by TLS/device absence. | Select minimum SDK/ABIs only after Android build and encrypted DB tests on agreed low/mid devices. | Database, release, support, performance | **Open, Android/release blocker.** |
| Q-14 | One supplier/location forever or multiple? | BR `MD-010` requires multiple suppliers; one vehicle/default stock location is first UX. | Schema uses stable supplier and location IDs. V1 UI defaults to one location but does not hardcode it; multi-location workflows are deferred until needed. | Masters, purchase/sale, stock, reports | **Partially resolved:** multiple suppliers confirmed; multi-location UX open/deferred. |

## Decision checkpoints before coding

1. Q-05 is selected for V1, but sale/return cost-affecting commands still need their phase scope and tests.
2. Q-02 ordinary settlement and the approved cash guard are implemented; exceptional remittance remains gated.
3. Approve Q-06 before any financial count adjustment.
4. Approve Q-04 and Q-07 before later rebates or expenses are included in profit reports.
5. Confirm Q-09, Q-11 and Q-14 boundaries before freezing document/report schema.
6. Resolve Q-12 and Q-13 before live customer data or commercial release; these do not block pure business-rule tests.

## Traceability

The implementation roadmap gates each slice against this register. `BUSINESS_REQUIREMENTS.md` remains the requirements source; `BUSINESS_RULES.md`, `ACCOUNTING_ENGINE.md` and `DATABASE_DESIGN.md` must link back to the relevant IDs rather than duplicate policy text.
