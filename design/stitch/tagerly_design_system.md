---
name: "Tagerly (تاجرلي) — Mobile Field Sales Design System"
description: "An Arabic-first, RTL, high-readability light-mode design system built for speed, outdoor legibility, and one-handed operation on low-end Android phones."
---

## Overview

Tagerly (تاجرلي) is an offline-first mobile sales, vehicle inventory, and cash-tracking system for field sales representatives, distributors, and small traders. The visual language is calm, practical, and built for bright outdoor sunlight and rapid one-handed use on economical Android devices.

- **Style:** Minimal, high-clarity Material 3 foundation with crisp surface separation, generous touch targets (minimum 48px), and zero decorative clutter.
- **Directionality:** Arabic-first `dir="rtl"` throughout, with `tabular-nums` and logical bidi isolation for financial figures, phone numbers, and document codes.
- **Do's and Don'ts:**
  - **Do** use one dominant primary action per screen, recognizable Material Symbols Outlined icons paired with short Egyptian/Arabic labels, and explicit balance direction labels (`ليك عند العملاء` / `عليك للمورد` / `عجز` / `زيادة`).
  - **Do** keep financial figures neutral (`on-surface`) by default; reserve semantic green, amber, and red strictly for status badges, stock/cash variances, and validation states paired with text and icons.
  - **Don't** use gradients, `backdrop-blur` glassmorphism, heavy drop shadows, decorative stock illustrations, or horizontal multi-column ERP tables.
  - **Don't** expose accounting jargon (`ترحيل قيد`, `ذمم مدينة`, `حركة دائنة`) in daily operational screens.

## Colors

The palette anchors on a trustworthy royal blue (`#175CD3`) for primary actions and active navigation states, set against a soft cool-gray canvas (`#F5F7FB`) and pure white cards (`#FFFFFF`) for effortless outdoor contrast.

- **Primary (`#175CD3`):** Reserved for the primary CTA on each screen, active bottom-navigation tab, and selected price/payment segments.
- **Surfaces:** Pure white (`#FFFFFF`) cards sit on `#F5F7FB` background, with `#EDF1F6` (`surface-variant`) for secondary input wells and grouped metadata.
- **Semantic States:** Green (`#15803D`), Amber (`#B45309`), and Red (`#B91C1C`) are paired with soft tinted containers and dark accessible foregrounds (`on-*-container`) so statuses remain readable in direct sunlight.

```yaml
colors:
  primary: "#175CD3"
  on-primary: "#FFFFFF"
  primary-pressed: "#1246A0"
  primary-container: "#EAF2FF"
  on-primary-container: "#1246A0"
  background: "#F5F7FB"
  on-background: "#152238"
  surface: "#FFFFFF"
  on-surface: "#152238"
  surface-variant: "#EDF1F6"
  on-surface-variant: "#49586C"
  text-secondary: "#5B6A7F"
  outline: "#C9D3E0"
  outline-strong: "#748297"
  success: "#15803D"
  on-success: "#FFFFFF"
  success-container: "#ECFDF3"
  on-success-container: "#14532D"
  warning: "#B45309"
  on-warning: "#FFFFFF"
  warning-container: "#FFF4E5"
  on-warning-container: "#78350F"
  danger: "#B91C1C"
  on-danger: "#FFFFFF"
  danger-container: "#FEF2F2"
  on-danger-container: "#7F1D1D"
```

## Typography

All text uses **Cairo**, a geometric Arabic/Latin typeface with open counters and clear numeral legibility at small sizes. Every financial figure, quantity, and reference code uses `tabular-nums` so totals align vertically.

```yaml
typography:
  display-lg:
    fontFamily: "Cairo"
    fontSize: 36px
    fontWeight: 800
    lineHeight: 44px
    letterSpacing: 0px
  display-lg-mobile:
    fontFamily: "Cairo"
    fontSize: 30px
    fontWeight: 800
    lineHeight: 38px
    letterSpacing: 0px
  headline-lg:
    fontFamily: "Cairo"
    fontSize: 22px
    fontWeight: 700
    lineHeight: 30px
    letterSpacing: 0px
  headline-md:
    fontFamily: "Cairo"
    fontSize: 18px
    fontWeight: 700
    lineHeight: 26px
    letterSpacing: 0px
  title-lg:
    fontFamily: "Cairo"
    fontSize: 16px
    fontWeight: 700
    lineHeight: 24px
    letterSpacing: 0px
  title-md:
    fontFamily: "Cairo"
    fontSize: 15px
    fontWeight: 600
    lineHeight: 22px
    letterSpacing: 0px
  body-lg:
    fontFamily: "Cairo"
    fontSize: 16px
    fontWeight: 500
    lineHeight: 24px
    letterSpacing: 0px
  body-md:
    fontFamily: "Cairo"
    fontSize: 14px
    fontWeight: 500
    lineHeight: 21px
    letterSpacing: 0px
  label-lg:
    fontFamily: "Cairo"
    fontSize: 16px
    fontWeight: 700
    lineHeight: 22px
    letterSpacing: 0px
  label-md:
    fontFamily: "Cairo"
    fontSize: 13px
    fontWeight: 600
    lineHeight: 18px
    letterSpacing: 0px
  label-sm:
    fontFamily: "Cairo"
    fontSize: 12px
    fontWeight: 600
    lineHeight: 16px
    letterSpacing: 0px
```

