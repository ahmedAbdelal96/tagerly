# Phase 3.2 UI Density Report

## Scope

Phase 3.2 applied the strict density correction to the existing Tagerly flows only. Financial commands, posting rules, repository boundaries, and navigation contracts were preserved.

## Implemented corrections

- Home quick actions use vertical icon-above-short-label tiles, adaptive two/three-column layout, and no user-facing showcase entry.
- Purchase, sale, and return editors use grouped invoice-line layouts with shared headings, compact numeric inputs, dividers, line totals, and small remove actions.
- Discount and payment controls remain editable but start as compact expandable summaries.
- Sticky summaries keep complete Arabic label/value pairs, including zero values, without value ellipsis.
- Operations keeps one search field and one compact period/type row; advanced type choices open in a sheet while DB filtering and keyset paging remain unchanged.

## Visual evidence

All final Phase 3.2 PNGs are directly inside one folder, with no per-screen subfolders:

`artifacts/visual_qa/compact-v4/`

Captures: Home at 320/360/390/430 × 884, Operations at 390 × 884, and ten-line Purchase/Sale editors at 390 × 884.

Measured widget evidence from the targeted test:

- Purchase line height: 148dp.
- Sale line height: 135dp.
- Purchase lines: 10; Sale lines: 10.
- Operations loaded rows: 20.

## Scale and verification

The database fixture covered 500 customers, 100 suppliers, 1,000 products, 300 stocked products, and 50,000 document summaries. Bounded paged search returned the target historical document through multiple cursor pages in 53ms in the final targeted run.

Targeted tests passed: 3 tests. The full suite passed 86 tests. `flutter analyze` reports 49 project-wide Flutter deprecation infos and no warnings/errors from this slice; its current project configuration still returns a non-zero analyzer exit code for those infos.
