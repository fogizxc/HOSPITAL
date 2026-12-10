# Core API Contract Register

## Status
This is a contract register and draft shape guide. Final OpenAPI schemas/examples must be generated and reviewed before implementation.

## Common request context
Authentication token/session; tenant/branch context derived from membership or validated selector; correlation ID; Idempotency-Key on retriable creates/commands. Do not trust raw tenant ID from browser.

## Common response rules
Return resource ID, status, timestamps and safe fields. Error response: code, message, correlation_id, optional field_errors, retryable. Lists use cursor/page pagination and stable server ordering.

## Appointment and queue commands
- POST /api/v1/appointments — create appointment; requires patient, branch, service, schedule, assigned doctor or approved pool, appointment type; returns appointment ID/status.
- GET /api/v1/appointments/{id} — tenant-scoped details.
- POST /api/v1/appointments/{id}/assign — assign/reassign doctor; requires permission and concurrency version.
- POST /api/v1/appointments/{id}/check-in — record arrival; idempotent.
- POST /api/v1/appointments/{id}/mark-emergency — permission, reason and source; creates/updates active emergency queue entry.
- GET /api/v1/doctors/{doctorId}/queue — server-sorted waiting queue; query includes branch and optional state filters.
- POST /api/v1/queue-entries/{id}/call — call patient.
- POST /api/v1/queue-entries/{id}/start-consultation — begin encounter.
- POST /api/v1/queue-entries/{id}/complete — complete/remove from waiting lifecycle.

## Clinical commands
- POST /api/v1/encounters — open encounter from eligible appointment.
- POST /api/v1/encounters/{id}/notes — create/update draft note with version check.
- POST /api/v1/encounters/{id}/prescriptions — create prescription draft.
- POST /api/v1/prescriptions/{id}/sign — explicit clinician signature; immutable version.
- POST /api/v1/prescriptions/{id}/amend — create traceable amendment.
No client call may sign on behalf of an unauthorized clinician.

## Pharmacy commands
- GET /api/v1/pharmacy/orders — branch-scoped incoming queue.
- POST /api/v1/pharmacy/orders/{id}/acknowledge — pharmacist acknowledgement.
- POST /api/v1/pharmacy/orders/{id}/dispenses — item/batch/quantity dispense event.
- POST /api/v1/pharmacy/orders/{id}/invoice — create/finalize according to approved policy.
Pharmacy route is generated from server-side signed prescription event; do not expose a client-controlled endpoint that can create arbitrary Pharmacy work from draft prescription.

## Billing commands
- POST /api/v1/invoices; POST /api/v1/payments/attempts; POST /api/v1/payments/webhooks/{provider}; POST /api/v1/refunds; GET /api/v1/reconciliation.
Validate invoice tenant, currency, due amount and provider transaction references.

## Attendance commands
- POST /api/v1/attendance/devices; POST /api/v1/attendance/devices/{id}/sync; POST /api/v1/attendance/events/ingest (adapter-authenticated); POST /api/v1/attendance/mappings; POST /api/v1/attendance/corrections.
Device ingestion must authenticate the device and not use employee-supplied identity as trusted authorization.

## Document and messaging
- POST /api/v1/documents/generate; GET /api/v1/documents/{id}; POST /api/v1/documents/{id}/deliveries.
Use short-lived authorized download grants and delivery idempotency.

## Required contract completion
Every endpoint needs OpenAPI request/response schemas, examples, auth, tenant/branch rule, validation, state transition, error codes, idempotency, pagination, audit, retry semantics and automated API tests.
