# Tagerly implementation roadmap

**Status:** Phase 3.9 security, licensing and shared backup backend completed on the host; Android device/release acceptance and later business policies remain gated.
**Baseline:** preserve the existing Flutter foundation, feature-first modular monolith, Riverpod composition, GoRouter shell, Material 3 design system, generated ARB and Drift/SQLite direction.

## 1. Delivery rules

- Implement vertical slices, not 28 independent Stitch screens. Each slice owns a focused controller/command and reuses existing shell, editor, inputs, pickers, invoice/summary, status, feedback and paged-list components.
- Do not create final production tables, migrations or posted-money UI until the applicable Q gates in `BUSINESS_DECISIONS.md` are approved.
- One command owns one transaction and one operation ID. UI sees read models, never DAOs/generated Drift rows or financial formulas.
- Every slice records BR/UF/AT IDs, transaction/read sets, retry/unknown-result behavior, visible query/index, RTL/small-screen/large-text states and actual tests.
- Android/TLS is not repeated in every slice. It is a release/live-data gate tracked separately; pure Dart and desktop SQLite work can proceed without claiming Android readiness.

## 1.1 Phase 3.1 completion boundary

The Phase 3.1 backend foundation is now implemented and tested without UI
changes: normalized product/unit/party/location tables, selected balance and
history read models, immutable purchase-price facts, the latest-price
projection, exact experimental MWA arithmetic, and relational query-plan
evidence. This is a foundation slice, not live financial posting. Phase 3.3
later records the owner-selected MWA policy; sale costing and the other
decision rows remain gated for their affected operations.

## 1.2 Phase 3.2 backend core completion boundary

Phase 3.2 completed the independent backend work authorized before Q-05 and
the other open financial decisions: operation-level idempotency receipts,
multi-line purchase-price facts, exact unit conversion snapshots, latest-price
fallback/reversal behavior, master-data repositories/read contracts, bounded
catalog/history pagination, schema-v2 migration and host-side relational
query-plan evidence. The price adapter remains foundation evidence; it is not
a production purchase command. Android encryption packaging, secure-key
provisioning, backup/restore and live posting remain separate gates.

## 1.3 Phase 3.3 completion boundary

Phase 3.3 records the owner-approved moving weighted average policy and
implements the production purchase transaction: immutable financial document
and line facts, exact discounts/bonus quantities/conversions, stock carrying
value, supplier payable, immediate settlement, cash funding, balanced internal
journal, latest commercial purchase price, idempotent retries and schema-v3
migration. Supplier returns, rebates, expenses, reports, reconciliation and
backup UI remain later slices.

## 1.4 Phase 3.4 completion boundary

Phase 3.4 implements the approved backend sale and customer-account slice:
price-tier/override resolution, exact discounts and unit snapshots, anonymous
cash sales, named customer credit/partial sales, explicit customer-credit
usage, exact MWA COGS, atomic stock/cash/customer/journal projections,
account-level customer collections and bounded picker/history/statement reads.
Returns, later rebates, opening-balance offsets, expenses, full reports,
corrections and release acceptance remain gated.

## 1.5 Phase 3.5 completion boundary

Phase 3.5 implements backend-only multi-line purchase and sales returns with
repeated products, full/partial quantities, automatic source prices and
discounts, return-all read candidates, exact conversions, source links,
atomic cash/party/stock/journal projections and idempotent retries. Supplier
bonus goods remain ordinary purchase free/bonus quantities. Safe equal-value
supplier returns use exact MWA carrying release; customer returns reverse the
immutable sale COGS snapshot. Supplier value variance, damaged goods,
ambiguous source selection and unsafe corrections fail closed. No UI screen or
future phase work is included.

## 1.6 Phase 3.6.1 completion boundary

Phases 3.6 and 3.6.1 implement backend-only stock and cash reconciliation contracts:
bounded positive-stock and inline zero-stock reads, multi-line immutable
snapshots, explicit blank-vs-zero quantities, automatic variances, current
projection stale protection, idempotent save/confirm operations and atomic
zero-variance confirmation. Shortages use captured MWA cost; surpluses use
documented acquisition cost or the latest valid commercial base-unit price
fallback; unsupported surplus cost fails closed. Dedicated internal variance
accounts are used without assigning a person or party, and source links
preserve historical integrity. No UI screen or Phase 3.7 work is included.

## 1.7 Phase 3.7 completion boundary

