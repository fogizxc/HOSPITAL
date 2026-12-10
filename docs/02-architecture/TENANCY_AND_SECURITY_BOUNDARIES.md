# Tenancy and Security Boundaries

## Tenant model
Tenant = healthcare organization. A tenant may contain branches, departments, locations, rooms and counters. Users have explicit memberships and branch/department scope. Patient, appointment, encounter, prescription, invoice, device and document records are tenant-owned.

## Isolation requirements
Every request, job, event consumer, report, export, realtime channel and file download enforces tenant and branch scope. Never trust organization_id or branch_id supplied by the browser without membership and parent-record validation.

## Data-layer safeguards
- Tenant-scoped repository methods.
- Composite unique constraints such as (organization_id, patient_number).
- Tenant-scoped foreign-key relationships where supported.
- No global ID as authorization.
- Automated IDOR and cross-tenant tests.
- Tenant context derived from authenticated membership, not arbitrary request data.

## Branch scope
A user may be authorized for one or many branches. All-branch access is a separate permission. Pharmacy enabled in Branch A does not imply Pharmacy enabled in Branch B. Appointments, queues, devices, inventory and services are branch-aware.

## Patient identity
Each organization assigns its own patient ID. Same phone in different tenants is not the same patient. Within-tenant duplicate review and merge requires authorization and audit. Never auto-merge by phone only.

## Security baseline
Secure password hashing; session expiry/revocation; optional MFA for privileged users; least privilege; TLS; encryption at rest; rate limiting; secure secrets management; audit; file access control; dependency scanning; backup/restore; incident response; retention/export workflows.

## Biometric boundary
Prefer fingerprint template storage/matching on the terminal. Central Lumora stores terminal employee reference mappings and punch events, not raw fingerprint images/templates. Any central template storage is a new high-risk proposal requiring owner and legal/privacy approval.

## Legal/privacy review
Obtain India-specific counsel review for patient data, health records, employee attendance, biometric processing, consent/notices, data retention, vendors, payments and electronic communication. This document is not a compliance certification.
