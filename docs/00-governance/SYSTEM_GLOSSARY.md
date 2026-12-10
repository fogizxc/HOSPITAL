# System Glossary

| Term | Meaning |
|---|---|
| Tenant / Organization | Independent healthcare business using Lumora |
| Branch | Physical operating location owned by a tenant |
| Department | Functional unit such as OPD, Pharmacy, Lab or Radiology |
| Patient ID | Organization-scoped identifier for a patient record |
| Appointment | Scheduled or registered request to see a provider |
| Visit | Patient's operational arrival/attendance episode |
| Queue Entry | One waiting-list episode for a provider/department |
| Emergency | Owner-designated urgent queue class; not an AI triage result |
| Encounter | Clinical consultation episode |
| Clinical Note | Clinician-authored documentation |
| Prescription | Clinician-authored medicine instruction set |
| Prescription Version | Immutable signed snapshot of a prescription |
| Pharmacy Order | Pharmacy-owned task generated from eligible signed prescription |
| Dispense | Record of what a pharmacist actually supplied |
| Invoice | Financial document for one service owner/department |
| Payment | Verified collection of funds |
| Payment Allocation | Mapping of collected money to one or more invoices |
| Attendance Punch | Immutable event received from an attendance terminal |
| Attendance Day | Derived interpretation of punch events against a shift |
| Entitlement | Organization/branch permission to use a paid module |
| RBAC | Role-based access control |
| Outbox | Durable database record for reliable asynchronous event publication |
| Idempotency | Repeated command/event has one intended effect |
| DICOM | Medical imaging data/communication standard family |
| TPA | Third-party administrator involved in insurance claims |

Use these meanings consistently. Do not use appointment, visit, encounter, invoice and payment interchangeably.
