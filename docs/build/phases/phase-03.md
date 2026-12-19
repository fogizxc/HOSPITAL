# Phase 3 — Doctor workspace and clinical records
**Read:** schema/03_clinical.sql, screens/phase-03.md, docs/03-workflows/DOCTOR_CONSULTATION_AND_PRESCRIPTION.md, docs/03-modules/{DOCTOR_AND_CLINICAL_RECORDS,PRESCRIPTION_AND_SIGNATURE_DOMAIN_SPECIFICATION}.md.
**Behaviour specs:** `docs/05-ui-stitch/page-specs/` for DOC-02, DOC-04, DOC-08, DOC-09 (DECISIONS.md and this file override them).
**Screens (12):** DOC-01–09, DOC-12–14.

## Slices
1. `POST /queue-entries/{id}/call`, `/start-consultation` (opens encounter, idempotent), `POST /encounters/{id}/close`; `GET /dashboards/doctor`.
2. History (`GET /patients/{id}/clinical-history`, audited read), vitals, notes: `PUT /encounters/{id}/notes/{kind}` with If-Match, `/notes/{id}/sign`, `/notes/{id}/amend`.
3. Prescription: `POST /encounters/{id}/prescriptions`, `PUT /prescription-versions/{id}` (items), `/sign`, `/prescriptions/{id}/amend {reason}`, `/prescription-versions/{id}/cancel`.
4. Certificates and referrals as note kinds; follow-up creates an appointment request.

## Rules
Signing requires: own encounter, verified credential, explicit `confirm: true` with the version number; in one transaction set signature and SHA-256 of canonical content, supersede the earlier version, write audit and outbox `prescription.signed`. Nothing is inferred or auto-filled. Autosave uses version checks.

## Screen changes
- DOC-08: medicine (free text until phase 5 adds catalogue search), formulation, strength, dose, route, frequency, duration, timing, quantity, instructions, in-house/external choice; add/remove lines.
- DOC-09: preview exactly what is signed, with confirm dialog. DOC-10/11: hidden until phase 8.
- DOC-01: persistent emergency alert with acknowledge (uses notification).

## Done when
Signed content cannot change by API or SQL; unverified doctor cannot sign; concurrent edits give CONFLICT; another doctor cannot open the encounter without `clinical.read`; admin roles get 403.

Security: apply `docs/build/security/CONTROLS.md` and the rows for this phase in `docs/build/security/SCHEMA_ADDITIONS.md`; list the SEC controls and proving tests in the PR.