Phase 3.7 implements the approved backend-only expense, owner-withdrawal and
historical-reporting slice. It adds active practical expense categories with
immutable historical snapshots, atomic/idempotent cash-guarded expense and
withdrawal commands, exact daily report contributions, rebuild support,
half-open period reads, product-profit keyset pages, expense history and
encrypted query-plan evidence. Funding, collections, supplier payments,
purchase inventory and historical sale COGS remain economically separate.
Presentation contracts expose practical totals and task-oriented rows only;
accounting/journal terminology stays internal. No UI screen or Phase 3.8 work
is included.

## 1.8 Phase 3.8 completion boundary

Phase 3.8 implements the owner-approved backend opening-balance and safe-
correction slice. Opening cash, stock and customer/supplier balances are
separate immutable source facts with duplicate scope guards, exact unit/cost
conversion, internal owner-capital treatment and no sale/purchase/profit
contribution. Safe cancellation and typed replacement commands create linked
reversal documents, preserve the original, reverse exact stock/cash/party/
journal/price effects and apply signed rebuildable report adjustments in one
transaction. Same-period and dependency checks fail closed; funding,
withdrawal, return and confirmed-reconciliation corrections remain blocked.
No UI screen or Phase 3.9 work is included.

## 1.9 Phase 3.9 completion boundary

Phase 3.9 implements the owner-approved backend/platform security slice:
permanent Ed25519-signed offline activation, Android Keystore-backed
installation/database-key storage, a licensed database session boundary,
one shared WAL-aware encrypted backup service, latest-successful automatic
backup retention targeting local 02:00, manual FileProvider sharing and
authenticated restore with candidate validation and recoverable swap. No UI
screen, cloud integration, server, WhatsApp API or backup-history feature is
included. Android build/device/update acceptance remains a release gate.

## 2. Sequence and gates

| Stage | Scope and output | Dependencies / gates | Reuse and tests |
|---|---|---|---|
| 0. Phase 2 approval | Owner reviews `BUSINESS_DECISIONS`, rules, engine alternatives and schema; confirms Q-02/Q-03/Q-04/Q-05/Q-06/Q-07/Q-08/Q-09/Q-11 boundaries | Q-01 already confirmed; no production code before this review | Review traceability against BR, UF, AT; no Flutter redesign |
| 1. Pure engine contracts | Implement `MoneyMinor`, quantity/cost allocation, posting plan types, validation errors, idempotency/correction contracts and selected costing policy | Owner-selected Q-05 applies to the purchase slice; payment/shortage gates still apply to later operations | Pure Dart tests for exact arithmetic, residuals, overflow, balanced postings and fixtures |
| 2. Production DB foundation | Replace proof-only schema with approved normalized Drift tables, migrations, transaction runner, repositories, projections and rebuild/repair command | Stage 1 contracts; Android native encryption still required before live data | Real SQLite integration tests, FK/WAL/FULL, migration fixtures, rollback/idempotency, projection rebuild and query plans |
| 3. Masters and opening setup | Products, units, parties, price lists, default location, optional opening balances and deactivation; no posted trade yet | Q-10, Q-11, Q-14 scope; opening balance direction approved | Reuse showcase forms/pickers/search/paging; RTL/320/360/412/200%/keyboard; duplicate and history tests |
| 4. Purchase → supplier/stock | Backend production purchase command with paid/unpaid/partial settlement component; owned inventory and supplier projection | Q-01, approved Q-05, ordinary Q-02 settlement, approved cash guard; Q-04 later rebate deferred | Backend tests cover atomic write, retry, historical prices, exact discount/bonus/conversion and cost conservation; UI remains later handoff |
| 5. Sale → customer/cash/COGS | **Implemented in Phase 3.4 backend:** price list, discount, override, cash/credit/partial, exact MWA and customer credit | Q-05 and approved Q-08 subset; Q-09 tax remains outside V1 | Sale command/read repository, stock check, cost allocation, duplicate tap, saved read model, statement and totals tests |
| 6. Collections and supplier payments | **Customer collections implemented in Phase 3.4 backend;** supplier payments remain in Phase 3.3; account-level settlement | Q-02 ordinary settlement, approved Q-08; approved Q-11 opening directions are implemented | Exact before/after balance, overpayment credit, retry, cash projection and journal tests |
| 7. Stock/account views | Product stock, operations history, customer/supplier statement, cash view and dashboard projections | Stages 3–6; projection rebuild verified | Reuse paged list/empty/loading/error/status rows; keyset pages, Arabic search keys, query plans, bounded memory |
| 8. Returns | **Implemented in Phase 3.5 backend safe subset:** multi-line source-linked supplier/customer returns, full/partial/repeated lines, original facts, exact costs, settlement and bounded source reads | Q-03 variance and damaged-goods treatment remain gated; Q-05 and safe Q-08 subset apply | Return contracts/read repository, source aggregation indexes, rollback/idempotency/migration/encrypted benchmark tests |
| 9. Counts and reconciliation | **Implemented in Phase 3.6.1:** bounded multi-line stock/cash snapshots, review/confirm contracts, approved shortage/surplus/cash variance posting, stale/idempotent handling and zero-variance confirmation | Exceptional person-liability treatment, unsupported surplus valuation and correction policy remain gated | Projection reads, exact MWA/acquisition valuation, blank-vs-zero, stale, rollback, encrypted benchmark and query-plan tests |
| 10. Rebates, expenses and reports | **Implemented in Phase 3.7 backend:** trader expenses, owner withdrawals, daily projection, profit/dashboard/operational/cash/reconciliation/product-profit reads and bounded expense history | Phase 3.7 owner approval; Q-04 later rebate and tax remain gated; approved openings are in Phase 3.8 | Reuse exact historical facts, date filters, keyset rows, rebuild and encrypted query plans |
| 11. Backup and licensing | **Implemented in Phase 3.9 backend/platform:** signed permanent offline activation, Keystore-backed key lifecycle, shared encrypted automatic/manual backup and restore | Q-12 approved; Android encryption, WorkManager, share/import, update and release gates remain | Host activation/tamper/restore tests; Android closed-app, Keystore, share, low-storage and update tests remain required |
| 12. Commercial Android release | Android ABI/device matrix, profile performance, update-over-install and signed release | TLS CA fixed, APK builds, Q-13, Q-12, backup/restore and all affected Q policies | Integration/acceptance tests on agreed low/mid devices; actual P95/RSS/frames/startup recorded |

