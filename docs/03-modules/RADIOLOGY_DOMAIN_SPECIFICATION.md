# Radiology Domain Specification

## Ownership
Radiology owns modality/resource schedule, imaging order worklist, study metadata, report drafts and authorized report versions. DICOM/PACS may remain an external system of record for images depending on integration choice.

## Order lifecycle
ordered → scheduled → arrived → in_progress → study_available → reporting → authorized → report_released, with cancelled/rescheduled/rejected states. An order being scheduled does not mean study acquired; study available does not mean report signed.

## Workflows
Doctor creates an imaging request. Configured Radiology destination receives it. Scheduler assigns modality/time. Technician records patient identity check and procedure/acquisition metadata. Study is linked to patient/order. Radiologist authors and signs report. Authorized report is delivered to permitted recipient.

## DICOM/PACS
Integration must define patient/order accession mapping, modality worklist, study UID, image storage, retrieval, report association and reconciliation. Do not assume vendor API or DICOM capability without technical verification.

## Report integrity
Report author, signer, version and timestamps recorded. Signed report immutable; correction is an addendum/new version. No AI interpretation or diagnostic suggestions.

## Billing and delivery
Radiology invoice is separate department billing. Report delivery is independent from payment unless owner policy legally/operationally requires otherwise.

## Acceptance
Correct order destination, no duplicate worklist item, patient-study association, authorized signature, protected image link, auditable correction and no unauthorized cross-tenant file access.
