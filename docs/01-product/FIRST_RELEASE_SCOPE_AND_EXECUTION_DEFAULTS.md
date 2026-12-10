# First Release Scope and Execution Defaults

**Status:** Coding defaults selected by owner delegation, 10 December 2026. These enable phase-scoped implementation; they are not legal, clinical, financial, provider or hardware certifications. The authoritative OPEN decision register remains intact.

## Initial release
Initial executable product scope is outpatient-first for Clinic, Polyclinic and Hospital OPD. Diagnostic Centre workflows start in Phase 8. IPD, Nursing, ICU, OT, Inventory and Insurance start as separate Phase 9 slices. Patient Portal is deferred until independent authentication, guardian and consent policies are approved. The platform data model remains configurable for later organization profiles.

## Phase 1–4 build sequence
- Phase 1: platform foundation — AUTH, organization/branch, identity, memberships, roles, permissions, entitlements, audit, local infra and CI.
- Phase 2: patient and Front Desk — tenant-specific patients, search, registration, schedules, appointments, walk-ins and check-in.
- Phase 3: Doctor/clinical — queue, encounter, vitals, notes, draft/sign/version prescription and amendment.
- Phase 4: Emergency — permission-controlled marking, immediate server FIFO, non-blocking doctor notification and audit.

## OPEN decision defaults and deferrals

| Open item | Coding default | Status |
|---|---|---|
| OPEN-001 consultation fee timing | No consultation fee collection in Phases 1–4. Keep neutral state; decide invoice/collection timing before Phase 6. | Deferred / OPEN |
| OPEN-002 combined checkout | Separate Consultation and Pharmacy invoices; no combined checkout in MVP. | Default no combined checkout |
| OPEN-003 dispense-before-payment | Do not implement until Pharmacy/Finance policy approved. | Deferred / OPEN |
| OPEN-004 Emergency marker role | Implement appointment.mark_emergency; default Doctor and Front Desk roles, audited; organization may narrow permission. | Phase 4 default |
| OPEN-005 Emergency override | No manual rank override in initial release; strict server FIFO. | MVP coding default; OPEN remains until owner/clinical sign-off before Phase 4 |
| OPEN-006 doctor alert | Notify assigned doctor when Emergency enters; persistent until acknowledged; no automatic escalation timer in MVP. | Phase 4 default |
| OPEN-007 active consultation | Never terminate or auto-pause current consultation. Show alert; current encounter continues; Emergency remains next waiting entry. | Phase 4 default |
| OPEN-008 routine order | FIFO by server checked_in_at; stable queue-entry ID tie-breaker; late check-in joins tail; no-show is explicit and authorized. | Phase 2/4 default |
| OPEN-009 walk-in | Create appointment with source WALK_IN; routine entry only at check-in; Emergency insertion immediate if marked Emergency. | Phase 2/4 default |
| OPEN-010 close with diagnostics pending | Encounter may close; Lab/Radiology orders continue independently as pending. | Phase 3/8 default |
| OPEN-011 Pharmacy model | One configured Pharmacy destination per branch in MVP; cross-branch shared Pharmacy deferred. | Phase 5 default |
| OPEN-012 prescription intent | Branch config determines active in-house destination; doctor sees destination before signature; external/patient-managed Rx is not routed internally. | Phase 5 default |
| OPEN-013/014 fingerprint vendor/connectivity | Vendor-neutral adapter boundary only; no physical integration until Phase 7 vendor/model and connectivity selected. | Deferred / OPEN |
| OPEN-015/016 attendance policy/correction | Payroll calculations and correction approvals remain out of scope until Phase 7 decisions signed. | Deferred / OPEN |
| OPEN-017 payment provider | No live gateway in Phases 1–4; provider selected before Phase 6 integration. | Deferred / OPEN |
| OPEN-018 tax/invoice policy | No production tax assumptions. Invoice numbering/tax/discount/credit-note policy approved before Phase 6. | Deferred / OPEN |
| OPEN-019 messaging provider/templates | No live patient messaging in Phases 1–4; provider, templates, consent and callback tested before Phase 6. | Deferred / OPEN |
| OPEN-020 entitlement scope | Organization entitlement is upper bound; branch can enable/disable only modules granted at org level. | Phase 1 default |
| OPEN-021 subscription grace/readonly | Phase 1 uses audited manual entitlement provisioning; no automated subscription billing/expiry lock. | Deferred |
| OPEN-022 initial organization profiles | Proposed first release: Clinic, Polyclinic and Hospital OPD. Diagnostic Centre Phase 8; IPD and advanced modules Phase 9. | Proposed scope default; owner sign-off required before Phase 2/8/9 |
| OPEN-023 locale/currency/timezone | en-IN, INR and Asia/Kolkata are creation defaults; store UTC, preserve source timezone; currency explicit per org. | Coding default |
| OPEN-024 hosting/database/storage | Dev/CI: Docker Compose + PostgreSQL 18. Production cloud/region/provider selected before staging after legal/data-residency/security/cost review. | Local resolved; production OPEN |
| OPEN-025 SLO/RPO/RTO | No service promise yet. Measure in Phase 10; approve numerical targets before launch. | Deferred / OPEN |
| OPEN-026 consent/guardian | Explicit consent per purpose/channel; guardian authority recorded; never infer consent from a shared phone. No outbound messaging before review. | Safety default; legal review |
| OPEN-027 retention/amendment | Never auto-delete clinical/financial/audit history; signed content amended via linked immutable amendment. Retention periods require legal review. | Safety default; retention OPEN |
| OPEN-028 portal scope/authentication | Patient Portal excluded from first release; defer until authentication/guardian/consent approved. | Deferred |
| OPEN-029 clinician credential verification | Manual review by authorized organization verifier; signing permission withheld until VERIFIED; recovery is MFA-backed, supervised and audited. | Coding default; launch review |
| OPEN-030 0.5% commercial model | Do not implement percentage-of-appointment pricing until Indian healthcare legal/finance review and explicit owner decision. | Deferred / OPEN |

## Phase 1 exclusions
No patient/appointment, clinical, queue, Emergency, prescription, Pharmacy, finance/payment, WhatsApp, biometric device, Lab/Radiology, IPD, Nursing, ICU, OT, Inventory, Insurance or Patient Portal operations. No production deployment or real data.

## Non-negotiable data safeguards
- Synthetic data only.
- Patient ID is tenant-specific; phone/email are mutable contact/search only.
- No automatic cross-org patient merge.
- No AI clinical function or auto-signing.
- No automatic purge of historical clinical/financial/audit records.
- No live provider credentials in Git.

An OPEN decision may be deferred only with a safe no-operation behavior. Defaults here do not certify a production module without required owner, clinical, finance, security, legal and provider review.