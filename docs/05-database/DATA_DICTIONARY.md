# Core Data Dictionary

This is the initial logical field dictionary for core records. Exact SQL types/lengths, nullability and indexes are finalized in the physical schema review.

## Organization and access
- Organization: id, legal_name, display_name, status, profile_type, timezone, locale, currency, configuration_version.
- Branch: id, organization_id, code, name, address, timezone_override, status, operating_hours_ref.
- User: id, login_identifier, credential_state, MFA_state, account_status.
- Membership: id, organization_id, user_id, membership_status, effective_from, effective_to.
- RoleAssignment: id, organization_id, user_id, role_id, scope_type, scope_id, effective dates.
- ModuleEntitlement: id, organization_id, optional branch_id, module_key, status, starts_at, ends_at, limits.

## Patient and schedule
- Patient: id, organization_id, patient_number, display_name, demographics per approved policy, status, registered_at, registered_by.
- PatientContact: id, organization_id, patient_id, channel, value, verified_at, effective dates, preference.
- PatientRelationship: id, organization_id, patient_id, related_person_id, relationship_type, authority/evidence reference.
- Appointment: id, organization_id, branch_id, patient_id, doctor_id, department_id, service_id, type, scheduled_start/end, source, fee_snapshot, status, emergency_flag, version.
- AppointmentStatusHistory: id, appointment_id, old_state, new_state, actor, reason, changed_at.
- QueueEntry: id, organization_id, branch_id, doctor_id, appointment_id/visit_id, category, queue_entered_at, state, sequence/version.
- QueuePriorityAudit: id, queue_entry_id, old/new priority/rank, actor, reason, timestamp.

## Clinical and prescription
- Encounter: id, organization_id, branch_id, patient_id, appointment_id nullable, clinician_id, status, opened_at, closed_at, version.
- ClinicalNoteVersion: id, encounter_id, version_number, author_id, content reference/snapshot, signature reference, signed_at, amendment_of.
- VitalObservation: id, encounter_id, type, value, unit, measured_at, recorded_by, source.
- Prescription: id, organization_id, encounter_id, patient_id, author_id, status, current_version.
- PrescriptionVersion: id, prescription_id, version_number, immutable content hash, signed_by, signed_at, status, supersedes_version_id.
- PrescriptionItem: id, prescription_version_id, authored medicine text, formulation, strength, dosage fields, quantity and instructions.

## Pharmacy and finance
- PharmacyOrder: id, organization_id, branch_id, destination_id, prescription_version_id, patient_id, status, received_at.
- DispenseRecord: id, pharmacy_order_id, pharmacist_id, dispensed_at, status.
- DispenseItem: id, dispense_id, prescription_item_id, medicine_id, batch_id, requested_qty, actual_qty.
- StockLedgerEntry: id, organization_id, location_id, item_id, batch_id, movement_type, quantity_delta, source_reference, actor, occurred_at.
- Invoice: id, organization_id, branch_id, department_owner, patient_id, source_reference, invoice_number, currency, subtotal, tax, discount, total, status, finalized_at.
- InvoiceLine: id, invoice_id, service/item snapshot, quantity, unit_price, tax, discount, line_total.
- Payment: id, organization_id, provider, provider_transaction_id, amount, currency, status, verified_at.
- PaymentAllocation: id, payment_id, invoice_id, allocated_amount.
- Refund: id, payment_id, invoice_id, amount, reason, requester, approver, provider_ref, status.

## Attendance
- AttendanceDevice: id, organization_id, branch_id, location, vendor, model, serial, adapter, auth_status, device_status.
- DeviceEmployeeMapping: id, device_id, employee_id, vendor_employee_code, valid_from/to, status.
- AttendancePunchEvent: id, device_id, vendor_event_id, employee_mapping_id, source_time, server_received_at, event_hash, validation_status.
- AttendanceDay: id, organization_id, employee_id, shift_date, calculated_status, first_in, last_out, totals, calculation_version.
- AttendanceCorrection: id, attendance_day_id, source_event_id, correction, reason, requester, approver, approved_at.

## Documents and messages
- Document: id, organization_id, branch_id, document_type, source_type/id, current_version, retention_class, status.
- DocumentVersion: id, document_id, version, template_version, storage_key, checksum, generated_at.
- DocumentDelivery: id, document_version_id, channel, recipient_ref, provider_message_id, status, attempt_count.

## Required future expansion
Add full dictionaries for every enabled module and every externally persisted integration object before its implementation. Do not treat this starter dictionary as complete physical schema.
