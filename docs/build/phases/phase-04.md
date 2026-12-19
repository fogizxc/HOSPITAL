# Phase 4 — Emergency operations and queue overview
**Read:** schema/02_front_desk.sql, schema/09_inpatient_ops.sql (only `emergency_visit`; create it now; `bed_id` stays empty until phase 9), screens/phase-04.md, docs/04-workflows/EMERGENCY_QUEUE_AND_DEPARTMENT_WORKFLOW.md.
**Behaviour specs:** `docs/05-ui-stitch/page-specs/` for FD-12 (DECISIONS.md and this file override them).
**Screens (4):** FD-12, ER-01, ER-02, ER-04.

## Slices
1. `POST /emergency-visits` (existing patient, or temporary patient: `is_temporary`, name `Unknown-<number>`), `GET` list and detail; later link to the real patient through merge.
2. `GET /queues?branchId` (all doctors, grouped), ED list ordered by arrival, alert acknowledge, SSE updates.

## Rules
The outpatient emergency queue and the ED visit are different things; never create one from the other silently. No acuity calculation. Reception sees no diagnosis or triage text.

## Screen changes
ER-02: unknown-patient toggle, arrival mode, approximate age, sex. ER-01: counts from real data only.

## Done when
Queue overview matches each doctor queue after reload; temporary patient can be merged with history intact; SSE reconnect refetches.

Security: apply `docs/build/security/CONTROLS.md`; list the SEC controls and proving tests in the PR.
