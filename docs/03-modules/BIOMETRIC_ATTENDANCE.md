# Biometric Attendance Module

## Purpose and confirmed requirement
Employees punch a finger at registered fingerprint terminals. Multiple terminals may exist at multiple entrances/branches/departments. All events synchronize into one tenant-scoped Lumora attendance system. There is no hard-coded device count.

## Data protection boundary
Preferred design: fingerprint matching and template storage remain inside the terminal. Lumora stores device registration, opaque vendor employee codes, employee-device mappings, attendance punches and derived attendance data—not raw fingerprint images/templates. Any central template storage requires new approval, privacy/legal review and a separate threat model.

## Device lifecycle
Register device with tenant, branch, location, vendor, model, serial, adapter version, connection mode and authentication status. States: active, offline, needs_attention, disabled, retired. Device directory shows last successful sync, last event, backlog, error and software/firmware data where available.

## Employee mapping
Mapping fields: organization, branch, employee, device, vendor_employee_code, effective_from/to, mapping status, created_by and audit. A vendor code is not a Lumora employee ID and may differ across devices. Never guess unknown mappings.

## Ingestion event
Persist immutable event with device_id, vendor_event_id if available, employee code, resolved employee if mapped, source timestamp/timezone, server received timestamp, punch type if supported, verification metadata (never biometric template), payload hash, sync batch/cursor and processing state.

## Processing
Authenticate device; validate tenant/branch; validate schema; prevent replay; deduplicate; resolve mapping; persist immutable punch; publish event; update attendance projection idempotently; update cursor only after durable persistence. Unknown mapping is quarantined for HR admin.

## Attendance calculation
Raw punches are immutable. AttendanceDay is derived from assigned shift, timezone, grace, break, overnight, holiday and leave policies. Possible outputs: first-in, last-out, observed hours, late, early departure, overtime candidate, missing punch and regularization pending. Corrections append a reasoned record and trigger recalculation. Payroll rules remain separate.

## Offline behavior
If supported, device retains punches offline and replays them after reconnection. Integration must handle paging/cursors, device reboot, retries and replay. Show device last-seen and backlog. Do not claim central receipt before persistence.

## Screens
HR-BIO-01 dashboard; HR-BIO-02 device directory; HR-BIO-03 device detail/sync; HR-BIO-04 employee-device mapping; HR-BIO-05 unmapped punch quarantine; HR-BIO-06 attendance list/calendar; HR-BIO-07 attendance day detail/correction; HR-BIO-08 policy/reports.

## Security and operational policy
Per-device credentials, rotation, restricted mapping admin, access audit, no templates in logs, retention policy, employee notice/consent/employment review, vendor and data-residency review, manual fallback attendance when device fails.

## Open decisions
Supported vendors/models/protocols; push vs polling vs local gateway; shared devices across branches; punch in/out capabilities; clock sync; grace/overtime/overnight rules; correction approval; retention period; legally approved processing basis.
