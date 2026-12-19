# Phase 9 — Inpatient, nursing, ICU, OT, inventory, insurance
**Read:** schema/09_inpatient_ops.sql, screens/phase-09.md, docs/03-modules/{IPD_AND_BED_MANAGEMENT,NURSING_OPERATIONS,EMERGENCY_AND_ICU,OT_AND_SURGERY,INVENTORY_AND_PROCUREMENT,INSURANCE_AND_TPA}.md.
**Screens (44):** IPD-01–10, NUR-01–07, ER-03, ICU-01–03, OT-01–06, INV-01–10, INS-01–06, ward_bed_manager.
Run as five sub-phases, one session group each: 9a beds+IPD, 9b nursing+triage+ICU, 9c OT, 9d inventory, 9e insurance.

## Rules
- `emergency_visit` already exists from phase 4; do not create it again.
- Admit/transfer: lock bed; close old assignment and open new in one transaction; discharged bed → `cleaning` → `available`.
- Discharge needs doctor sign-off (signed `discharge` note); financial clearance is shown and, by setting `ipd.block_discharge_on_balance`, enforced.
- IPD charges: bed per calendar day plus services; deposits are payments on an IPD invoice (partial allowed). Price snapshot at charge time.
- MAR only against signed prescription items; nurses cannot edit orders.
- Triage and observation values are typed by staff; no thresholds or alarms.
- Inventory: medicines stay in the pharmacy ledger; inventory ledger covers other items. Transfer is out then in (in transit between). Requester ≠ approver.
- Claims: status never implies payment; settlement is recorded as a payment with method `bank`.

## Endpoints
Resources `/beds /admissions /care-tasks /medication-administrations /emergency-visits/{id}/triage /procedures /inventory/{items,balances,movements} /procurements /assets /payers /coverages /claims`; state changes as commands. Contracts for all of them already exist in openapi.yaml (v2.0.0); refine request bodies marked `obj` as each sub-phase is built, then regenerate types.

## Done when
No bed or theatre double use under concurrency; no negative stock; MAR duplicate refused; claim totals reconcile with invoices.

Security: apply `docs/build/security/CONTROLS.md`; list the SEC controls and proving tests in the PR.
