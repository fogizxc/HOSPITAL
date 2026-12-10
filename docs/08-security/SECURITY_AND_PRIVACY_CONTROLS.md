# Security and Privacy Controls

## Scope
Applies to patient, clinical, financial, employee, biometric attendance, document and platform data. This engineering control baseline must be reviewed against current Indian law, healthcare rules, contracts and operating model before production.

## Identity and access
Secure password hashing; session revocation; MFA for privileged roles where approved; least privilege; scoped RBAC; field-level authorization; separation of duties; no hidden admin bypass; periodic access review; rapid role revocation.

## Tenant isolation
Server-derived tenant context, branch-level checks, tenant-aware data constraints, scoped background jobs, tenant-scoped events/realtime, file authorization and cross-tenant tests.

## Data protection
TLS; encryption at rest; key management; secret manager; data classification; minimum necessary collection; safe exports; data retention; secure deletion where legally permitted; backup encryption and access controls.

## Clinical integrity
Signed clinical records are immutable/versioned. Amendments preserve prior state. Clinician signature is server-authoritative. No AI clinical interpretation or autonomous decision. Access to sensitive clinical records is permissioned and auditable.

## Financial integrity
Server verifies payment; payment/allocations/refunds reconcile; stock and dispense ledger are auditable; no client-only paid status; no destructive correction.

## Biometric privacy
Prefer on-device fingerprint matching/templates. Central platform handles attendance event and mapping only. Device integrations use credentials/certificates, replay controls and minimal data. Central storage of templates is prohibited by default and requires separate approval, legal basis, threat model and retention controls.

## File security
Validate file type/size; malware scan; random object keys; private storage; signed short-lived downloads; safe PDF rendering; no path traversal or script injection; audit sensitive access.

## Vendor/integration security
Review sub-processors, data location, access, retention, breach notification, API scopes, credential rotation, vendor offboarding and data deletion/return.

## Incident readiness
Detection, severity, containment, preservation of evidence, notification/legal assessment, recovery and post-incident review. Security testing is ongoing; this file is not certification.
