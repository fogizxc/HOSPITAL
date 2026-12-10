# Laboratory and Radiology Modules

## Shared principle
Lab and Radiology are separate destination departments. A doctor order is routed only to the selected configured department/module. Neither department is an obligatory stage in the Pharmacy flow. No AI interpretation or diagnosis.

## Laboratory
Catalogue/packages; sample requirements; order queue; barcode/label; collection; receipt; processing; rejection; technician worklist; result entry; units/reference ranges; review/authorization; report generation; critical-result communication process configured by provider; billing; reagent/consumables; audit and reports.

### Lab lifecycle
ordered → pending_collection → collected → received → processing → awaiting_authorization → authorized → report_released; alternative states include rejected, cancelled, recollection_required. Only authorized users release final report. Preserve result version and authorizer.

## Radiology
Modality and catalogue; schedule; order queue; worklist; technician acquisition; study/image association; DICOM/PACS adapter where selected; radiologist report; review/sign; report delivery; billing and reporting.

### Radiology lifecycle
ordered → scheduled → arrived → in_progress → study_available → reporting → authorized → report_released; with cancelled/rescheduled states. Image availability and report authorization are different facts.

## Integration and security
Use patient/encounter/order references, tenant/branch checks, minimum required patient data and idempotent order creation. DICOM/PACS integration is vendor-specific and must be scoped separately. Protect images/reports with authorized access, expiring URLs and audit.

## Pages
Lab: LAB-01 through LAB-10 in PAGE_INVENTORY. Radiology: RAD-01 through RAD-10. Every page requires an individual page specification and Stitch artifact.

## Acceptance
Order appears only in configured target department; duplicate events do not duplicate orders; unauthorized technician cannot authorize; final report is versioned; document delivery is independent of report state; tenant isolation applies to images and files.
