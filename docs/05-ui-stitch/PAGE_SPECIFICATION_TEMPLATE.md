# Page Specification Template

Copy for each page ID. One file per page.

## Metadata
Page ID; name; module; release/phase; status (NOT_STARTED / IN_STITCH / REVIEW / APPROVED / SUPERSEDED); owner; workflow links; entity/API links; Stitch reference/version; approver/date.

## Purpose and success
Explain why page exists, users and successful outcome.

## Authorization
List roles, exact permissions, tenant/branch scope, module entitlement, read-only and denied behavior.

## Entry/navigation
Routes, entry points, query/deep-link rules, expected return path and invalid-state behavior.

## Data dictionary
For every field: key, label, type/format, required, source, default, validation, read/write permission, sensitivity and empty behavior.

## Layout/components
Header, identity context, filters, table/form/detail sections, side panels, dialogs, primary/secondary actions and shared components.

## Action contract
For each action: preconditions, command/API, expected state transition, idempotency, success feedback, validation errors, failure/retry, audit event and permission.

## State matrix
Initial/loading; empty; populated; validation failure; server failure; stale/offline; permission denied; module disabled; partial success; final success.

## Security/privacy
Masking, downloads, audit, branch/tenant authorization, safe logging and data minimization.

## Accessibility/responsive
Keyboard order, focus, labels, screen-reader behavior, contrast, status text and desktop/tablet/mobile layout.

## Acceptance cases
Stable test IDs covering happy path, boundaries, unauthorized use, cross-tenant access, concurrency, duplicate requests, retries and recovery.

## Stitch review
Correct page ID/role; approved tokens; all actions and states; responsive variants; no invented behavior; owner approval recorded.
