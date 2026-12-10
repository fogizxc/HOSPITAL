# Emergency Queue and Department Workflow

## Two separate emergency concepts
- **Outpatient Emergency priority:** an Emergency-marked appointment/visit for a specific doctor enters that doctor's Emergency waiting queue immediately when created or marked. FIFO within Emergency; all Emergency waiting entries above Routine.
- **Emergency Department visit:** separate ED registration, human triage, clinician assignment, care, transfer/admission/discharge workflow.

Never silently combine these into one workflow.

## Outpatient emergency sequence
1. Authorized user creates or marks visit Emergency and selects branch/doctor.
2. Server checks tenant, branch, permission and required reason.
3. Appointment/visit and emergency QueueEntry are persisted atomically with audit/outbox.
4. Server assigns queue position by emergency_entered_at ascending; no client rank input.
5. Doctor queue receives event and shows Emergency badge/rank.
6. Existing Emergency remains ahead of later Emergency; Routine remains below.
7. If a doctor is in consultation, the new Emergency waits at top; system does not forcibly interrupt.
8. Authorized staff/doctor performs any manual operational escalation; override policy remains PROPOSED pending approval.

## ED workflow
ED registration → temporary/permanent patient resolution → human triage → clinician/room assignment → clinical documentation/orders → observation/treatment recorded by staff → disposition (discharge, transfer, admission, ICU) → billing/documents. Triage fields and rules require clinical governance; no AI decisions.

## Audit and safety
Record who designated Emergency, when, why, source, doctor/branch, queue order and any override. Protect diagnosis/triage information from unauthorized reception display.

## Acceptance
Correct queue type; immediate insertion; FIFO; no cross-doctor fan-out; active consult unaffected automatically; ED workflow distinct; no algorithmic triage.
