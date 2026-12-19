# Phase 8 — Laboratory and radiology
**Read:** schema/08_diagnostics.sql, screens/phase-08.md, docs/03-modules/{LAB_DOMAIN_SPECIFICATION,RADIOLOGY_DOMAIN_SPECIFICATION}.md, docs/09-business-rules/STATE_MACHINE_CATALOGUE.md.
**Screens (24):** DOC-10–11, LAB-01–10, RAD-01–10, laboratory, radiology.

## Slices
1. Test catalogue linked to services; parameters `{key,label,unit,type,referenceRanges:[{sex,ageMin,ageMax,low,high}]}`.
2. Doctor orders (`/diagnostic-orders`), department invoice.
3. Lab: collect with barcode, receive, reject/recollect, results, authorise, amend, reagents.
4. Radiology: schedule (no resource overlap), arrive, acquire, study reference and attachments, report, authorise, addendum.
5. Report PDF, delivery, dashboards and reports.

## Rules
Transitions only as in the schema status list, enforced by `policy.ts`. Entry and authorisation by different permissions; authoriser needs verified credential. Flags show "outside reference range" from configured ranges only; no interpretation text. Barcode unique.

## Screen changes
LAB-06: fields generated from test parameters, not fixed analytes. RAD-06: upload report images (PDF/JPEG/PNG) and study reference. LAB-04: printable barcode label.

## Done when
Unauthorised technician cannot release; released report immutable; disabled module blocks orders; doctor sees only released reports.

Security: apply `docs/build/security/CONTROLS.md`; list the SEC controls and proving tests in the PR.
