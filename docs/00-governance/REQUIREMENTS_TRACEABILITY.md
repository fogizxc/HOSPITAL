# Requirements Traceability

## Rule
Every requirement must trace through: source decision → workflow step → page ID/Stitch design → domain entity → API/event → acceptance test. A UI alone does not satisfy a requirement.

| ID | Requirement | Workflow/spec | Page IDs | Data/API area | Test family |
|---|---|---|---|---|---|
| REQ-001 | Tenant-specific patient ID | Patient module | FD-PAT-* | Patient | PAT |
| REQ-002 | Appointment shown automatically to assigned doctor | Outpatient | FD-APT-*, DOC-QUEUE-* | Appointment/Queue | APT |
| REQ-003 | Emergency above routine | Emergency queue | DOC-QUEUE-01 | QueueEntry | EMQ |
| REQ-004 | FIFO among emergency | Emergency queue | DOC-QUEUE-01 | emergency_entered_at | EMQ |
| REQ-005 | Signed prescription to Pharmacy | Prescription/Pharmacy | DOC-RX-*, PH-* | Prescription/PharmacyOrder | RX/PH |
| REQ-006 | No Pharmacy transaction when disabled | Pharmacy branch | FD-HANDOVER-*, DOC-RX-* | Entitlement | NPH |
| REQ-007 | Separate consultation and Pharmacy bills | Billing | FIN-*, PH-BILL-* | Invoice/Payment | FIN |
| REQ-008 | Multi-device attendance | Attendance | HR-BIO-* | Device/Punch | BIO |
| REQ-009 | Correct PDF pagination | Documents | DOC-PRINT-* | DocumentVersion | PDF |
| REQ-010 | WhatsApp failure independent | Messaging | MSG-* | DeliveryAttempt | MSG |
| REQ-011 | Tenant and branch isolation | Security | All protected pages | Tenant entities | TEN |
| REQ-012 | No AI clinical decision | Product charter | Clinical pages | No AI clinical entities | REVIEW |

## Per-feature traceability fields
Requirement ID/status; source location; workflow and state transition; page ID and Stitch artifact version; entity/table owner; API/event; permission; validation; failure/retry; audit; test IDs; operational metrics.
