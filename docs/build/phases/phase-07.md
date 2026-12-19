# Phase 7 — HR, shifts, leave, attendance
**Read:** schema/07_hr_attendance.sql, screens/phase-07.md, docs/03-modules/{HR_EMPLOYEE_AND_WORKFORCE_DOMAIN,HR_EMPLOYEE_SHIFTS_AND_ATTENDANCE_POLICY,BIOMETRIC_ATTENDANCE}.md, docs/04-workflows/ATTENDANCE_PUNCH_TO_PAYROLL_WORKFLOW.md, docs/04-integrations/FINGERPRINT_DEVICE_INTEGRATION.md.
**Behaviour specs:** `docs/05-ui-stitch/page-specs/` for HR-08, HR-09, HR-10 (DECISIONS.md and this file override them).
**Screens (15):** HR-01–15.

## Slices
1. Employees, departments link, shifts, rosters, holidays, leave.
2. Devices (key shown once), mappings, `POST /attendance/ingest` with `X-Device-Id` + HMAC of body and timestamp (5 min window), batch up to 500, CSV import, simulator CLI.
3. Day calculation job (idempotent, versioned), quarantine resolve, corrections, month lock, export CSV, reports.

## Rules
Never store fingerprint images or templates. Duplicate vendor event is ignored. No vendor event ID → hash of device, code, time, direction. Overnight shifts belong to the start date. Missing punch is flagged, never guessed.

## Screen changes
HR-09: rotate key, last seen, backlog. HR-11: map then reprocess. HR-14: period lock then export; label "attendance input, not payroll".

## Done when
Replay, offline backlog, clock drift, overnight and two-device cases pass; raw punches unchanged by corrections.

Security: apply `docs/build/security/CONTROLS.md` and the rows for this phase in `docs/build/security/SCHEMA_ADDITIONS.md`; list the SEC controls and proving tests in the PR.
