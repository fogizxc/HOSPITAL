# Entity Relationships and ERD Requirements

## Core relationship model
- Organization 1:N Branch, Patient, UserMembership, Subscription/Entitlement, ServiceCatalog and AuditEvent.
- Branch N:1 Organization; has departments, schedules, queues, Pharmacy/Lab/Radiology destinations, attendance devices and local settings.
- Patient 1:N Contact, Appointment, Encounter, Document and Invoice.
- Appointment N:1 Patient, Branch, Service and assigned Doctor; Appointment 1:N StatusHistory and may have QueueEntry episodes.
- QueueEntry N:1 Doctor and Branch; belongs to one Appointment or registered visit; queue history is retained.
- Encounter N:1 Patient, Branch and clinician; may reference an Appointment; Encounter 1:N ClinicalNoteVersion, Prescription and ClinicalOrder.
- Prescription 1:N PrescriptionVersion; PrescriptionVersion 1:N PrescriptionItem.
- Eligible PrescriptionVersion 0..1:N PharmacyOrder depending on explicit destination semantics; uniqueness prevents duplicate routing to same destination.
- PharmacyOrder 1:N OrderItem/Fulfillment/Dispense; Dispense 1:N DispenseItem.
- DispenseItem references StockBatch and produces StockLedgerEntry.
- Invoice 1:N InvoiceLine; Payment M:N Invoice through PaymentAllocation.
- Refund references original Payment and Invoice; stock return is separate linked movement.
- AttendanceDevice 1:N PunchEvent and Mapping; Employee 1:N Mapping/Punch and AttendanceDay.
- Document 1:N DocumentVersion; DocumentVersion 1:N DeliveryAttempt.
- Employee 1:N Shift/Roster/Leave and employment history.

## Integrity requirements
Every child inherits or directly stores tenant scope and is validated against parent tenant. Branch must belong to same tenant. Do not allow child row with patient from Tenant A and appointment from Tenant B. Use composite foreign keys or equivalent data-access enforcement and tests.

## ERD deliverables
Provide logical ERD, physical ERD, optional module ERDs and cross-module relationship matrix. Mark cardinality, optionality, ownership, deletion behavior and lifecycle. Include data lineage for events and reports.

## No ambiguous polymorphism
If a generic SourceReference is used, document allowed source types and enforce reference validity via domain logic and reconciliation. Prefer explicit foreign keys when feasible.

## Mermaid ERD guidance
Use Mermaid erDiagram in repository after schema approval. Do not generate a misleading ERD from incomplete conceptual entities.
