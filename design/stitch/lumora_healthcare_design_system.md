---
name: "Lumora Healthcare"
description: "A calm, clinical, and operationally precise design system for the Lumora Healthcare Hospital Management System."
---

## Overview

Lumora Healthcare is a commercial multi-specialty Hospital Management System designed for clinical operations teams, charge nurses, and hospital administrators. The interface feels bright, calm, trustworthy, and clinically precise—avoiding generic admin-template clutter, decorative gradients, or visual noise.

The system uses a **Clinical Light** visual language: crisp white `#FFFFFF` operational surfaces resting on a **Soft Cloud** `#F8FAFC` canvas, structured by hairline `#E2E8F0` borders, generous breathing room, and disciplined semantic color usage.

## Colors

Brand and operational colors are preserved verbatim from the Lumora Healthcare specification, paired with contrast-compliant tonal tints and dark text tones for accessible UI surfaces.

- **Healing Teal (`#0D9488`):** Brand identity, primary actions, active navigation indicators, and key operational focus.
- **Trust Blue (`#0284C7`):** Secondary actions, informational indicators, and supporting clinical metrics.
- **Calm Mint (`#10B981`):** Completed operations, available capacity, and positive status indicators.
- **Warm Coral (`#F43F5E`):** Reserved strictly for Emergency priority indicators, critical operational warnings, and destructive actions—always paired with a text label and icon.
- **Soft Cloud (`#F8FAFC`) & White (`#FFFFFF`):** Main application background and elevated card/table surfaces.

```yaml
colors:
  healing-teal: "#0D9488"
  trust-blue: "#0284C7"
  calm-mint: "#10B981"
  warm-coral: "#F43F5E"
  soft-cloud: "#F8FAFC"
  border-subtle: "#E2E8F0"
  surface-subtle: "#F1F5F9"
  text-primary: "#0F172A"
  text-secondary: "#475569"
  text-muted: "#64748B"

  primary-tint: "#F2FFFC"
  primary-container: "#B3FFF3"
  on-primary-container: "#003732"
  primary-accessible: "#006A61"

  secondary-tint: "#E7F2FF"
  secondary-container: "#CCE5FF"
  on-secondary-container: "#003351"
  secondary-accessible: "#006398"

  tertiary-tint: "#F4FFF6"
  tertiary-container: "#BEFFDB"
  on-tertiary-container: "#003824"
  tertiary-accessible: "#006C49"

  error-tint: "#FFECEC"
  error-container: "#FFDADB"
  on-error-container: "#67001B"
  error-accessible: "#BC0B3B"

  light:
    primary: "#006A61"
    on-primary: "#FFFFFF"
    secondary: "#006398"
    on-secondary: "#FFFFFF"
    tertiary: "#006C49"
    on-tertiary: "#FFFFFF"
    error: "#BC0B3B"
    on-error: "#FFFFFF"
    surface: "#FFFFFF"
    surface-dim: "#F8FAFC"
    surface-container-low: "#F8FAFC"
    surface-container: "#F1F5F9"
    surface-container-high: "#E2E8F0"
    on-surface: "#0F172A"
    on-surface-variant: "#475569"
    outline: "#64748B"
    outline-variant: "#E2E8F0"
```

## Typography

**Plus Jakarta Sans** is used for page titles, welcome headers, and major section headings to give the interface an approachable, modern clinical authority. **Inter** is used for all body copy, navigation items, tables, form labels, badges, and numerical operational data, using `tabular-nums` on all metrics, bed counts, and timestamps.

```yaml
typography:
  display-md:
    fontFamily: "Plus Jakarta Sans"
    fontSize: 32px
    fontWeight: 700
    lineHeight: 40px
    letterSpacing: -0.5px
  headline-lg:
    fontFamily: "Plus Jakarta Sans"
    fontSize: 24px
    fontWeight: 700
    lineHeight: 32px
    letterSpacing: -0.25px
  headline-md:
    fontFamily: "Plus Jakarta Sans"
    fontSize: 20px
    fontWeight: 600
    lineHeight: 28px
    letterSpacing: -0.2px
  title-lg:
    fontFamily: "Plus Jakarta Sans"
    fontSize: 18px
    fontWeight: 600
    lineHeight: 26px
    letterSpacing: -0.1px
  title-md:
    fontFamily: "Inter"
    fontSize: 16px
    fontWeight: 600
    lineHeight: 24px
  title-sm:
    fontFamily: "Inter"
    fontSize: 14px
    fontWeight: 600
    lineHeight: 20px
  body-lg:
    fontFamily: "Inter"
    fontSize: 15px
    fontWeight: 400
    lineHeight: 22px
  body-md:
    fontFamily: "Inter"
    fontSize: 14px
    fontWeight: 400
    lineHeight: 20px
  body-sm:
    fontFamily: "Inter"
    fontSize: 13px
    fontWeight: 400
    lineHeight: 18px
  label-lg:
    fontFamily: "Inter"
    fontSize: 14px
    fontWeight: 500
    lineHeight: 20px
  label-md:
    fontFamily: "Inter"
    fontSize: 12px
    fontWeight: 500
    lineHeight: 16px
  label-sm:
    fontFamily: "Inter"
    fontSize: 12px
    fontWeight: 600
    lineHeight: 16px
    letterSpacing: 0.2px
  kpi-value:
    fontFamily: "Plus Jakarta Sans"
    fontSize: 30px
    fontWeight: 700
    lineHeight: 36px
    letterSpacing: -0.5px
```

