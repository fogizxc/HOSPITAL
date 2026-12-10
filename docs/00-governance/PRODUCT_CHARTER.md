# Product Charter

## Vision
Lumora Healthcare is a configurable, multi-tenant healthcare operations platform for India. It supports clinics, polyclinics, specialist centres, diagnostic centres, hospitals and multi-branch groups through one shared platform with optional modules.

## Outcomes
1. Reduce repeated entry between Front Desk, Doctor and departments.
2. Maintain an accurate doctor queue and visible emergency priority.
3. Preserve authored, signed and versioned clinical records.
4. Route signed prescriptions automatically to a configured in-house Pharmacy.
5. Support a clean no-Pharmacy path without fake pharmacy transactions.
6. Produce professional print-ready documents.
7. Consolidate attendance from multiple fingerprint devices.
8. Add hospital modules progressively without cross-tenant leakage.

## Confirmed product principles
- One shared codebase; organization profile is configuration.
- Patient ID and patient record are unique within each organization. No automatic cross-organization merge.
- Phone is a mutable contact/search attribute, not identity.
- No AI clinical interpretation, diagnosis, treatment recommendation, prescription authoring or autonomous triage.
- Front Desk is the normal outpatient entry point.
- Appointment creation/assignment automatically updates the selected doctor's queue.
- Emergency waiting appointments sit above routine waiting appointments. Multiple emergencies are FIFO by queue-entry time unless an authorized human records an audited override.
- Doctor signs prescription before Pharmacy hand-off.
- Pharmacy is optional and branch-configured.
- Consultation and Pharmacy invoices are separate records.
- Multiple fingerprint attendance terminals per organization/branch are supported.
- PDF content wraps and paginates; never overlap or shrink to illegible type.
- Tenant, branch, role and module entitlement checks are server-side.

## Organization presets
Solo clinic, multi-doctor clinic, polyclinic, specialist centre, diagnostic centre, imaging centre, small hospital, medium/large hospital and multi-branch group. Presets are configuration, not separate products.

## Out of scope
AI clinical features; automatic cross-tenant patient sharing; unvalidated medical-device control; claimed compatibility with every biometric model; percentage-based medical fee share as a settled decision.

## Success criteria
The team can trace every page to an approved workflow, every workflow to data/API contracts and tests, the outpatient journey works with and without Pharmacy, emergency FIFO is deterministic and auditable, attendance from multiple devices reconciles without duplicates, and tenant isolation is proven by tests.
