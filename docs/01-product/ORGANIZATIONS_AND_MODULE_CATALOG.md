# Organization Profiles and Module Catalog

## Organization presets
Solo clinic; multi-doctor clinic; polyclinic; specialist centre; diagnostic/lab centre; imaging centre; small hospital; medium/large hospital; multi-branch group. These are configuration presets on one codebase.

## Core platform
Organization and branch administration; identity and access; subscriptions and entitlements; audit; configuration; documents; notifications; integration administration; reporting framework.

## Core outpatient
Patient registry; Front Desk; appointment calendar; check-in and queue; Doctor workspace; encounter and clinical records; prescription authoring/signing; consultation billing; document handover.

## Optional modules
Pharmacy; Lab; Radiology/imaging; IPD and beds; Nursing; Emergency/ICU; OT/surgery; HR; biometric attendance; inventory/procurement; insurance/TPA; analytics; multi-branch; specialty modules such as dental, dialysis or physiotherapy.

## Entitlement rules
1. Module key and version are stable.
2. Entitlements may be organization- or branch-scoped; exact scope remains an OPEN architecture decision per module.
3. UI visibility does not grant access. Server validates module entitlement and user permission.
4. Disabled modules cannot accept new work or create side effects.
5. Historical records remain readable under retention and access policy when a module is disabled.
6. Dependency validation prevents activation without prerequisites.
7. Every entitlement change is audited and has an effective timestamp.

## Pharmacy condition
Check active entitlement AND active branch Pharmacy configuration AND destination availability AND prescription intent. Do not infer Pharmacy availability from an organization-level flag alone if branches differ.

## Configuration, not code forks
Organization-specific values include timezone, locale, currency, appointment duration, doctor schedules, services/prices, branch numbering, tax configuration, print templates, departments, device count and integration credentials.

## Open items
Module entitlement scope, module dependencies, branch-centralized Pharmacy design, specialty-specific mandatory fields and commercial packaging.
