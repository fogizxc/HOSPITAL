# Patient Registry Domain Specification

## Ownership
Patient Registry owns organization-scoped patient identity, demographics, contact data, patient relationships and duplicate-resolution history. It does not own appointments, clinical notes, invoices or messages; it exposes stable patient references to those modules.

## Patient lifecycle
Proposed states: active, inactive, deceased (only if organization policy and lawful need), merged_into, archived. Deactivation is not deletion. Exact statuses require owner policy and legal review.

## Identity rules
- Each organization assigns its own Patient ID.
- Phone/email are contact channels and may change or be shared.
- Never merge across tenants.
- Duplicate detection is advisory; staff confirms.
- A guardian/dependent relationship links separate person records.
- Patient ID is never recycled after merge/deactivation.
- Avoid collecting government identifiers unless necessary and lawful.

## Data domains
Identity name; date of birth/age evidence; demographic fields selected by provider; patient contacts with verification and history; address; guardian/relationship; communication preferences/consent; source and registration metadata.

## Duplicate workflow
Search → candidate display → compare attributes → authorized decision → merge operation → alias old IDs → preserve original records/audit → update references transactionally or through controlled migration. Merge by phone alone is prohibited.

## Privacy and access
Front Desk can access demographics needed for registration; clinical notes and reports require separate permissions. Search is tenant/branch scoped. Access and bulk exports are audited.

## Integrations
Patient reference is passed to appointment, encounter, Pharmacy, Lab/Radiology, billing, documents and portal via immutable ID. Consumers never key patient linkage on phone.

## Acceptance rules
Tenant-specific ID uniqueness; shared phone supported; no cross-tenant search/merge; duplicate warnings; traceable demographic corrections; guardian records separate; retention-safe deactivation.
