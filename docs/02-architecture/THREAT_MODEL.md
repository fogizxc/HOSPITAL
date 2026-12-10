# Security Threat Model

## Assets
Patient identity/demographics; clinical notes/prescriptions/reports; invoices/payments; employee data/attendance; fingerprint-device credentials and event data; documents; user sessions; tenant configuration; integration secrets; backups.

## Trust boundaries
Browser ↔ API; tenant ↔ tenant; branch ↔ branch; role ↔ protected workflow; API ↔ database; application ↔ object storage; platform ↔ payment provider; application ↔ WhatsApp provider; device/site gateway ↔ attendance ingestion; worker ↔ message/event queue.

## Threat scenarios and controls

| Threat | Required controls |
|---|---|
| Cross-tenant IDOR | Server-derived tenant scope, scoped repository, composite constraints, adversarial tests |
| Branch data leakage | Branch authorization on every request/job/report |
| Privilege escalation | Least privilege, MFA for privileged roles, permission tests, audit role changes |
| Forged payment callback | Signature verification, provider status query, amount/order match, idempotency |
| Duplicate payment/dispense | Unique references, transaction and idempotency keys |
| Forged biometric event | Device auth, request signing, replay defense, registered device mapping |
| Attendance misattribution | Explicit device employee mapping, quarantine unknown codes, no guessing |
| Device credential compromise | Unique credential, rotation, revoke, limited network access |
| Document link leakage | Authenticated access, short-lived signed URLs, tenant checks and access audit |
| Clinical record tampering | Immutable signed versions, amendment trail and audit |
| Queue manipulation | Permission checks, server-owned timestamps, audit ordering overrides |
| Messaging recipient error | Consent/recipient confirmation and limited document link |
| Insider bulk export | Permission separation, approval, rate limit and audit |
| Malware/dependency compromise | Dependency scanning, patch process, build provenance and restricted secrets |
| Backup exposure | Encryption, access restrictions and restore monitoring |

## Abuse cases to test
A user changes org_id in request; a cashier marks unverified online payment paid; a pharmacist edits signed doctor's prescription; an attendance device submits another tenant employee code; duplicate device events add hours twice; a stale user downloads a patient document; a role change silently grants clinical access; emergency flag is applied by unauthorized user; malicious PDF filename/path causes storage traversal.

## Security review
Complete a formal threat review before production. Assign owner, likelihood, impact, mitigation, residual risk and test evidence. This file is an initial checklist, not proof of security.
