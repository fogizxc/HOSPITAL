# UI Design System — Stitch Foundation

## Visual direction
Premium, calm, precise and usable in busy clinical environments. Visual polish must not reduce clarity or information density. Operational interfaces should feel professional and trustworthy, not decorative.

## Principles
- Patient identity, current task, Emergency state and primary action are immediately visible.
- Neutral surfaces with restrained semantic status colors.
- Status uses color plus text/icon; never color alone.
- Role-specific navigation but consistent global shell.
- Dense lists/tables remain readable and keyboard accessible.
- Avoid oversized hero cards and excessive decoration in operational workspaces.
- Confirm irreversible actions: signing, finalizing invoice, refund, dispense, attendance correction and access change.
- Desktop-first workstations; tablet-responsive clinical use; patient portal/mobile pages have separate responsive specs.
- Accessibility, contrast, focus, labels and keyboard behavior are first-class.

## Tokens to define and approve in Stitch
Color tokens: app background, surface, elevated surface, text, muted text, border, primary, focus, success, warning, danger and Emergency.
Typography: display, page title, section, body, label, table, metadata, helper and error.
Spacing, radius, elevation, table density, input size, button hierarchy, dialog widths and responsive breakpoints.
Exact hex values, fonts and token values remain OPEN until owner approval.

## Shared components
Application shell; role navigation; branch switcher; global search; patient identity header; Emergency badge/rank; appointment status; queue row; data table; filters; form field; doctor selector; prescription item editor; invoice line editor; payment status; device status; sync history; document preview; audit timeline; empty/loading/error states; confirmation dialog; toast; module-disabled and permission-denied states.

## Required states
For every async operation: loading, empty, populated, validation error, server error, offline/stale, permission denied, disabled module, partial success and complete success as applicable.

## Stitch references
Each approved page artifact is stored under ui/stitch/<PAGE-ID>/. Include a page README with Stitch URL/reference, version, design status, approver, responsive variants and linked spec. Never overwrite an approved artifact without a versioned decision.
