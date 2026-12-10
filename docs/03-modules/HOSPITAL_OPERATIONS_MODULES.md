# Hospital Operations Modules — Scope Register

This document scopes later modules without pretending their detailed workflows are already approved. Each is a separate phase and requires a full page/workflow/data specification before implementation.

## IPD and beds
Admission request and acceptance; wards/rooms/beds; availability and occupancy; patient allocation; bed transfer; admission notes; progress notes; medication administration references; inpatient charges; deposits; discharge planning; discharge summary; bed turnover. Must integrate with billing and nursing without sharing unrestricted clinical access.

## Nursing
Shift/ward assignment; patient task list; observations/vitals; medication administration record; care plans; notes; handover; escalation acknowledgement; task completion. Does not authorize nurses to edit a doctor's signed prescription.

## Emergency department and ICU
Emergency registration; human-authored triage; emergency queue; doctor assignment; bed/observation; ICU admission; monitoring records; nursing tasks; procedures; transfer and discharge. The platform records clinical decisions and must not automate triage.

## OT and surgery
Theatre schedule; procedure booking; pre-op checklist; consent; room/equipment; surgical team; anaesthesia; intra-op record; post-op/recovery; consumable usage; procedure billing. Requires specialty and legal review.

## Inventory and procurement
Item catalogue; location stock; supplier; requisition; purchase order; receipt; transfer; stock count; adjustment; expiry/write-off; asset maintenance. All quantities derive from auditable stock ledger events.

## Insurance/TPA
Payer; policy/coverage; eligibility where integrated; preauthorization; claim documents; submission; query; settlement; rejection; outstanding report. Do not assume every insurer offers an API.

## Specialty candidates
Dental, dialysis, physiotherapy, maternity, vaccination, blood bank, ambulance, telemedicine, dietetics, mortuary and medical records. Each remains separately scoped.
