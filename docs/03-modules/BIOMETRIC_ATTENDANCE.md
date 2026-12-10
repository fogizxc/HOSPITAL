# Biometric Attendance Module

## Purpose and confirmed requirement
Employees punch a finger at registered fingerprint terminals. Multiple terminals may exist at different entrances, branches or departments. Events from all registered devices synchronize into one tenant-scoped Lumora attendance system. There is no hard-coded device count.

## Data protection boundary
Preferred design: fingerprint matching and templates remain inside the terminal. Lumora stores device registration, opaque vendor employee codes, employee-device mappings, punch events and attendance calculations—not raw fingerprint images/templates. Any central template storage requires separate approval, privacy/legal review and threat modeling.

## Device lifecycle
Register tenant, branch, location, vendor, model, serial, adapter version, connection mode and auth status. States: active, offline, needs_attention, disabled, retired. Show last successful sync, last event, backlog, errors and firmware/software data when available.

## Employee mapping
Map organization, branch, employee, device, vendor_employee_code, effective_from/to, mapping status and audit. Vendor code is not Lumora employee ID and may differ across devices. Never guess unmapped identities.

## Immutable punch event
Persist device_id, vendor_event_id when available, vendor employee code, resolved employee when mapped, source timestamp/timezone, server receive timestamp, punch type if supported, safe verification metadata, payload hash, sync batch/cursor and processing state. Never keep template/image in payload.

## Processing
Authenticate device; validate tenant/branch; validate schema; prevent replay; deduplicate; resolve employee mapping; persist immutable event; publish attendance event; recalculate projection idempotently; advance cursor only after durable persistence. Unknown mappings are quarantined.

## Attendance calculation
Raw punches remain immutable. AttendanceDay is derived using assigned shift, timezone, grace, break, overnight, holiday and leave policies. Possible calculations: first-in, last-out, observed hours, late, early departure, overtime candidate, missing punch. Corrections append a reasoned record and trigger recalculation. Payroll rules remain separate.

## Offline and multiple-device behavior
If device supports local buffering, retain punches offline and replay after reconnection. Integration must handle paging, cursor, retry, reboot and repeated payloads. An employee may use more than one mapped device according to policy; central system must combine events without duplicates and handle cross-device clock skew. Show device last-seen and backlog.

## Page mappings
- HR-01: HR dashboard with attendance summary and device alert summary.
- HR-05: attendance calendar/list.
- HR-06: daily punch timeline and calculated day detail.
- HR-07: correction/regularization review.
- HR-08: device directory.
- HR-09: device details, health and sync history.
- HR-10: employee-to-device mappings.
- HR-11: unknown/unmapped punch quarantine.
- HR-12: attendance policy.
- HR-15: attendance reports.

## Security and operations
Per-device authentication and credential rotation; restricted mapping admin; audit access; no templates in logs; privacy notices/retention review; vendor and data-residency assessment; manual fallback attendance for device failure.

## Open decisions
Supported device vendors/models/protocol; push vs polling vs local gateway; shared devices across branches; punch direction; clock sync; grace/overtime/overnight policy; correction approval chain; retention and lawful processing basis.
