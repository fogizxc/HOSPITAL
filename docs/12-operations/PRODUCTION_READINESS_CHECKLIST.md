# Production Readiness Checklist

## Product and workflow
- Scope and workflows approved.
- No unresolved decision blocks enabled modules.
- Role/permission matrix approved.
- Clinical governance reviews signed-record flows.
- Financial policies and invoice definitions approved.
- Patient communication/guardian rules approved.

## Security/privacy/legal
- Threat model reviewed.
- Tenant/branch isolation tests pass.
- Privacy and data retention schedule approved by counsel.
- Biometric attendance model reviewed.
- Vendor/subprocessor agreements reviewed.
- Incident response and breach assessment process ready.
- Security testing and penetration test completed where appropriate.

## Data and reliability
- Schema and migrations reviewed.
- Backup and restore drill passed.
- RPO/RTO approved and tested.
- Outbox/dead-letter operations ready.
- Payment and stock reconciliation pass.
- Document/object-store integrity verified.
- Attendance offline replay tested on supported hardware.

## Integrations
- Payment sandbox/production certification completed.
- WhatsApp template/provider behavior tested.
- Fingerprint device adapter conformance passed per model.
- DICOM/PACS/printer compatibility tested when enabled.
- Provider support/escalation contacts available.

## Operations
- Monitoring, metrics and alerts active.
- On-call and incident roles assigned.
- Runbooks are environment-specific and tested.
- Deployment/rollback plan approved.
- Data migration/export/customer offboarding tested.
- Customer support and escalation process active.

## Go-live approval
Each enabled module has evidence, known limitations and named owner. Product owner and accountable clinical/operations/finance/security leads approve launch. An AI agent cannot approve production readiness.
