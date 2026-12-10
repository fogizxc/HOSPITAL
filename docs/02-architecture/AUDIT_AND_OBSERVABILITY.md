# Audit, Logging and Observability

## Separate records
- Security audit: who accessed/changed sensitive resources.
- Business audit: state changes such as emergency flag, prescription sign, dispense, refund and attendance correction.
- Application logs: diagnostics and errors.
- Metrics: numeric service/queue/device/payment/document health.
- Traces/correlation: path across services/events.

Do not use a debug log as a replacement for an immutable audit record.

## Mandatory audit data
actor, tenant, branch, action, target type/id, prior/new state reference where safe, timestamp, source (UI/API/integration/job), result, reason for sensitive override and correlation ID. Avoid copying full clinical content or biometric material.

## Sensitive actions
Patient record access where required by policy; patient merge; appointment Emergency flag; priority override; clinical note/prescription sign/amend; report authorization; Pharmacy dispense/substitution; invoice finalize; payment/refund; stock adjustment; attendance correction; role/permission change; device credential rotation; data export and access to documents.

## Observability metrics
Appointment and queue volume; queue update delay; outbox age/failure; Pharmacy routing pending/failed; payment webhook verification and reconciliation mismatches; document generation failures; message delivery outcome; device last-seen, sync backlog and quarantined punches; attendance calculation failures; API error/latency and database health.

## Alerting
Alert on tenant-scope errors, repeated auth failures, queue processing backlog, dead letters, failed payment verification, device event backlog, sync authentication failures, document generation outage, backup failure and unusual bulk export.

## Access and retention
Limit audit access to authorized roles; protect against tampering; define retention and legal hold; ensure export is auditable. Logs must not contain passwords, tokens, raw payment secrets, fingerprint templates or unnecessary patient/clinical information.
