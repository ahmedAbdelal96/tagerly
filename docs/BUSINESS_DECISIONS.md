# Tagerly business decision register

**Status:** Phase 3.9 security, permanent activation and simple backup policies are implemented on the host; Android device/release acceptance remains gated.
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

This approval does not authorize returns, rebates, expense, tax, shortage,
licensing, backup UI or general journal editing. Sale and collection behavior
is recorded below for Phase 3.4. Exceptional supplier remittance remains
outside V1 until separately defined.

### Phase 3.4 owner approvals

The owner approved anonymous fully paid cash sales; named customers for credit,
partial payment and customer advances; explicit use of an identified
customer's existing credit without inventing a second cash receipt; and
account-level customer collection with overpayment becoming customer credit.
The same no-negative-cash/no-negative-stock guard applies. The sale stores the
selected price tier, actual price, unit conversion, discount allocation and
historical COGS; presentation contracts expose only practical totals and
balances.

Customer and supplier opening balances remain a documented setup gap in this
slice. The policy approval does not authorize inventing an offset account, so
no opening-balance command was added; explicit cash funding and stock purchase
flows remain the initialization writes.

### Phase 3.8 owner approvals

The product owner approved opening cash, opening stock with a trustworthy
acquisition cost, and customer/supplier opening balances using practical
receivable/credit/payable/advance directions. These facts use internal
owner-capital/clearing treatment, never create sales, purchases, cash funding,
expenses or profit, and are protected by independent duplicate scope guards.
The owner also approved safe same-period cancellation and replacement of
purchase, sale, collection, supplier-payment and expense documents, plus safe
opening cancellation. Reversals are exact, linked and append-only; replacements
reverse and repost atomically. Later dependent activity, returns, unsupported
document types, unsafe cash/stock states and unsettled cross-period policy fail
closed. No manual journal or user-facing accounting choice is introduced.

### Phase 3.9 owner-approved boundary

The product owner approved permanent offline activation bound to one
installation, Android Keystore-backed database-key storage, one best-effort
automatic backup targeting local 02:00, latest-successful-file retention and
manual encrypted export through the Android system share sheet. Automatic and
manual paths share one backup service. Portable restore requires a separate
recovery secret and independent activation on the destination device; cloud,
server, WhatsApp API, configurable schedules and backup history remain out of
scope. Invalid activation or restore never deletes business data.

### Phase 3.5 owner-approved boundary

Phase 3.5 authorizes native multi-line purchase and sales returns with source
line links, full/partial quantities, repeated products, automatic original
price/discount resolution, exact unit conversion, atomic projections and
idempotent operation receipts. Supplier goods rewards continue through the
existing purchase command as free/bonus quantities; no incentive ledger is
created. The implemented safe subset uses MWA for supplier stock release and
posted sale COGS for customer stock return, while keeping commercial settlement
separate from carrying value.

Nonzero supplier settlement-versus-carrying differences, damaged/non-resalable
goods, ambiguous source selection and unsafe/backdated corrections fail closed.
Customer cash refunds require an identified fully paid source sale and
sufficient cash; account-credit returns reduce receivable first and then create
customer credit. No return resets the latest purchase-price projection.

### Phase 3.6 reconciliation boundary

Phase 3.6 implements one backend workflow contract for multi-line stock
snapshots and one for cash snapshots. Stock reads begin with positive on-hand
projection rows and use a bounded normalized search to add active zero-stock
products inline. Actual quantity is the only stock input: blank remains
uncounted and explicit zero means absent. Save is immutable review data only;
confirmation re-reads the current projection, rejects stale snapshots and
confirms zero variance atomically. Shortage carrying cost is calculated with
the existing exact MWA pool for validation, but Q-06 still blocks posting its
adjustment; surplus without a reliable basis and nonzero cash variance remain
gated. No employee or other party is assigned responsibility. Cash expected
value comes from the current cash projection and nonzero adjustment remains
gated under the unresolved cash-count policy.

### Phase 3.6.1 approved reconciliation adjustments

The product owner approved the Phase 3.6.1 adjustment policy. A shortage is
posted to the internal stock-shortage expense account at the immutable MWA
snapshot cost; a surplus uses documented acquisition cost, then latest valid
commercial base-unit purchase price as the approved fallback, and fails closed
when no reliable cost exists. Cash shortages and surpluses use dedicated cash
variance accounts. Neither stock nor cash variance creates a party balance or
employee liability, and no prior sale COGS is rewritten. Each confirmed
adjustment is atomic, idempotent, stale-safe and linked to the immutable count.

### Phase 3.7 owner approvals

The product owner approved the Phase 3.7 expense, withdrawal, funding,
reconciliation and profit-reporting policies. Ordinary trader operating
expenses reduce cash and profit once; owner withdrawals reduce cash and owner
equity but never profit; funding is capital/borrowing cash movement and never
revenue; collections and supplier payments remain settlement movements; and
purchase cost is recognized through historical sale COGS rather than at
purchase time. Reconciliation losses and gains remain separately identifiable
internal variance movements. The implementation seeds simple operating
categories, snapshots the category label on each expense, and keeps all
valuation and journal terminology internal.

