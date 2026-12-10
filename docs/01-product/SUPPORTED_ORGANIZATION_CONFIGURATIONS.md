# Supported Organization Configurations

## Product rule
All organization types use one platform and shared domain services. Configuration presets may enable common combinations but must not create divergent code paths.

## Profiles
- Solo doctor clinic.
- Multi-doctor clinic.
- Polyclinic.
- Specialist centre.
- Diagnostic laboratory.
- Radiology/imaging centre.
- Small hospital.
- Medium/large hospital.
- Multi-branch hospital/clinic group.

## Organization configuration dimensions
- Organization profile and legal/business identity.
- Branches and operating hours.
- Departments, rooms, wards, beds, counters and service locations.
- Doctors, staff, roles and branch memberships.
- Consultation and service catalogues with pricing.
- Appointment duration, slot rules, walk-in behavior and queue policy.
- Enabled modules and entitlement scope.
- In-house Pharmacy/Lab/Radiology destinations.
- Document branding, numbering, tax configuration and print formats.
- Attendance policies and registered devices.
- Notification provider, templates and communication consent.
- Timezone, locale, currency and supported languages.

## Configuration inheritance
Proposed hierarchy: platform defaults → organization settings → branch overrides → permitted department/service overrides. A lower level can override only fields explicitly declared overridable. Record effective configuration and its version for financial/clinical historical reproducibility.

## No accidental capability
An organization profile does not automatically authorize a clinical workflow. Module entitlement, branch configuration, role permission and workflow preconditions must all pass.

## Multi-branch behavior
A tenant may have shared users and centralized reporting, but patient access, queues, Pharmacy routing, stock, devices, service pricing and operating hours are branch-aware. Cross-branch capabilities require explicit authorization and configuration.

## Setup validation
Do not activate an organization for live use until required identity, branch, admin, role, service, clinician schedule, document, module and integration settings pass an onboarding checklist.
