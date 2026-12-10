# Outpatient Master Workflow

## Actors
Patient/attendant, Front Desk, Doctor, Pharmacist (optional), Cashier, document service and messaging provider.

## A. Registration and appointment
1. Front Desk searches patient within the current organization.
2. Show candidates without auto-merging.
3. If new, create patient and organization-specific Patient ID.
4. Capture contact and communication preferences/consent.
5. Select branch, department, doctor, date/time or walk-in.
6. Display configured service/consultation fee.
7. If Emergency, require configured permission; record actor, time and reason; insert into assigned doctor's Emergency waiting list.
8. Save appointment and publish events.
9. Doctor queue projection updates automatically; no duplicate entry.

## B. Arrival and queue
1. Front Desk records patient arrival/check-in.
2. Queue entry becomes waiting according to approved eligibility rules.
3. Emergency waiting entries precede all Routine entries.
4. Emergency entries use FIFO by emergency queue-entry timestamp.
5. Routine entries use configured ordering (proposed: check-in time, then scheduled time, then stable ID).
6. Doctor queue updates live or through bounded polling.
7. Doctor opens patient; queue entry becomes in_consultation.
8. A new Emergency entry is shown at the top but does not automatically interrupt the active consultation.

## C. Consultation
Doctor reviews permitted history; records notes, examination, doctor-entered diagnosis and advice; creates prescription and independent Lab/Radiology orders where needed; reviews and signs clinical records. Signed versions are immutable and amendment-traceable.

## D. Pharmacy-enabled branch
1. Confirm active module entitlement, branch configuration, in-house destination, patient intent and signed prescription with medicine items.
2. Create durable routing intent/outbox event.
3. Pharmacy consumer creates one linked PharmacyOrder.
4. Pharmacy dashboard displays order.
5. Pharmacist reviews stock/batch/expiry and records full/partial/unavailable items.
6. Pharmacist records actual dispensed items/quantities.
7. Generate separate Pharmacy invoice.
8. Collect/verify payment according to the approved payment policy.
9. Generate Pharmacy invoice/receipt and other patient documents.
10. Record physical handover of medicines/documents; digital delivery is separate.

## E. No integrated Pharmacy
1. No PharmacyOrder, stock reservation, inventory movement, dispense event or Pharmacy invoice.
2. Signed prescription remains in clinical record and available to Doctor/authorized Front Desk.
3. Complete consultation billing under the selected policy.
4. Generate appointment slip, signed prescription, consultation invoice/receipt and optional visit summary.
5. Doctor or Front Desk hands documents to patient and records handover.
6. Optional WhatsApp delivery occurs independently.

## F. Independent Lab/Radiology
Doctor orders are routed only to configured Lab/Radiology modules. They do not pass through Pharmacy. Each department owns order status, processing, report authorization and its billing references.

## Independent state machines
Appointment, queue entry, encounter, prescription, Pharmacy order, invoice, payment, dispense, document generation and handover each have independent lifecycle states. Never mark a visit paid because a prescription is signed. Never reopen an encounter because WhatsApp failed.
