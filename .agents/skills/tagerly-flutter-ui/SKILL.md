---
name: tagerly-flutter-ui
description: "Use for authorized Tagerly UI implementation, Flutter widgets, themes, reusable components, Riverpod presentation state, routing and visual review. Not for backend-only work."
---

# Flutter UI and design system

Read `docs/DESIGN_SYSTEM.md`, `docs/COMPONENT_CATALOG.md`, and relevant screen specs. Inspect existing tokens, theme, component showcase and router before writing code. Stitch is advisory, never an HTML/CSS implementation source. Do not implement UI in a backend-only phase.

## Build with reuse
- Existing Material 3, Cairo bundled locally, Arabic RTL, blue #175CD3. ThemeData/ColorScheme and established tokens are canonical. Use semantic roles and directional layouts. No per-feature color constants, font definitions, duplicated button/input styles or remote assets. Keep feature-specific visual variations in the owning component; use ThemeExtension only where native theme cannot express it.
- Prefer native themed controls. Extend shared buttons, money/quantity inputs, pickers, summary, rows, paged lists, scaffold and state components when behavior is genuinely common. No wrappers around every Material widget. Components accept typed values/callbacks and have no repository, SQL or posting dependency. A shared invoice line editor does not imply a shared giant invoice screen.
- Screen composes widgets and focused Riverpod providers; commands/read models come through contracts. Do not compute authoritative discounts, profit, balance, or cost in widgets. Draft previews use the same engine via typed contracts when available. Mock data only in development/test, never fake persistence in production.
- Product simplicity is a mandatory acceptance criterion: the user is a field sales representative, not an accountant. Minimize taps and typing, populate known values, use sensible defaults and natural Egyptian Arabic, and show practical task values only. Do not expose internal costing, valuation, COGS or journal detail through presentation-facing contracts or screens.
- Central GoRouter shell: الرئيسية، العمليات، البضاعة، الحسابات. Preserve route/back and selected tab/filter state, but not unlimited pages in RAM. Settings/reports reachable without inventing a fifth tab. Use a keyboard-safe save area and SafeArea; avoid nested scrolling traps and accidental duplicate taps.
- Focused `watch`/`select` when state shape permits; `read` for event actions. Dispose text/focus/scroll controllers; scope auto-dispose to ephemeral data, never drop an unsaved draft accidentally. Handle stale asynchronous results and screen disposal. Build is side-effect-free. Prefer const widgets where useful, builder lists and targeted rebuilds. Avoid massive build methods, intrinsic sizing in long lists, expensive opacity/clipping and speculative animations.
- Use 48dp+ target sizes, 52dp preferred primary action, approved spacing/radii, text+icon status. Handle narrow screens, Arabic long labels, large financial numbers, 200% text scaling, system insets/IME. Avoid fixed-height text containers that clip. Use semantics and focus order; respect reduced motion. Do not shrink text to hide overflow.

## Verify
Check component showcase and critical widget tests at 320/360/412dp and 200% scale; test RTL, keyboard, large amounts, saving/failure/empty/disabled states, double tap and back navigation. Add an acceptance review for minimum taps/typing, automatic calculations, sensible defaults, natural Egyptian Arabic and practical values without accounting terminology. Keep visual-only changes separate from business rules. Use `$tagerly-mobile-ux` for copy/workflows, `$tagerly-performance` for frame issues and `$tagerly-testing` for evidence. Device verification remains required.
