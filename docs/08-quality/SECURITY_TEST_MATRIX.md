# Security Test Matrix

## Required negative tests

| ID | Attack/test | Expected result |
|---|---|---|
| SEC-001 | Change organization ID in patient request | Denied; no data leakage |
| SEC-002 | Guess another tenant patient/appointment/document ID | Denied without existence disclosure |
| SEC-003 | Access unauthorized branch queue | Denied |
| SEC-004 | Call disabled Pharmacy API directly | Denied; no side effect |
| SEC-005 | Cashier attempts clinical sign | Denied |
| SEC-006 | Pharmacist edits signed prescription | Denied |
| SEC-007 | Fake payment success from browser | Invoice remains unpaid |
| SEC-008 | Forge/replay payment webhook | Rejected or idempotently ignored |
| SEC-009 | Submit fingerprint event from unknown device | Rejected/quarantined |
| SEC-010 | Device submits foreign tenant employee code | Quarantined; no wrong attribution |
| SEC-011 | Duplicate punch replay | One source event/one calculation effect |
| SEC-012 | Unauthorized Emergency marking | Denied and audited |
| SEC-013 | Unauthorized priority override | Denied and audited |
| SEC-014 | Reuse expired document link | Denied |
| SEC-015 | Bulk export without permission | Denied and logged |
| SEC-016 | Reuse revoked session | Denied |
| SEC-017 | Attempt to read biometric template via API/log | No template available |
| SEC-018 | SQL/HTML/script injection in patient search or document fields | Safely handled |
| SEC-019 | Cross-tenant realtime queue subscription | No foreign events |
| SEC-020 | Role escalation by editing client payload | Denied |

## Review requirements
Run automated security tests for every release. Conduct manual threat review and independent security assessment before production handling of real patient/biometric data. Record evidence and remediation. Passing this matrix does not itself certify compliance.