## 3. First usable business milestone

The recommended first implementation milestone is **purchase → sale → customer collection → stock/account view**, but only after Q-05 and Q-08 are explicitly approved. It is intentionally small:

1. create/select product, supplier, customer and default location;
2. record a trader-owned purchase and optional immediate supplier settlement;
3. sell available stock with approved payment modes and cost policy;
4. collect a customer balance;
5. inspect stock, customer/supplier balances and operation history.

Returns are now available only through the Phase 3.5 safe source-linked backend
boundary; shortage adjustment, later rebates, tax fields, licensing UI and
final export remain gated. It must use real SQLite and the transaction/projection
path, not fabricated showcase data.

## 4. Slice review checklist

For each stage, the implementation PR must identify:

- BR/UF/AT/Q IDs and the decision status that permits the slice.
- Existing reusable component/formatter/query/command and any reason not to reuse it.
- Import direction: feature/controller → business command/read repository → transaction/DAO → Drift; no reverse dependency.
- Transaction write set, read set, operation ID, canonical payload hash and unknown-result recovery.
- Visible-data query, index, keyset tie-breaker, page/cache bound and projection invalidation/rebuild behavior.
- Arabic ARB copy, RTL/directional layout, 320/360/412dp, 200% text, keyboard, SafeArea, accessibility and pending/error/draft-preservation states.
- Exact unit/cost/discount/rounding behavior and tests actually run; no double or silent clamp.

## 5. Stop conditions

Stop an affected slice when its Q policy is still open, required Android/native proof is unavailable for a release claim, the transaction cannot be made atomic, or a projection cannot be reconciled. Continue unrelated pure rule/documentation work and do not invent a placeholder financial success.

## 6. Remaining external blockers

- **TLS:** Java/Git cannot validate the Fortinet-intercepted GitHub chain. IT must provide and install the authorized CA through managed trust stores; no bypass is permitted.
- **Android:** no APK/device/emulator evidence exists; native SQLite ABIs, restart behavior, profile frames/RSS/startup and update-over-install remain open.
- **Git:** local Phase 2 branch work must be integrated with the unrelated remote `main` only after trusted fetch. Preserve both histories, use an explicit reviewed integration branch/merge, and never force-push. See `docs/FOUNDATION_VALIDATION_REPORT.md`.
