# Requirements Traceability

## Rule
Every requirement traces through: decision → workflow/state transition → exact page ID and Stitch version → domain entity → API/event → acceptance test. Wildcard page references are not accepted in completed traceability.

| ID | Requirement | Workflow/spec | Exact page IDs | Data/API area | Test family |
|---|---|---|---|---|---|
| REQ-001 | Tenant-specific patient ID | Patient/Front Desk | FD-02, FD-03, FD-04 | Patient | PAT |
| REQ-002 | Appointment appears automatically for assigned doctor | Outpatient/appointment | FD-08, FD-09, DOC-02 | Appointment/Queue | APT |
| REQ-003 | Emergency before routine | Emergency queue | FD-12, DOC-02 | QueueEntry | EMQ |
| REQ-004 | FIFO among emergency entries | Emergency queue | DOC-02 | emergency_entered_at | EMQ |
| REQ-005 | Signed prescription routes to Pharmacy | Clinical/Pharmacy | DOC-08, DOC-09, PH-02, PH-03 | Prescription/PharmacyOrder | RX/PH |
| REQ-006 | No Pharmacy transaction when disabled | No-Pharmacy handover | DOC-09, FD-14 | Entitlement/Document | NPH |
| REQ-007 | Separate consultation and Pharmacy invoices | Billing | FD-13, FIN-02, FIN-04, PH-12 | Invoice/Payment | FIN |
| REQ-008 | Multi-device fingerprint attendance | Attendance | HR-05 through HR-12 | Device/Punch/AttendanceDay | BIO |
| REQ-009 | Correct PDF pagination | Document handover | FD-14, DOC-13, PH-12 | DocumentVersion | PDF |
| REQ-010 | WhatsApp failure independent | Messaging | FD-15 | DeliveryAttempt | MSG |
| REQ-011 | Tenant and branch isolation | Security | All tenant-scoped pages | Tenant entities | TEN |
| REQ-012 | No AI clinical decision | Product charter | DOC-04 through DOC-14 | Clinical entities | REVIEW |

## Completion fields
Requirement ID/status; source decision; workflow and state; page ID and Stitch artifact version; entity owner; API/event; role permission; validation; failure/retry; audit; test IDs; operational metrics.
