# Financial rendering defect evidence

Source commit: `81dab3b0f2b22b3b9f9610a31ccd1adda1808dd1`

All images are full application editor viewports captured at exactly `390×884` logical pixels with device pixel ratio `1.0`.

| Evidence | Fixture values | Generated at (Africa/Cairo) |
| --- | --- | --- |
| `purchase-390x884.png` | Net `2,410`, paid `800`, remaining `1,610`; line totals `1,200` and `1,210` | `2026-12-08T14:51:05+02:00` |
| `sale-390x884.png` | Net `1,340`, paid `500`, remaining `840`; line totals `670` and `670` | `2026-12-08T14:51:06+02:00` |
| `supplier-return-390x884.png` | Return line `1,440`; cash refund `1,440`; account `0` | `2026-12-08T14:51:07+02:00` |
| `customer-return-390x884.png` | Return line `900`; cash refund `0`; account `900` | `2026-12-08T14:51:07+02:00` |

The screenshots were opened and visually inspected after generation. The values are painted with the surface foreground color, including legitimate zero amounts.
