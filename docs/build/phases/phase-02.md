# Phase 2 — Patients, schedules, appointments, check-in, queue
**Read:** schema/02_front_desk.sql, screens/phase-02.md, docs/03-workflows/{OUTPATIENT_MASTER_WORKFLOW,APPOINTMENT_QUEUE_AND_EMERGENCY_PRIORITY,PATIENT_IDENTITY_AND_CONSENT}.md, RBAC.md.
**Behaviour specs:** `docs/05-ui-stitch/page-specs/` for FD-03, FD-08, FD-10 (DECISIONS.md and this file override them).
**Screens (17):** FD-01–11, FD-16, ORG-06, patient_records, appointments, doctor_schedules, hospital_overview_dashboard.

## Slices
1. Staff profiles, credential verification, service catalogue: `/staff`, `/staff/{id}/verify-credential`, `/services`.
2. Patients: `GET /patients?q=` (number, name, phone), `POST /patients` (returns `possibleDuplicates`; resend with `confirmNotDuplicate`), `GET/PATCH /patients/{id}`, relations, allergies, consents, `POST /patients/{id}/merge` (permission `user.manage`, audited).
3. Schedules and leave: `/doctors/{id}/schedules`, `/doctors/{id}/leave`, `GET /availability?doctorId&branchId&date`.
4. Appointments: `POST /appointments {patientId, branchId, doctorId, serviceId, type, source, startsAt?, note?, emergency?{reason}, overbook?{reason}}`; get, list, `/reschedule`, `/cancel`, `/no-show`, `/mark-emergency`, `/check-in`, `/reassign`.
5. Queue: `GET /doctors/{id}/queue`, SSE `/events/queue`. Dashboards: `GET /dashboards/front-desk`, `/dashboards/overview`.

## Rules
Fee and tax are copied from the service by the server. Check-in creates exactly one queue entry and a token `number_sequence` per branch per day (`R-001`, `E-001`). Emergency at booking or later: entry enters the waiting list immediately as `waiting` (walk-in) or at once on marking, even before check-in. Order: `is_emergency DESC, entered_at, id`; position is computed on read, never stored. Reassign closes the old entry (`transferred`) and creates one new one. Slot conflicts surface as CONFLICT from the database constraint.

## Screen changes
- FD-03/05: add sex, email, address, emergency contact, preferred language, guardian (required under 18), consent per channel, estimated age alternative, duplicate warning dialog.
- FD-08: separate fields for patient, branch, department, doctor, service, type, date, slot, walk-in, emergency toggle with reason, fee shown read-only.
- FD-10: print token slip. FD-11 and doctor_schedules: add weekly schedule and leave editor. Patient header shows real allergies or "none recorded".
- Overview dashboard: show only cards backed by built modules.

## Done when
EMQ-001…014 pass; 20 parallel bookings of one slot give exactly one success; duplicate check-in is idempotent; front desk cannot read clinical data.

Security: apply `docs/build/security/CONTROLS.md` and the rows for this phase in `docs/build/security/SCHEMA_ADDITIONS.md`; list the SEC controls and proving tests in the PR.