Reports use the half-open business-date range `[start, end)`, immutable posted
prices and COGS, exact minor-unit arithmetic, bounded keyset pages and a
rebuildable daily projection. Later rebates, tax, reimbursement, damaged goods,
person-liability and correction policies remain outside this approval.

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
| Q-03 | Is a supplier return valued at net purchase cost or another supplier-agreed value? | Phase 3.5 stores original source facts and compares supplier settlement with exact MWA carrying release. | Safe equal-value returns are implemented. Any nonzero variance is rejected until the owner approves its classification; no silent rebate or COGS rewrite. | Purchase return, inventory, supplier balance, cash | **Partially resolved; variance remains gated.** |
| Q-04 | Is a later supplier discount tied to an invoice or a later rebate, and how is it received? | BR `PUR-006..007` confirms manual discount entry and rejects silent invoice edits; allocation to sold/remaining goods is open. | Treat a later rebate as a separate document linked to invoice/period. Evaluate allocation to remaining inventory vs COGS and account-level settlement; do not post until selected. | Supplier rebate, cost pools, COGS, reports | **Open, blocks later-rebate slice.** |
| Q-05 | FIFO or perpetual moving weighted average? | The owner approved perpetual moving weighted average for the V1 costing method. Exact cost pools keep quantity/value and derive issue cost without a rounded stored average. | Exact MWA releases supplier-return carrying value; customer returns reverse the immutable sale-line COGS snapshot. | Purchase, sale, returns, stock value, COGS, reports | **Confirmed for V1 costing; safe return subset implemented.** |
| Q-06 | Who bears shortage and at what value? | BR `REC-001..005` confirms count snapshots and separate review. The owner approved trader variance accounts for Phase 3.6.1, with no automatic person/party assignment and MWA snapshot valuation. | Keep shortage expense/inventory shrinkage internal; preserve the count and exact cost snapshot. Any future person-liability or exceptional responsibility policy remains a separate explicit decision. | Count adjustment, stock, cash/party balance, profit | **Partially resolved:** Phase 3.6.1 approved trader variance posting implemented; other responsibility policies remain gated. |
| Q-07 | Which expenses are trader vs supplier responsibility and how classified? | The owner approved trader operating expenses for the seeded practical categories and separated owner withdrawals, funding, collections and supplier payments from profit. Supplier-funded amounts remain a later rebate/credit operation, not an expense shortcut. | Expense rows snapshot their selected category; reports use exact historical facts and expose practical totals only. | Expense, cash, P&L, supplier rebate | **Partially resolved:** Phase 3.7 operating-expense/reporting slice implemented; later supplier rebates and exceptional responsibility remain gated. |
| Q-08 | Anonymous cash sales, advances and negative cash? | Owner-approved Phase 3.4 behavior plus the safe Phase 3.5 return settlement boundary. | Do not auto-apply unrelated credit; account-credit returns reduce receivable first; cash refunds require a fully paid identified sale and available cash. Damaged/exceptional returns remain gated. | Sale, collection, returns, cash, customer balance | **Partially resolved:** safe subset implemented; exceptional return policy remains gated. |
| Q-09 | Tax/VAT or formal invoice requirements? | BR scope excludes automatic tax/e-invoicing unless separately required. | Record V1 as non-tax invoice only if owner confirms; otherwise define tax fields/rules before document schema. | Documents, totals, reports, export | **Open, release/schema boundary; not a blocker for internal engine design if explicitly out of V1.** |
| Q-10 | Are phone/address mandatory at first party creation? | BR `MD-008..009` makes identity primary and suggests later completion. | Require name/code; keep phone/address optional with visible completeness warning unless owner changes it. | Party master, quick-add, search | **Open, not a financial blocker.** |
| Q-11 | Can customer/supplier opening balances be debit or credit? | Owner approved practical customer receivable/credit and supplier payable/advance directions with internal owner-capital/clearing treatment, independent duplicate guards and no profit effect. | Keep unsupported offsets, tax and exceptional party cases out of V1; preserve source history and expose only practical balances. | Onboarding, statements, reports, reconciliation | **Partially resolved:** approved opening slice implemented; exceptional offsets remain gated. |
| Q-12 | License duration, transfer, support and recovery? | The owner approved permanent offline activation bound to one installation. Transfer is developer reissuance for a new installation; the portable backup has a separate recovery secret and never carries activation state. | Ed25519-signed claims, Android Keystore identity/key storage, protected business-operation boundary and data-preserving invalid-license behavior. | Activation, backup/restore, updates, support | **Implemented in Phase 3.9 backend/platform slice; Android signing, device and commercial support gates remain.** |
| Q-13 | Minimum Android, CPU ABIs and encryption library? | Foundation report proves Windows only; Android APK/native packaging is blocked by TLS/device absence. | Select minimum SDK/ABIs only after Android build and encrypted DB tests on agreed low/mid devices. | Database, release, support, performance | **Open, Android/release blocker.** |
| Q-14 | One supplier/location forever or multiple? | BR `MD-010` requires multiple suppliers; one vehicle/default stock location is first UX. | Schema uses stable supplier and location IDs. V1 UI defaults to one location but does not hardcode it; multi-location workflows are deferred until needed. | Masters, purchase/sale, stock, reports | **Partially resolved:** multiple suppliers confirmed; multi-location UX open/deferred. |

## Decision checkpoints before coding

1. Q-05 is selected for V1; the safe sale/return cost-affecting commands and approved same-period correction subset have phase scope and tests.
2. Q-02 ordinary settlement and the approved cash guard are implemented; exceptional remittance remains gated.
3. Q-06 trader-account treatment is approved for Phase 3.6.1; obtain a separate owner decision before adding person-liability or exceptional responsibility treatment.
4. Approve Q-04 and Q-07 before later rebates or expenses are included in profit reports.
5. Q-11's approved opening-balance slice is implemented; confirm only exceptional offsets and Q-09/Q-14 boundaries before further schema expansion.
6. Resolve Q-12 and Q-13 before live customer data or commercial release; these do not block pure business-rule tests.

## Traceability

The implementation roadmap gates each slice against this register. `BUSINESS_REQUIREMENTS.md` remains the requirements source; `BUSINESS_RULES.md`, `ACCOUNTING_ENGINE.md` and `DATABASE_DESIGN.md` must link back to the relevant IDs rather than duplicate policy text.
