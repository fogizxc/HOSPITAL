# API and Event Contract Standards

## API principles
Version public routes; validate path/query/body; derive tenant scope from authenticated membership; enforce role and entitlement; paginate and sort deterministically; return stable error codes and correlation IDs; make retryable commands idempotent; never leak stack traces, SQL or cross-tenant record existence.

## Candidate resource groups
/auth; /organizations; /branches; /memberships; /patients; /appointments; /schedules; /queue; /encounters; /clinical-notes; /prescriptions; /pharmacy/orders; /pharmacy/dispenses; /pharmacy/invoices; /lab/orders; /lab/samples; /lab/results; /radiology/orders; /radiology/studies; /radiology/reports; /invoices; /payments; /refunds; /reconciliation; /documents; /deliveries; /employees; /shifts; /attendance/devices; /attendance/events; /audit; /reports.

## Explicit commands
mark-emergency; assign-doctor; check-in; call-patient; start-encounter; sign-prescription; amend-prescription; acknowledge-pharmacy-order; dispense; finalize-invoice; verify-payment; refund; correct-attendance. Each validates current state and permissions.

## Error envelope
code, safe message, correlation_id, optional field_errors, retryable and safe details. No PII/clinical/secret leakage.

## Realtime queue
Use authenticated server-sent events, websockets or bounded polling. Scope by tenant/branch/doctor, reconnect safely and recover missed changes by fetching a versioned queue snapshot. Never trust client sorting as authoritative.

## Event contract
Every event has ID, type/schema version, tenant/branch, aggregate ID, timestamps, correlation/causation and minimal payload. Document schema compatibility and replay semantics.
