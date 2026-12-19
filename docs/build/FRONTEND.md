# Frontend: from mockups to the real app

The 178 pages in `design/stitch/` are static HTML. Do not ship or patch them. Rebuild in React from `screens/phase-NN.md` using shared components.

## Phase 1 builds the kit once (`packages/ui`)
Tokens from `design.md` (Tailwind theme, compiled; no CDN) and these components: AppShell (sidebar by permission and entitlement, org/branch switcher, notifications), PageHeader, DataTable (cursor paging, filters, row action), FilterBar, FormField/Form (React Hook Form + Zod from contracts), StatCard, StatusBadge, PatientHeader, Timeline, ConfirmDialog, Drawer, FileUpload, MoneyText, DateTimeText, and state views: loading, empty, error, forbidden, module-disabled, conflict ("changed by someone else, reload"), offline.

## Six page templates (column `template` in SCREEN_MAP.csv)
dashboard, list, form, detail, editor, queue/report. A new screen should be a template plus configuration, not new layout.

## Rules
- One file per screen: `features/<area>/<ScreenId><Name>.tsx`, route and permission exactly as in `SCREEN_MAP.csv`.
- Remove mockup-only items: policy banners, "Previous / Next Step" buttons, UI-state preview switches, sample rows, hard-coded names, `$` and US formats.
- Money and time use organisation currency and timezone.
- Every control has a name bound to a contract field; every button does something or is removed.
- You may add screens, fields, dialogs and columns when a workflow or contract needs them. Record each in the phase file's screen changes.
- Keyboard usable, visible focus, labels on inputs, status not by colour alone; works at 360 px for portal and 1024 px for staff.

## Mockup file without a screen
`design/stitch/lumora_healthcare_design_system.md` is reference for tokens only.
