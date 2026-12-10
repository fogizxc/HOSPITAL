# IPD and Bed Management Domain Specification

## Ownership
IPD owns admission episodes, ward/room/bed inventory, bed assignments/transfers, inpatient operational status, discharge workflow and IPD service charge references. Billing owns invoice/payment. Clinical owns clinician notes and orders. Nursing owns nursing observations/tasks.

## Admission lifecycle
requested → approved/accepted → admitted → transferred (repeatable) → discharge_planned → discharged; alternate cancelled/rejected. Capture requester, approver, responsible clinician, admission reason as clinician-entered data, source encounter and timestamps.

## Bed model
Hospital location hierarchy: facility → building/floor (optional) → ward → room → bed. Bed status: available, occupied, reserved, cleaning, blocked, maintenance. Occupancy is derived from active assignments; prevent two active patients in one bed by transactional constraint.

## Bed transfer
Validate target bed available, record source/destination, requested/approved by, effective time and clinical handover reference. Maintain historical bed assignments; do not update old assignment in place.

## Inpatient records
Admission record and timeline link to clinical notes, orders, medication administration and nursing tasks. Sensitive records remain under clinical permissions.

## Discharge
Discharge readiness checklist, doctor authorization, discharge instructions/summary, pending report/medicine handling, final billing reconciliation and bed turnover. Clinical sign-off is distinct from payment completion; exact blockers are organization policy.

## Billing
IPD charges may include bed, procedure, service, consumables and deposits. Rate snapshots and effective dates preserve history. Do not silently reprice an existing admission.

## Acceptance
No duplicate bed occupancy, auditable transfers, correct tenant/branch, admission-discharge status consistency, document versioning and finance state separation.
