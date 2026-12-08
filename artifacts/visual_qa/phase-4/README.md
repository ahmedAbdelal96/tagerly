# Tagerly Phase 4 visual evidence

Source commit at capture: `5b22842` plus the uncommitted Phase 4 working-tree changes.

Generated/collected: 2026-12-08 (Africa/Cairo), Flutter test viewport `390x884` logical pixels, device pixel ratio `1`.

The PNGs are full application viewport captures from the existing widget evidence tests. The accounts and reports PNGs were visually inspected after the intentional UI additions and their v2 goldens were then updated. Purchase, sale, return and home captures are the previously inspected full-screen financial fixtures; no Android/device verification is implied.

| Capture | Fixture/state |
|---|---|
| `home-390x884.png` | Home compact dashboard |
| `products-390x884.png` | Inventory/product list with real product fixture and current stock/price context |
| `accounts-390x884.png` | Customer list with real party fixture |
| `operations-390x884.png` | Full operations list with date grouping |
| `purchase-390x884.png` | Ten-line purchase editor with financial footer |
| `sale-390x884.png` | Ten-line sale editor with financial footer |
| `supplier-return-390x884.png` | Supplier return financial rendering |
| `customer-return-390x884.png` | Customer return financial rendering |
| `reconciliation-390x884.png` | Stock/cash reconciliation screen |
| `reports-390x884.png` | Period report with real read models |
| `settings-390x884.png` | Activation/settings with honest backup status |

The product detail sheet, account detail, collection, supplier-payment and expense flows are covered by their production routes and targeted/full regression tests; they do not have a dedicated new PNG in this capture batch.
