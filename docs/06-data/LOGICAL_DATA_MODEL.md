# Logical Data Model and Lifecycle

## General conventions
Tenant-owned entities carry organization scope. Branch-owned operational records carry branch scope. Use stable technical IDs and separately configured human-readable numbers. Store timestamps in UTC, preserve source timezone evidence. Store money as fixed precision/minor units, never binary floating point. Use explicit statuses and versioned migrations.

## Entity groups
Organization/access: Organization, Branch, Department, User, Membership, Role, Permission, Entitlement, Configuration.
Patient/appointment: Patient, PatientIdentifier, Contact, Address, Appointment, AppointmentStatusHistory, DoctorSchedule, QueueEntry, QueuePriorityAudit, CheckIn.
Clinical: Encounter, ClinicalNote/Version, Vital, DiagnosisEntry, Prescription/Version/Item, ClinicalOrder, Signature, Amendment.
Pharmacy: Medicine, Supplier, PurchaseOrder, GoodsReceipt, StockBatch, StockLedger, PharmacyOrder/Item, Dispense/Item, PharmacyInvoice, Return.
Finance: ServiceCatalog, Invoice/Line, PaymentAttempt, Payment, Allocation, Refund, CreditNote, Settlement, Reconciliation.
Documents: Document, DocumentVersion, GenerationJob, Delivery, MessageAttempt, Consent.
HR: Employee, Shift, Roster, AttendanceDevice, DeviceEmployeeMapping, PunchEvent, AttendanceDay, Correction, Leave, PayrollPeriod.
Diagnostics/hospital: LabOrder, Sample, Result, Report, Authorization, ImagingOrder, Study, Report, Admission, Ward, Bed, Assignment, Transfer, NursingTask, EmergencyVisit, TriageRecord, ProcedureBooking.

## Lifecycle
Patient identity remains stable; contact history may change. Appointment and QueueEntry lifecycles are separate. Signed clinical versions immutable. Finalized invoices and verified payments traceable. Stock changes are ledger entries. Raw attendance punches immutable; daily attendance is derived. Corrections append records. Document versions are preserved.

## Retention
Define retention per patient/clinical, finance, employee, device event, message metadata and audit class. Subscription expiry or employee deactivation does not cascade-delete records. Legal hold, export, correction and retention behavior require legal review.
