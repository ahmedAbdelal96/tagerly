# Return editor visual audit

- Viewport: 390 x 884 logical pixels, Arabic RTL, Cairo loaded from `assets/fonts/`.
- Stitch reference: `design/stitch/11_return/code.html` and `design/references/stitch/11_return.png`.
- Flutter route: `/returns/new`, rendered by `ReturnEditorScreen`.
- Alignment: supplier/customer toggle, source invoice card, eligible-items section, cash-refund decision and sticky save summary follow the reference hierarchy.
- Intentional differences: the deterministic screenshot has no posted source invoice, so the screen stops at the honest source-selection state. It does not invent a supplier, line, quantity or refund amount.
- Return saves use `PurchaseReturnCommand` or `CustomerReturnCommand` and source-line quantities; source pricing and settlement policy remain owned by the backend repository.
