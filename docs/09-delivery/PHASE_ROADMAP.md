# Phase Roadmap

Build vertical slices. Each phase includes approved requirements, workflow, Stitch page, data/API contracts, implementation, tests, demo and owner approval.

## Phase 0 — Product definition
Organization profiles, decision register, workflow maps, role matrix, module scope, requirements traceability. Exit: owner approves scope and resolves phase blockers.

## Phase 1 — Platform foundation
Tenant/branch model, authentication, roles, permissions, entitlements, audit, configuration, migrations, CI, observability, backup. Exit: cross-tenant tests and security review pass.

## Phase 2 — Patient and Front Desk
Patient registration/search, patient ID, appointment create/reschedule/cancel, check-in, doctor assignment and front desk workspace. Exit: appointment appears automatically for correct doctor.

## Phase 3 — Doctor and clinical records
Doctor dashboard, queue, encounter, notes, prescription draft/sign/versioning and previews. Exit: clinical lifecycle and permissions pass.

## Phase 4 — Emergency queue
Emergency tagging, top-of-waiting-list behavior, FIFO, audited override policy if approved, live queue update and alert. Exit: all EMQ cases pass under concurrency and rebuild.

## Phase 5 — Pharmacy
Entitlement/configuration, signed prescription outbox, Pharmacy queue, catalogue, stock/batch/expiry, dispense, invoice and returns. Exit: enabled/disabled Pharmacy branches pass.

## Phase 6 — Billing and documents
Consultation/department invoices, payments, refunds, reconciliation, PDF/print and physical handover. Exit: financial integrity and PDF suite passes.

## Phase 7 — HR and biometric attendance
Employee/shift/roster, supported device adapter(s), multi-device registry, mapping, punches, deduplication, attendance projection, corrections and reports. Exit: validated real hardware and offline replay tests pass.

## Phase 8 — Lab and Radiology
Independent orders, samples/studies, results/reports, authorization, delivery and billing. Exit: independent hand-offs pass.

## Phase 9 — Hospital modules
IPD/beds, Nursing, Emergency/ICU, OT, Inventory, Insurance and specialty modules as individual scoped slices.

## Phase 10 — Enterprise hardening
Multi-branch reporting, load testing, disaster recovery, security assessment, data migration and operational runbooks. Exit: production readiness and owner approval.

## Phase rules
Do not build future-phase functionality covertly. Track risks/open decisions. Each change updates decision register, traceability, page specs and tests. Use backwards-compatible migrations and rollback. Agent cannot approve its own phase.
