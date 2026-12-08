# Sale editor visual audit

- Viewport: 390 x 884 logical pixels, Arabic RTL, Cairo loaded from `assets/fonts/`.
- Stitch reference: `design/stitch/07_new_sale/code.html` and `design/references/stitch/07_new_sale.png`.
- Flutter route: `/sales/new`, rendered by `SaleEditorScreen`.
- Alignment: customer card, price-list selector, product search, invoice line card, discount editor, payment section and sticky save summary follow the reference flow.
- Intentional differences: product, customer and price-list data are read from the licensed database; the screenshot uses one deterministic product and no customer. Payment and discount labels reuse the approved shared components until their copy variants are generalized.
- The save command sends the real `SalePostingCommand`; no mock success is shown when the database rejects a save.
