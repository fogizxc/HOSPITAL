# Nursing Operations Domain Specification

## Ownership
Nursing owns nursing assignment, nursing observations, care-plan task completion, handover and medication administration records according to granted scope. It does not own or edit a doctor's signed prescription.

## Core functions
Ward/shift assignment; patient task list; vitals and observations; nursing notes; care plan; medication administration; escalation acknowledgement; handover; task completion and reporting.

## Medication administration
Must reference an authorized prescription/order. Capture patient, medication, dose administered as recorded by nurse, route, time, administrator and omission/withheld reason. The software does not recommend dose or decide whether to administer. Conflicts or missing orders are escalated to authorized clinician workflow.

## Observations
Capture value, unit, time, source device/manual entry and author. Preserve corrections. Do not make autonomous alerts without approved clinical governance.

## Handover
Structured handover records outgoing/incoming staff, shift, patient allocation, pending tasks, time and acknowledgement. Restrict data to authorized care team.

## Acceptance
Nurse cannot alter signed prescription; administration event links to authorized order; omitted medication reason recorded; observations traceable; cross-branch and role boundaries enforced.
