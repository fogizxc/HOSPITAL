# Roles and Permission Matrix

## Authorization sequence
For every request/event/job: authenticate actor; resolve tenant membership; validate branch/department scope; check permission; check module entitlement; check record-specific rules (assignment, signature state, ownership). UI guards are not security controls.

## Roles
- Platform Super Admin: platform-level tenant operations; no default clinical access.
- Organization Owner: organization, subscription, users and reporting.
- Hospital Administrator: branches, departments and operations; admin status alone does not grant clinical signing.
- Front Desk: patient registration, appointment, check-in, permitted collection and handover.
- Doctor: permitted patient history, assigned encounters, clinical notes and prescriptions.
- Pharmacist: Pharmacy order review, dispensing, stock and Pharmacy invoice; cannot edit signed doctor prescription.
- Lab Technician / Authorizer: sample/result workflow with separate entry and authorization rights.
- Radiology Technician / Radiologist: acquisition workflow and report authoring/signing.
- Nurse: vitals, nursing notes, tasks and medication administration.
- Cashier: collect and reconcile; refund approval may be separate.
- Accountant: financial reporting/reconciliation; no clinical edits by default.
- HR Manager: employee, roster, attendance, leave and payroll.
- Attendance Admin: device registration, employee mapping and attendance correction; no template export.
- Inventory Manager: stock and procurement.
- Patient: own authorized portal records only.

## Permission examples
patient.read.demographics; patient.create; patient.merge.within_tenant; appointment.create; appointment.assign_doctor; appointment.mark_emergency; queue.view.assigned_doctor; queue.override_emergency_order; encounter.create; encounter.read.assigned; clinical_note.edit_draft; clinical_note.sign; prescription.create; prescription.sign; prescription.amend; pharmacy.order.receive; pharmacy.dispense; invoice.finalize; payment.collect; refund.request; refund.approve; attendance.device.manage; attendance.event.view; attendance.correct; document.generate; document.deliver; audit.read.

## Separation of duties
- Emergency marking must be permission controlled and audited.
- Reprioritization must be limited to an approved human clinical role with reason.
- Doctor signs clinical record; pharmacist confirms actual dispensing.
- Cashier cannot mark a failed gateway callback paid.
- Attendance corrections preserve original punch and require reason.
- Refund, stock adjustment, discount and role changes may require second approval.

## Audit
Capture actor, org, branch, action, entity, timestamp, source, result, reason and correlation ID. Do not log clinical note content, secrets or biometric templates.
