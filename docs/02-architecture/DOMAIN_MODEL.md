# Logical Domain Model

This is a conceptual model, not final SQL. Exact data types, indexing, partitions and normalization are decided in the database design phase.

## Organization and access
Organization, Branch, Department, User, OrganizationMembership, Role, Permission, RolePermission, UserRoleAssignment, ModuleEntitlement, OrganizationConfiguration.

## Patient and appointment
Patient, PatientIdentifier, PatientContact, PatientAddress, PatientRelationship, Appointment, AppointmentService, AppointmentStatusHistory, DoctorSchedule, ScheduleSlot, QueueEntry, QueuePriorityAudit, CheckIn.

## Clinical
Encounter, ClinicalNote, ClinicalNoteVersion, VitalObservation, DiagnosisEntry, Prescription, PrescriptionVersion, PrescriptionItem, ClinicalOrder, ClinicalSignature, AmendmentRecord.

## Pharmacy
PharmacyLocation, Medicine, Formulation, Supplier, PurchaseOrder, GoodsReceipt, StockBatch, StockLedgerEntry, PharmacyOrder, PharmacyOrderItem, DispenseRecord, DispenseItem, PharmacyInvoice, PharmacyReturn.

## Finance and documents
ServiceCatalogItem, Invoice, InvoiceLine, Payment, PaymentAttempt, PaymentAllocation, Refund, CreditNote, Settlement, ReconciliationRecord, Document, DocumentVersion, DocumentDelivery, MessageAttempt, ConsentRecord.

## HR and attendance
Employee, EmployeeCredential, Shift, RosterAssignment, AttendanceDevice, AttendanceDeviceEmployeeMapping, AttendancePunchEvent, AttendanceDay, AttendanceCorrection, LeaveRequest, PayrollPeriod.

## Hospital operations
LabOrder, Sample, LabResult, LabReport, LabAuthorization; ImagingOrder, ImagingStudy, ImagingReport, ImagingAuthorization; Admission, Ward, Room, Bed, BedAssignment, BedTransfer; NursingTask, NursingObservation; EmergencyVisit, TriageRecord; ProcedureBooking, OTRecord.

## Important relationships
Organization 1:N Branch and Patient. Patient 1:N Appointment. Appointment may have one or more encounters only if follow-up rules support it. Encounter 1:N notes and prescriptions. Prescription 1:N immutable versions. One eligible signed version may create one PharmacyOrder per destination. Invoice 1:N lines. Payments may be allocated to invoices only under approved checkout rules. Device 1:N punch events; employee-device mapping resolves vendor user code.

## Identifier and lifecycle rules
Use stable technical IDs and configurable human-readable numbers. Phone is never a primary key. Retryable actions use idempotency keys. Signed notes, prescriptions, finalized invoices, verified payments, stock ledger and raw punches are traceable; corrections append versions/events rather than delete history.
