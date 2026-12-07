# TAGERLY — Phase 3.5: Multi-line Returns & Safe Corrections

**Role:** Backend Agent ONLY. **Baseline:** Phase 3.4 local commit `4ba3085` (verify actual branch and working tree). **Project:** `G:\projects\tagerly`.

## 1. Instructions and approved scope

Read root `AGENTS.md`, the existing decision, accounting, database, performance and roadmap documents, and Phase 3.3/3.4 reports. Load `$tagerly-engineering`, `$tagerly-database`, `$tagerly-business-engine`, `$tagerly-performance`, `$tagerly-data-safety`, `$tagerly-testing`, `$tagerly-delivery`. Inspect actual code and existing contracts before changing them. Do not repeat foundation work or add unnecessary abstractions/dependencies/docs.

Approved owner requirements:
- Both purchase returns and sales returns are native multi-line invoices, supporting any reasonable number of distinct products and multiple source lines for the same product, full or partial returns, and a single atomic save.
- Supplier returns use the original purchase price automatically; the operator never enters or overrides that price. Do not use latest purchase price, current sale tier, or MWA as the commercial settlement price.
- Customer returns use original sale facts (including original applicable discounts); no current sale price or manual price input for linked returns.
- The trader owns the goods; MWA is the internal inventory costing method. Keep commercial settlement values separate from inventory carrying values and historical COGS.
- Goods awarded by suppliers use the existing purchase workflow with explicitly free/bonus quantities (including standalone all-free receipt if supported safely). No separate target, incentive or goods-rebate workflow. No fictitious payable, payment, revenue or purchase-price update from gift-only lines. Do not implement monetary rebate policy without approval.
- Product Simplicity Principle is mandatory. UI Agent comes later; no UI, screens, routes, localization files, design system or Stitch changes now.

Record these approved requirements in existing documents/skills where appropriate without asserting approval for unresolved detailed accounting policies. If a requirement conflicts with existing approved documentation, identify it and preserve affected gates; implement independent safe scope.

## 2. Multi-line return model and source provenance

Reuse existing canonical document, operation receipt, journal, stock movement, party and cash infrastructures. Do not create parallel accounting engines. Choose actual schema names in line with existing conventions.

- A return header identifies type, party (or eligible anonymous original cash sale), location, currency, document identity, timestamps and settlement intent; its child lines link to original purchase/sale lines with immutable price, discount, unit conversion and quantity snapshots. Enforce same party and valid location/ownership boundaries. Do not mix unrelated anonymous sales in one return by default. One return can reference multiple eligible original invoices for the same party where source identity is verified.
- Maintain explicit source-line return quantities and allocated settlement/cost totals using transactional projections or equivalent bounded indexed reads. Account for earlier partial returns, reversals/corrections and repeated products in a single command. Validate both cumulative source quantities and current physical inventory for outbound returns. Reject invalid/over-returned quantities and stale previews. Do not infer that current MWA stock necessarily originated from the oldest/latest purchase invoice; MWA is a valuation method, not provenance tracking.
- Quick return-all: provide bounded eligible-source/stock reads and a preview of proposed quantities. If multiple purchase prices or sources are plausible and provenance cannot be established, require a simple original invoice/source selection, not price input; never invent a source or return goods from another supplier. Do not assume book stock equals verified physical stock. Never silently zero inventory. One confirmed multi-line command can return all verified eligible goods for the selected supplier. No artificial split into one operation per product.
- Preserve source references and original unit/rational conversion, even after price/unit/name changes. Support original units and other valid exact conversions when consistent with approved rules; no lossy arithmetic. Display one original commercial price per selected source line; when a product has multiple original prices, preserve separate lines and totals rather than invent a single price.
- Use exact minor-unit money and scaled quantity primitives, overflow checks, deterministic residual allocation, and immutable posting snapshots. Full cumulative refunds must not exceed the eligible original consideration; exact conservation across repeated partial returns. Define and test how original line/invoice discounts and paid vs gift units affect net settlement. If treatment is not already approved, implement only unambiguous cases and gate affected cases; do not silently assume a paid unit can be returned as a gift or vice versa. Preserve the original gross price for display and calculate applicable original net amounts automatically when policy is approved.

## 3. Accounting effects and settlement

Use the existing MWA and posting engines. Supplier return: decrease actual stock, remove carrying cost per approved MWA policy, reduce supplier payable/create supplier credit or record actual cash received as appropriate; no cash receipt without actual refund. Separate original purchase settlement amount from removed carrying value and record any difference under the approved accounting classification, with balanced journal entries and traceability. If classification remains open, gate cases with nonzero differences (do not arbitrarily post as income/expense); provide worked examples and an explicit recommendation. Customer return: reverse applicable original net sale amount and original allocated COGS for sellable units, update customer balance and actual refunds correctly, never refund more than allowed or create negative cash; no new revenue for a return or collection. Do not add damaged goods to sellable inventory silently; if damage/disposal policy is open, gate the affected workflow. Cash refund and account credit are distinct; reuse existing funding, credit and balance rules. Never change the original sale/purchase facts or rewrite historical profits; record return-period effects and maintain linked history. A normal physical supplier return is not a cancellation of the original commercial price event and must not arbitrarily reset latest purchase price.

