# System Architecture

## Objective
Provide a secure multi-tenant platform that begins with a reliable outpatient flow and adds hospital departments without allowing one module to own all workflows.

## Logical layers
1. Presentation: role-specific web workspaces for Front Desk, Doctor, Pharmacy, Lab, Radiology, Finance, HR, Admin and patient portal.
2. API edge: authentication, tenant resolution, request validation, rate limiting and correlation IDs.
3. Application services: use-case orchestration and authorization.
4. Domain modules: Patient, Appointment, Queue, Encounter, Prescription, Pharmacy, Billing, Documents, Attendance, HR, Lab, Radiology, IPD and other modules.
5. Integration adapters: payment, WhatsApp/SMS/email, biometric devices, DICOM/PACS and printers.
6. Persistence: transactional relational database, secure object storage and optional cache/read projections.
7. Operations: monitoring, audit, backup, restore, secrets and deployment.

## Recommended architecture
**PROPOSED:** Start as a modular monolith, not premature microservices. Enforce module boundaries, explicit public interfaces and data ownership. Extract services only when scaling, isolation or deployment evidence justifies it.

## Domain ownership
- Identity/Organization owns users, memberships, orgs, branches, roles.
- Patient owns demographics, identifiers and contacts.
- Appointment owns bookings, assignment and appointment lifecycle.
- Queue owns waiting-list projection and queue-entry order.
- Encounter owns consultation episode and clinical note lifecycle.
- Prescription owns authored/signed versions.
- Pharmacy owns orders, stock batches, dispensing and Pharmacy invoice.
- Billing owns invoices, payments, refunds and reconciliation.
- Documents owns rendered versions and delivery attempts.
- Attendance owns devices, employee mappings, punch events and attendance projections.
- HR owns employees, shifts, roster, leave and payroll inputs.
- Lab/Radiology own their orders, processing and authorized reports.

## Synchronous and asynchronous work
Commit authoritative source state synchronously. Use a transactional outbox for reliable downstream events:
- appointment created/assigned → doctor queue projection;
- prescription signed → Pharmacy hand-off if configured;
- payment verified → invoice/payment projection;
- fingerprint punch received → attendance day calculation;
- document finalized → optional delivery request.

The event may be asynchronous, but source state and outbox record commit atomically. Consumers must be idempotent.

## Queue architecture
Appointment owns the booking. Queue owns a rebuildable projection. The projection is derived from source events and must not become the only source of truth. Queue ordering must be deterministic and server-owned.

## Reliability patterns
Transactional outbox; idempotent consumers; unique business constraints; bounded retry; dead-letter visibility; correlation IDs; reconciliation jobs; no swallowed exceptions.

## Deployment decisions still open
Application framework, database, cloud provider/region, object storage, queue transport, observability and CI/CD vendor. Select only after scale/security requirements are approved.
