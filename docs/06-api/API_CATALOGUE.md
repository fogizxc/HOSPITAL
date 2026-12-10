# API Catalogue

## Contract status
This is the required API surface catalogue, not a final OpenAPI document. Every route must be specified in OpenAPI before implementation.

## Identity and organization
POST /auth/sessions; DELETE /auth/sessions/current; POST /auth/password-reset; POST /auth/mfa/verify; GET /me; GET /memberships; POST /organizations; GET/PATCH /organizations/{id}; CRUD /branches; CRUD /departments; CRUD /users; CRUD /roles; POST /users/{id}/role-assignments; GET /audit-events.

## Entitlement/subscription
GET /subscriptions/current; POST /subscriptions; POST /subscriptions/{id}/change-plan; GET /entitlements; POST /entitlements/{id}/activate; POST /entitlements/{id}/suspend. Platform write routes are privileged and audited.

## Patient
GET/POST /patients; GET/PATCH /patients/{id}; GET /patients/search; GET /patients/{id}/history; POST /patients/{id}/relationships; POST /patients/{id}/merge (controlled workflow only); POST /patients/{id}/consents.

## Scheduling and queue
CRUD /doctor-schedules; GET /availability; POST /appointments; GET /appointments; GET/PATCH /appointments/{id}; POST /appointments/{id}/assign; POST /appointments/{id}/check-in; POST /appointments/{id}/mark-emergency; POST /appointments/{id}/cancel; POST /appointments/{id}/reschedule; GET /doctors/{id}/queue; POST /queue-entries/{id}/call; POST /queue-entries/{id}/start-consultation; POST /queue-entries/{id}/complete.

## Clinical and prescription
POST /encounters; GET /encounters/{id}; POST /encounters/{id}/notes; POST /encounters/{id}/vitals; POST /encounters/{id}/diagnoses; POST /encounters/{id}/prescriptions; POST /prescriptions/{id}/sign; POST /prescriptions/{id}/amend; GET /prescriptions/{id}/versions.

## Pharmacy
GET /pharmacy/orders; GET /pharmacy/orders/{id}; POST /pharmacy/orders/{id}/acknowledge; POST /pharmacy/orders/{id}/dispenses; POST /pharmacy/returns; CRUD /pharmacy/medicines; GET /pharmacy/stock; POST /pharmacy/purchase-orders; POST /pharmacy/goods-receipts.

## Lab/Radiology
POST /lab/orders; GET /lab/worklist; POST /lab/samples; POST /lab/results; POST /lab/reports/{id}/authorize; POST /radiology/orders; GET /radiology/worklist; POST /radiology/studies; POST /radiology/reports; POST /radiology/reports/{id}/authorize.

## Hospital operations
POST /admissions; GET /beds/availability; POST /bed-assignments; POST /bed-transfers; POST /discharges; CRUD /nursing/tasks; POST /nursing/observations; POST /emergency-visits; POST /triage-records; CRUD /ot/procedures; POST /insurance/claims.

## Billing/documents/messaging
POST /invoices; GET /invoices; POST /payments/attempts; POST /payments/webhooks/{provider}; POST /refunds; GET /reconciliation; POST /documents/generate; GET /documents/{id}; POST /documents/{id}/deliveries; GET /deliveries.

## HR/attendance
CRUD /employees; CRUD /shifts; CRUD /rosters; POST /attendance/devices; GET /attendance/devices; POST /attendance/devices/{id}/sync; POST /attendance/events/ingest (device-authenticated); CRUD /attendance/mappings; POST /attendance/corrections; GET /attendance/reports.

## API contract requirement
For each endpoint specify method/path, request/response schema, examples, auth, tenant/branch scope, permission, entitlement, validation, state transitions, idempotency, error codes, pagination, audit, event side effect and automated tests.
