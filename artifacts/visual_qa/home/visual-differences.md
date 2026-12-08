# Home dashboard visual audit

- Viewport: 390 x 884 logical pixels, Arabic RTL, Cairo loaded from `assets/fonts/`.
- Stitch reference: `design/stitch/03_home/code.html` and `design/references/stitch/03_home.png`.
- Flutter route: `/home`, rendered by `HomeDashboardScreen`.
- Alignment: dashboard header, cash summary, six two-column quick actions, count status and bottom navigation preserve the reference hierarchy and spacing direction.
- Intentional differences: the recent activity section is empty on the deterministic fixture, so the honest empty state is shown; the count card says no count is available rather than displaying a fabricated date or value.
- Icons in Flutter test goldens use the test binding's fallback glyph rendering; production Android uses the bundled Material icon font.
