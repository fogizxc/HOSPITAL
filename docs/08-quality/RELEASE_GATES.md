# Release Gates

## Principle
A phase is not complete because code compiles or the UI looks correct. All acceptance tests, owner review and operational requirements must pass.

## Gate 0 — Requirements
Scope and decision statuses clear; blocking open decisions resolved; workflows and traceability reviewed.

## Gate 1 — Architecture
Module/data ownership; tenant and branch model; security threat review; API/event contracts; migration and rollback approved.

## Gate 2 — Stitch
Page inventory for phase complete; each page spec and design approved; responsive/accessibility states included.

## Gate 3 — Implementation
Code matches approved contract; automated tests pass; tenant/permission/module enforcement proven; no secrets/real patient data in Git; accessibility and visual comparison pass; docs updated.

## Gate 4 — Operations
Logs/metrics/alerts; backup restore; retry/dead-letter runbooks; security/dependency review; migration/export; incident response.

## Gate 5 — Owner acceptance
End-to-end demo; known limits disclosed; owner acceptance recorded; only then may next phase start.

Critical/high issues in tenant isolation, clinical integrity, prescription routing, financial integrity, attendance attribution or privacy block release. Only documented owner decision can accept residual risk; agent cannot waive gate.