## Layout & Spacing

Mobile-first single-column fluid layout designed for 320px–412px logical widths. Screen gutters stay at `16px` (`12px` on compact 320px phones), with an `8px` base rhythm (`4px` half-step for tight icon-to-label pairing). Primary action buttons and form inputs maintain a minimum `48px`–`52px` touch height for reliable thumb operation in a moving vehicle or shop.

```yaml
spacing:
  gutter-xs: 4px
  gutter-sm: 8px
  gutter-md: 12px
  gutter-lg: 16px
  gutter-xl: 20px
  section: 24px
  page-margin: 16px
```

## Elevation & Depth

Hierarchy relies on tonal contrast (`#FFFFFF` surface on `#F5F7FB` background) and crisp `1px` hairline outlines (`#C9D3E0`) rather than heavy blurred shadows, ensuring fast GPU rendering on low-end Android devices. Sticky bottom save bars and navigation bars use a subtle top border (`outline`) and clean white fill.

## Shapes

Generous, friendly corner radii soften dense financial forms without wasting screen width. Cards use `16px` (`lg`), form inputs and action tiles use `12px` (`md`), compact badges and chips use `8px` (`DEFAULT`), and status pills use `9999px` (`full`).

```yaml
rounded:
  sm: 4px
  DEFAULT: 8px
  md: 12px
  lg: 16px
  xl: 20px
  full: 9999px
```

## Motion & Micro-interaction

Motion is minimal and hardware-friendly (0–180ms) to keep low-end Android phones feeling instantaneous at 60Hz. Only `transform`, `opacity`, and background color transitions are permitted; no looping animations or artificial save delays.

```yaml
motion:
  state-change:
    duration: 100ms
    delay: 0ms
    timingFunction: ease-out
  surface-enter:
    duration: 180ms
    delay: 0ms
    timingFunction: cubic-bezier(0.2, 0, 0, 1)
  surface-exit:
    duration: 120ms
    delay: 0ms
    timingFunction: cubic-bezier(0.3, 0, 1, 1)
```

## Voice & Content Strategy

- **Tone of voice:** Practical, direct, Egyptian-friendly business Arabic. Sounds like a helpful partner, never like an enterprise ERP manual.
- **Terminology:** Use `بيع جديد`, `شراء جديد`, `تحصيل فلوس`, `دفع للمورد`, `مرتجع للمصنع`, `جرد العربية`, `الفلوس اللي معاك`, `ليك عند العملاء`, `عليك للمورد`, `مكسبك`. Avoid `ترحيل`, `قيد مزدوج`, `ذمم`.
- **Button labels:** Short verb phrases naming the outcome (`حفظ الفاتورة`, `حفظ التحصيل`, `إرجاع كل البضاعة`, `حفظ الجرد`).
- **Error & empty states:** State what happened and the immediate next step without technical codes (`المتاح 12 قطعة. قلّل الكمية إلى 12 أو أقل.`).
- **Numbers & currency:** Western digits (`0-9`) with `ج.م` suffix and comma thousands separators (`21,500 ج.م`) for instant scanning.

## Components

Component implementations live as individual HTML sticker sheet files in
`components/`. Each file contains the canonical, styled HTML components with
`<!-- COMPONENT: name -->` comment markers. Read each file before use.

- **Badge** → `@components/badge.html` — `badge-numeric`, `badge-dot`
- **Button** → `@components/button.html` — `button-primary`, `button-icon`, `button-with-icon`
- **Card** → `@components/card.html` — `card-elevated`, `card-action`, `card-interactive`, `card-interactive-2`
- **Input Field** → `@components/input-field.html` — `input-field-text`, `input-field-icon`
- **Typography** → `@components/typography.html` — `typography-display`, `typography-body`, `typography-label`

