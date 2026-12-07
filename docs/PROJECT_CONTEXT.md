# Tagerly project context

**Snapshot:** 7 December 2026. **Phase:** Phase 3.9 security, licensing and shared backup backend completed locally. The Phase 1 executable Flutter foundation and Phase 2 engineering contracts are preserved; Android release/device acceptance remains gated.

## Current repository state

In addition to `AGENTS.md`, `docs/`, and `design/stitch/`, the workspace now contains the executable Flutter foundation (`pubspec.yaml`, `pubspec.lock`, `l10n.yaml`, `assets/fonts/`, `android/`, `lib/`, `test/`, `integration_test/`), initialized as a local Git repository (`origin` pointing to `https://github.com/ahmedAbdelal96/tagerly.git`).

See `docs/DEVELOPMENT_SETUP.md`, `docs/FOUNDATION_IMPLEMENTATION_REPORT.md`, and `docs/DATABASE_TECHNOLOGY_PROOF.md` for installed SDK versions, resolved dependencies, test results, and remaining environment blockers.

The approved Phase 3.1 foundation plus Phase 3.2 backend core, Phase 3.3
purchase slice, Phase 3.4 sales/collection slice and Phase 3.5 source-linked
returns and reconciliation slices add backend-only
relational Drift tables, operation receipts, exact purchase-price conversion
snapshots, immutable purchase/sale documents and lines, exact quantity/value
stock pools and MWA costing, supplier/customer/cash/journal projections,
master-data contracts, bounded read pages, migration support and rebuildable
latest-price projection behavior. Corrections remain fail-closed and advanced
variance/damaged-goods policies remain out of scope. Phase 3.6 adds bounded
 positive-stock and inline zero-stock reads, immutable blank-vs-zero snapshots,
 stale protection, explicit zero-variance confirmation and approved atomic
 stock/cash variance posting. Phase 3.7 adds atomic trader operating expenses,
 owner withdrawals, category snapshots, exact daily report projections,
 historical product profit and bounded report reads. Phase 3.8 adds separate
 opening cash/stock/party facts, duplicate scope guards, linked exact
 reversals/replacements and signed report adjustments. Unsupported later
 rebates, tax and correction types still fail closed.

Phase 3.9 adds permanent signed offline activation, Android Keystore-backed
installation/database-key storage, a licensed database composition boundary,
WAL-aware encrypted automatic/manual backups, authenticated portable restore,
and a best-effort local-02:00 WorkManager adapter. No activation token or
device-specific key is included in a backup.

## Product scope

Tagerly is a generic commercial sales/distribution, vehicle-inventory and accounts app. It is Android-first, offline-first and usable without a server, login or Google services. The first user records purchases, sales, collections, supplier payments, returns, expenses and stock/cash counts from one phone. Each real operation is one user save; internal inventory, party, cash, ledger and projection effects are automatic and atomic.

The first release is not a tax/e-invoicing system, ERP, cloud sync product, GPS/route tracker or multi-user/multi-branch platform. Windows remains an architectural seam, not a delivery target.

## Source hierarchy

1. Confirmed business requirements and data-integrity rules in `BUSINESS_REQUIREMENTS.md`.
2. Confirmed owner decisions recorded in `BUSINESS_DECISIONS.md` without silently closing other Q items.
3. The validated portions of `FLUTTER_ARCHITECTURE_AND_REUSE.md` and the Phase 2 engineering contracts.
4. UX and design-system proposals in the docs, validated by field testing later.
5. Stitch exports as visual references only.

The four duplicated Stitch Markdown files for business requirements, design system, user flows and screen specifications are byte-identical to their `docs/` counterparts. The three additional Stitch Markdown files add a visual/UX coverage handoff and are advisory. Their Q numbering collides with the BR Q numbering; the BR IDs remain authoritative.

## Baseline decisions validated for implementation planning

- Feature-first modular monolith, not a package-per-feature or microservice system.
- Flutter/Dart, Material 3, Riverpod, GoRouter and Drift/SQLite, subject to toolchain and encryption verification.
- Arabic RTL, generated localization, local licensed font, central formatting/parsing and directional layout.
- One managed database lifetime, atomic business commands, canonical history plus rebuildable projections, stable operation keys and keyset-paged long history.
- No UI access to DAOs or posted-money calculations; no manual posting, hidden stock receipt, destructive delete or fabricated success.
- The internal component showcase and representative foundation tests exist as dev/test evidence; they are not production navigation or financial demo data.
- **Owner-confirmed Q-01:** supplier purchases are owned inventory for the trader's buy-and-resell business. Consignment, commission and company-owned stock are outside V1; supplier payment is still economically distinct from purchase recognition.

## Phase 2 engineering documents

`BUSINESS_DECISIONS.md` tracks Q/BD status; `BUSINESS_RULES.md` defines operation contracts; `ACCOUNTING_ENGINE.md` defines exact posting/costing invariants; `DATABASE_DESIGN.md` defines the normalized schema; `DATABASE_PERFORMANCE.md` defines long-history query and measurement gates; `SECURITY_AND_LICENSING.md` and `BACKUP_AND_MIGRATION.md` define release/data-recovery contracts; and `IMPLEMENTATION_ROADMAP.md` sequences vertical slices. The approved Phase 3.3 through Phase 3.9 backend boundaries are live; unsupported correction and later-rebate cases remain fail-closed.

## Open decision register

The following BR Q IDs remain open or partially resolved as recorded: Q-02 exceptional remittance, Q-03 supplier-return valuation variance, Q-04 later supplier-discount treatment, Q-06 exceptional shortage responsibility beyond the approved trader variance account, Q-08 damaged/exceptional customer returns, Q-09 tax requirements, Q-10 mandatory party details, Q-11 exceptional opening offsets beyond the approved practical directions, Q-13 minimum Android/ABI/encryption compatibility, and Q-14 multi-location UX. Q-12 permanent activation is implemented for the approved backend boundary; Android signing, device transfer/support and commercial release gates remain. Q-01 and Q-05 plus the approved Phase 3.4 through Phase 3.9 backend boundaries are implemented; see `docs/BUSINESS_DECISIONS.md`.

The affected slices and gates are listed in `docs/TECHNICAL_FOUNDATION_GATES.md`. Do not reuse the Stitch coverage document's Q-01–Q-09 labels as new requirements.

## Stitch advisory status

The 23 HTML exports were inspected only for the visual direction: Arabic RTL, light Material-like surfaces, Cairo typography, blue primary action, large touch targets, concise labels, focused editors and four-tab navigation. They remain static visual references; they are not a runtime, performance proof, data model, route contract or accounting authority. Their CDN Tailwind/font references reinforce the need to bundle and verify local assets for the eventual Flutter app.