## 4. Safe corrections

Distinguish a real return from correcting an erroneous posted operation. Preserve immutable posted documents, append linked reversals/corrections with audit metadata only where dependency, stock, payment, allocation and costing checks prove safe. Do not implement arbitrary backdated replay, deletion, mutation of posted records, or cascading silent recalculation. If later sales, allocations or inventory movements make a correction ambiguous, fail closed with actionable typed errors and document the remaining policy. Reuse common reversal/receipt infrastructure; no extra UI steps or user-facing accounting jargon.

## 5. Backend contracts for future UI Agent

Provide task-oriented typed read/command models, not raw database rows or journal details:
- Search original purchase/sale invoices with party/date/code and bounded cursor pagination; get source invoice detail and remaining returnable quantities, unit labels and original prices.
- Bounded quick return-all candidates for selected supplier/location, with an explicit source-resolution indicator when ambiguous.
- Preview a multi-line return with selected sources, quantities, immutable commercial price, applicable net line totals, aggregate totals, cash/account settlement, and clear validation errors. Backend re-derives authoritative prices and totals; never trust client-supplied prices. Preserve draft edits during validation errors via typed line identifiers and error contracts.
- Post the entire invoice once with operation ID and stale-preview protection; return receipt, simple resulting totals and references. Idempotent exact retries return same result, conflicting payloads reject. No per-line posting API required by UI.
- Bounded return history/detail and linked source-document history. Expose simple wording concepts: `مرتجع للمورد`, `مرتجع من العميل`, `الكمية`, `السعر`, `إجمالي المرتجع`, `فلوس رجعت`, `المتبقي في الحساب`. Do not expose MWA, journal entries or multiple technical purchase prices in normal presentation contracts.

Future UI acceptance (handoff requirements only): one multi-line editor for returns, add/remove items rapidly, inline quantity editing, read-only auto-filled original price, full/partial return shortcuts, clear totals and one save action. Reuse invoice components where appropriate. Arabic RTL, one-handed entry, accessible targets, minimum typing/taps, no mandatory accounting knowledge. Do not implement any of these screens now.

## 6. Database and performance

Query-driven design: match indexes to original document/line lookup, party/location history, return-line allocations, returnable quantity and source candidate filters. Use bounded keyset pages, deterministic tie-breakers, no N+1 queries, no full-history scans on common picker/preview/post paths. Batch lookups and writes, enforce foreign keys and constraints. Use one database transaction for header, all lines, operation receipt, source allocation counters, stock, cash/party entries, journal and projections. Validate cumulative quantities/cash inside transaction under concurrent commands. Add incremental migration only if required; retain all previous data, encrypted file support and FK/WAL/FULL durability. No destructive resets. Keep generated code generated.

Measure actual encrypted relational database performance with realistic multi-line fixtures, including a large historical dataset and mixed purchase prices/partial returns; report fixture sizes, query plans, P50/P95/max, WAL/checkpoint/storage and limitations. Compare hot paths against prior phases where comparable. Targets remain ordinary save P95 <200 ms and indexed reads/search <100 ms on target device; host measurements are not Android acceptance. Never weaken encryption or durability for speed.

## 7. Required tests and delivery

Add regression/integration-level backend tests for:
- Multi-product and repeated-product returns from purchase and sale invoices, full/partial and multiple valid source invoices; single header/receipt and balanced posting.
- Original purchase/sale price survives newer prices and changed conversion metadata; invalid/tampered client prices never influence settlement.
- Multiple source prices, ambiguous provenance, wrong supplier/customer/location, duplicate source selections, exceeding remaining quantities and outbound stock, stale previews and concurrent return attempts.
- Paid vs gift-only/bonus quantities, applicable original discounts, exact partial allocation and rounding conservation, full returns, no price reset on ordinary physical return; affected unapproved policy cases fail clearly.
- Actual cash vs account settlement, refund cash sufficiency, customer overpayments/credits, MWA vs settlement difference, zero-stock edge cases, and no unintended revenue/profit or old-document changes.
- Atomic rollback on failure of any line or posting effect, idempotent retries/conflicting payloads, safe correction/reversal or rejection, projection/ledger/stock reconciliation and incremental migration preservation.
- Indexed query plans and encrypted file benchmark, wrong-key/no plaintext regression where relevant, prior full regression suite.

Run formatting, required code generation, targeted and full analysis/tests, diff check and architecture/skills review. Do not suppress existing analyzer findings. Record actual results, not claimed Android verification. Keep TLS, APK, ABI/device and release gates documented. Do not touch UI files or start Phase 3.6. Update existing docs and create one concise `PHASE_3_5_RETURNS_CORRECTIONS_REPORT.md` with implementation, policy gates, query plans, timings and blockers. Create a focused local commit only for verified scope after reviewing the diff; preserve unrelated/untracked files. Do not push without separate authorization. Stop after Phase 3.5; no scope creep into monthly cash rebates, inventory counting, expenses or UI.
