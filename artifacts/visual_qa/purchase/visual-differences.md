# Purchase visual comparison

Viewport: 390x884 logical pixels.

Reference: `design/stitch/08_purchase/code.html` rendered to `stitch-reference.png`.

Flutter route: the connected `PurchaseEditorScreen` rendered by the Phase 4.1 widget test with the bundled Cairo assets loaded through `FontLoader`.

Observed alignment:

- Cairo Arabic glyphs render correctly in the Flutter artifact.
- Supplier card, product search, three-field purchase line, latest-price context, discount/payment sections and sticky save area follow the reference hierarchy.
- Primary color, light surfaces, RTL order, 52dp primary action and compact invoice controls use the centralized Flutter design system.

Remaining differences:

- The production contract has no persisted supplier-reference field, so the optional Stitch-only field is intentionally omitted.
- Flutter keeps 48dp minimum touch targets; the HTML reference uses some 40/44px controls.
- Flutter exposes the existing `بدون خصم` state in addition to fixed/percent discount choices.
- Android device/profile typography, safe-area and IME rendering remain unverified because no Android target is connected.