## Layout & Spacing

The desktop-first application shell targets a `1440px` workspace width with a fixed `256px` left navigation sidebar, a `64px` top utility bar, and a fluid main operational canvas padded by `24px` (`gutter-lg`).

- **Grid & Rhythm:** Built on a strict `4px` / `8px` spacing scale. Card grids use CSS Grid with `20px`–`24px` gaps (`gutter-lg`) and `items-stretch` for equal-height rows.
- **Tablet Adaptation (`< 1024px`):** The persistent left sidebar collapses behind a top-bar menu drawer toggle; the 4-column KPI row reflows to a 2×2 grid; and the main 12-column operational split stacks cleanly into full-width sections.

```yaml
spacing:
  gutter-xs: 4px
  gutter-sm: 8px
  gutter-md: 16px
  gutter-lg: 24px
  gutter-xl: 32px
  section: 32px
  page-margin: 24px
```

## Elevation & Depth

Hierarchy is established through clean surface contrast (`#FFFFFF` cards on `#F8FAFC` Soft Cloud) and crisp `1px` `#E2E8F0` borders rather than heavy drop shadows or frosted-glass blur.

- **Level 0 (Canvas):** Soft Cloud `#F8FAFC` background.
- **Level 1 (Cards & Panels):** White `#FFFFFF` with `1px solid #E2E8F0` and a subtle ambient shadow (`0 1px 2px rgba(15, 23, 42, 0.04)`).
- **Level 2 (Popovers, Dropdowns, Modals):** White `#FFFFFF` with `1px solid #E2E8F0` and a crisp floating shadow (`0 10px 25px -5px rgba(15, 23, 42, 0.08)`). No backdrop-blur or glassmorphism.

## Shapes

Corner radii are restrained and clinical—avoiding overly pillowy cards while keeping interactive controls approachable.

- Cards and data panels use `12px` (`lg`).
- Buttons, inputs, search fields, and navigation items use `8px` (`DEFAULT`).
- Status badges, tags, and compact chips use `6px` (`sm`) or `9999px` (`full`) for dot/count pills.

```yaml
rounded:
  sm: 6px
  DEFAULT: 8px
  md: 10px
  lg: 12px
  xl: 16px
  full: 9999px
```

## Motion & Micro-interaction

Motion is crisp, predictable, and strictly functional. Hover and focus transitions resolve in `150ms` using `ease-out`; drawers and modal overlays enter in `200ms`. No decorative looping animations or pulsing dots.

```yaml
motion:
  state-change:
    duration: 150ms
    delay: 0ms
    timingFunction: ease-out
  surface-enter:
    duration: 200ms
    delay: 0ms
    timingFunction: cubic-bezier(0.2, 0, 0, 1)
  surface-exit:
    duration: 150ms
    delay: 0ms
    timingFunction: cubic-bezier(0.3, 0, 1, 1)
```

## Voice & Content Strategy

Copy is calm, objective, and operationally precise.

- **Healthcare Safety:** Display only recorded operational data (admissions, bed capacity, appointment schedules, lab report counts). Never display AI diagnoses, automated clinical severity scores, or sensitive diagnostic details on the general overview.
- **Terminology & Labels:** Use verb-noun action labels (`Quick Patient Check-in`, `View Bed Map`, `Assign Bed`). Use sentence case for descriptions and title case for page/section headers and navigation items.
- **Status Communication:** Always pair semantic color with a clear text label and an icon (`Emergency`, `Waiting`, `In Consultation`, `Admitted`, `Discharged`).
- **Numbers & Dates:** Format all counts, percentages, and timestamps with `tabular-nums` and consistent 12-hour or 24-hour clinical time formatting.

## Components

Component implementations live as individual HTML sticker sheet files in
`components/`. Each file contains the canonical, styled HTML components with
`<!-- COMPONENT: name -->` comment markers. Read each file before use.

- **Badge** → `@components/badge.html` — `badge-numeric`, `badge-dot`
- **Button** → `@components/button.html` — `button-primary`, `button-icon`, `button-with-icon`
- **Card** → `@components/card.html` — `card-elevated`, `card-action`, `card-interactive`, `card-interactive-2`
- **Input Field** → `@components/input-field.html` — `input-field-text`, `input-field-icon`
- **Modal** → `@components/modal.html` — `modal-standard`, `modal-alert`, `modal-drawer`
- **Table** → `@components/table.html` — `table-standard`, `table-interactive`, `table-selectable`
