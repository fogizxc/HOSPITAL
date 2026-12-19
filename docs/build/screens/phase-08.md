# Screens for phase 8 (24)
Generated from the mockups; content after the header is visible text, in order. `[input]`/`[select]` = control, `{x}` = button, `¦x` = table column. Sample values are illustrative, not rules. Open the source HTML only if layout is unclear. `SCREEN_CHANGES` in the phase file overrides this text.

## laboratory · Laboratory
`/lab` · lab.read · detail · `design/stitch/laboratory/`
Lumora North / Core Operations / Laboratory Laboratory Specimen tracking, analyzer queue status, and recorded report release log. { Log Specimen } Pending Reports 29 STAT Queue 18 Released Today 164 Avg Turnaround 34m Specimen & Report Worklist Analyzers #1 & #2 Online ¦ Order ID ¦ Patient Ref ¦ Lab Panel ¦ Collected ¦ Status LAB-9042 PT-4108 · ED Bay 4 CBC + Metabolic Panel 09:10 AM STAT Priority LAB-9041 PT-4092 ·  …

## radiology · Radiology
`/radiology` · radiology.read · detail · `design/stitch/radiology/`
Lumora North / Core Operations / Radiology Radiology & Imaging Imaging modality schedules, suite availability, and recorded scan status. { Schedule Imaging } Scheduled Scans 36 In Suite Now 4 Completed Today 24 Suites Operational 5 / 6 Imaging Queue ¦ Time ¦ Patient Ref ¦ Modality / Suite ¦ Status 09:15 AM PT-4108 · ED Bay 4 CT-1 · North Wing Priority 09:30 AM PT-4119 · L. Chen X-Ray Suite A In Progress 10:00 AM PT-4 …

## DOC-10 · Lab Order Composer
`/doctor/lab-order-composer` · lab_order.create · editor · `design/stitch/doc_10_lab_order_composer/`
Lumora North / Doctor Workspace / DOC-10 DOC-10 Doctor Lab order composer Hospital Overview (patient-header) Patient * [input] Selected Lab Panels * [input] Priority * [input] Routing * [input] {Cancel} {Save Record}

## DOC-11 · Radiology Order Composer
`/doctor/radiology-order-composer` · radiology_order.create · editor · `design/stitch/doc_11_radiology_order_composer/`
Lumora North / Doctor Workspace / DOC-11 DOC-11 Doctor Radiology order composer Hospital Overview (patient-header) Patient * [input] Modality & Study * [input] Priority * [input] Routing * [input] {Cancel} {Save Record}

## LAB-01 · Dashboard
`/lab/dashboard` · lab.read · dashboard · `design/stitch/lab_01_dashboard/`
Lumora North / Laboratory / LAB-01 LAB-01 Lab Technician / Authorizer Dashboard Hospital Overview (patient-header) Incoming Orders 29 18 STAT · 11 Routine In Processing 14 Analyzers #1 & #2 Pending Authorization 6 Awaiting Lab Authorizer Released Today 164 Avg 34m TAT ¦ Order ID ¦ Patient Ref ¦ Panel ¦ Priority ¦ Status LAB-9042 PT-4108 · ED Bay 4 CBC + Metabolic STAT Processing LAB-9041 PT-4092 · Cardiology Lipid Pa …

## LAB-02 · Catalogue Packages
`/lab/catalogue-packages` · lab.catalogue · list · `design/stitch/lab_02_catalogue_packages/`
Lumora North / Laboratory / LAB-02 LAB-02 Lab Administrator Catalogue/packages Hospital Overview (patient-header) [input] {All Status} {Add Test} ¦ Test Code ¦ Test / Package Name ¦ Sample Type ¦ Standard TAT ¦ Fee ¦ Action L-CBC Complete Blood Count EDTA Whole Blood 45 mins $35.00 {Open} L-CMP Comprehensive Metabolic Panel Serum 60 mins $65.00 {Open} L-LIP Lipid Profile Serum 60 mins $45.00 {Open} Showing 1–3 of 3 r …

## LAB-03 · Incoming Orders
`/lab/incoming-orders` · lab.read · list · `design/stitch/lab_03_incoming_orders/`
Lumora North / Laboratory / LAB-03 LAB-03 Lab Technician Incoming orders Hospital Overview (patient-header) [input] {All Status} {Refresh Queue} ¦ Order ID ¦ Patient Ref ¦ Ordering Doctor ¦ Tests ¦ Priority ¦ Action ¦ Action LAB-9043 PT-4129 · ED Bay 2 Dr. K. Nair Troponin I, CBC STAT Collect Sample {Open} LAB-9044 PT-4119 · Orthopedics Dr. S. Morales Pre-Op Panel Routine Collect Sample {Open} Showing 1–2 of 2 record …

## LAB-04 · Sample Collection Labels
`/lab/sample-collection-labels` · lab.collect · form · `design/stitch/lab_04_sample_collection_labels/`
Lumora North / Laboratory / LAB-04 LAB-04 Lab Technician Sample collection/labels Hospital Overview (patient-header) Order ID * [input] Specimen Tube * [input] Barcode Label ID * [input] Phlebotomist / Collector * [input] {Cancel} {Save Record}

## LAB-05 · Sample Worklist Status
`/lab/sample-worklist-status` · lab.read · queue · `design/stitch/lab_05_sample_worklist_status/`
Lumora North / Laboratory / LAB-05 LAB-05 Lab Technician Sample worklist/status Hospital Overview (patient-header) [input] {All Status} {Scan Barcode} ¦ Barcode ¦ Order ID ¦ Analyzer ¦ Loaded At ¦ Status ¦ Action BC-9042-A LAB-9042 Hematology #1 09:12 AM Running {Open} BC-9041-A LAB-9041 Chemistry #2 08:58 AM Ready for Entry {Open} Showing 1–2 of 2 records {Prev} 1 {Next}

## LAB-06 · Result Entry
`/lab/result-entry` · lab.result · editor · `design/stitch/lab_06_result_entry/`
Lumora North / Laboratory / LAB-06 LAB-06 Lab Technician Result entry Hospital Overview (patient-header) Order ID * [input] Total Cholesterol * [input] LDL Cholesterol * [input] HDL Cholesterol * [input] Technician enters measured values only; no AI interpretation. {Cancel} {Save Record}

## LAB-07 · Result Review Authorization
`/lab/result-review-authorization` · lab.authorize · editor · `design/stitch/lab_07_result_review_authorization/`
Lumora North / Laboratory / LAB-07 LAB-07 Lab Authorizer Result review/authorization Hospital Overview (patient-header) LAB-9041 · Result Authorization Active Record Patient Ref PT-4092 · Mateo Alvarez Entered By Tech R. Gomez (09:14 AM) QC Check Passed Authorizer Dr. L. Gomez (Pending Sign-off) Requires explicit Lab Authorizer sign-off before report release.

## LAB-08 · Report Preview Delivery
`/lab/report-preview-delivery` · lab.read · editor · `design/stitch/lab_08_report_preview_delivery/`
Lumora North / Laboratory / LAB-08 LAB-08 Lab / Front Desk Report preview/delivery Hospital Overview (patient-header) (policy-banner) LAB-9038 · Authorized Lab Report PDF Active Record Pagination Multi-page safe with repeating header Signed By Dr. L. Gomez Physical Print Available WhatsApp Delivery Separate action (Awaiting organization configuration) Report delivery state is independent of billing and pharmacy.

## LAB-09 · Reagents Consumables
`/lab/reagents-consumables` · lab.read · detail · `design/stitch/lab_09_reagents_consumables/`
Lumora North / Laboratory / LAB-09 LAB-09 Lab Technician Reagents/consumables Hospital Overview (patient-header) [input] {All Status} {Request Restock} ¦ Reagent / Supply ¦ Lot No. ¦ Remaining ¦ Expiry ¦ Status ¦ Action Hematology Lyse Reagent RG-441 18 Liters 2027-04-01 Healthy {Open} EDTA Vacutainer Tubes VT-912 140 Units 2027-09-15 Low Stock {Open} Showing 1–2 of 2 records {Prev} 1 {Next}

## LAB-10 · Reports Analytics
`/lab/reports-analytics` · lab.read · report · `design/stitch/lab_10_reports_analytics/`
Lumora North / Laboratory / LAB-10 LAB-10 Lab Lead Reports/analytics Hospital Overview (patient-header) [input] {All Status} {Export Metrics} ¦ Metric ¦ Today ¦ 7-Day Avg ¦ Target ¦ Action STAT Turnaround Time 24 mins 27 mins < 30 mins {Open} Routine Turnaround Time 48 mins 52 mins < 60 mins {Open} Showing 1–2 of 2 records {Prev} 1 {Next}

## RAD-01 · Dashboard
`/radiology/dashboard` · radiology.read · dashboard · `design/stitch/rad_01_dashboard/`
Lumora North / Radiology / RAD-01 RAD-01 Radiology Tech / Radiologist Dashboard Hospital Overview (patient-header) Scheduled Today 36 MRI, CT, X-Ray, US In Suite 4 Active scans Pending Reporting 8 Awaiting radiologist Suites Online 5 / 6 CT-2 in calibration ¦ Order ID ¦ Patient Ref ¦ Modality ¦ Suite ¦ Status RAD-5012 PT-4108 · ED Bay 4 CT Head CT-1 Priority RAD-5011 PT-4119 · Orthopedics X-Ray Knee X-Ray A In Progre …

## RAD-02 · Modality Catalogue
`/radiology/modality-catalogue` · radiology.read · list · `design/stitch/rad_02_modality_catalogue/`
Lumora North / Radiology / RAD-02 RAD-02 Radiology Admin Modality/catalogue Hospital Overview (patient-header) [input] {All Status} {Add Study} ¦ Code ¦ Study Name ¦ Modality ¦ Duration ¦ Fee ¦ Action R-CT-HD CT Head Non-Contrast CT 20 mins $320.00 {Open} R-MRI-BR MRI Brain MRI 45 mins $680.00 {Open} R-XR-KN X-Ray Knee (AP/Lat) X-Ray 15 mins $95.00 {Open} Showing 1–3 of 3 records {Prev} 1 {Next}

## RAD-03 · Imaging Schedule
`/radiology/imaging-schedule` · radiology.schedule · detail · `design/stitch/rad_03_imaging_schedule/`
Lumora North / Radiology / RAD-03 RAD-03 Radiology Tech Imaging schedule Hospital Overview (patient-header) [input] {All Status} {Book Slot} ¦ Time ¦ MRI-1 ¦ CT-1 ¦ X-Ray Suite A ¦ Action 09:30 AM Open PT-4108 (Priority) PT-4119 (In Progress) {Open} 10:00 AM PT-4092 · M. Alvarez PT-4130 · Scheduled Open {Open} Showing 1–2 of 2 records {Prev} 1 {Next}

## RAD-04 · Orders
`/radiology/orders` · radiology.read · list · `design/stitch/rad_04_orders/`
Lumora North / Radiology / RAD-04 RAD-04 Radiology Tech Orders Hospital Overview (patient-header) [input] {All Status} {Refresh Orders} ¦ Order ID ¦ Patient Ref ¦ Ordering Doctor ¦ Study ¦ Priority ¦ Action ¦ Action RAD-5012 PT-4108 Dr. K. Nair CT Head STAT Assign Suite {Open} RAD-5013 PT-4092 Dr. R. Chen Chest X-Ray PA Routine Schedule {Open} Showing 1–2 of 2 records {Prev} 1 {Next}

## RAD-05 · Technician Worklist
`/radiology/technician-worklist` · radiology.acquire · queue · `design/stitch/rad_05_technician_worklist/`
Lumora North / Radiology / RAD-05 RAD-05 Radiology Technician Technician worklist Hospital Overview (patient-header) [input] {All Status} {Log Contrast / Notes} ¦ Order ID ¦ Patient Ref ¦ Suite ¦ Checklist ¦ Action ¦ Action RAD-5011 PT-4119 · L. Chen X-Ray Suite A Shielding Verified Complete Scan {Open} RAD-5012 PT-4108 · E. Vance CT-1 Contrast N/A Start Scan {Open} Showing 1–2 of 2 records {Prev} 1 {Next}

## RAD-06 · Study Image Association
`/radiology/study-image-association` · radiology.read · detail · `design/stitch/rad_06_study_image_association/`
Lumora North / Radiology / RAD-06 RAD-06 Radiology Technician Study/image association Hospital Overview (patient-header) RAD-5011 · DICOM Study Association Active Record Study Instance UID 1.2.840.113619.2.55.3... Series Count 2 Series (AP & Lateral) Modality DX · X-Ray Suite A PACS Sync Verified Associates captured imaging study with order RAD-5011 for radiologist review.

## RAD-07 · Radiologist Report
`/radiology/radiologist-report` · radiology.report · editor · `design/stitch/rad_07_radiologist_report/`
Lumora North / Radiology / RAD-07 RAD-07 Radiologist Radiologist report Hospital Overview (patient-header) Order & Study * [input] Comparison * [input] Radiologist Findings * [input] Impression * [input] {Cancel} {Save Record}

## RAD-08 · Report Review Sign
`/radiology/report-review-sign` · radiology.authorize · editor · `design/stitch/rad_08_report_review_sign/`
Lumora North / Radiology / RAD-08 RAD-08 Radiologist Report review/sign Hospital Overview (patient-header) RAD-5011 · Final Report Sign-off Active Record Reporting Radiologist Dr. Vikram Rao Report State Draft Ready for Signature Signature Lock Immutable once signed Signing locks the report and makes it available to the ordering clinician.

## RAD-09 · Report Delivery
`/radiology/report-delivery` · radiology.read · editor · `design/stitch/rad_09_report_delivery/`
Lumora North / Radiology / RAD-09 RAD-09 Radiology / Front Desk Report delivery Hospital Overview (patient-header) (policy-banner) RAD-5008 · Report Delivery Active Record Signed By Dr. Vikram Rao Physical Print Printed at Counter WhatsApp / Portal Configurable (Awaiting organization configuration) Independent radiology delivery workflow.

## RAD-10 · Analytics
`/radiology/analytics` · radiology.read · report · `design/stitch/rad_10_analytics/`
Lumora North / Radiology / RAD-10 RAD-10 Radiology Lead Analytics Hospital Overview (patient-header) [input] {All Status} {Export Report} ¦ Modality ¦ Scans Today ¦ Avg Wait ¦ Suite Utilization ¦ Action CT 14 18 mins 88% {Open} MRI 8 32 mins 76% {Open} X-Ray 14 11 mins 64% {Open} Showing 1–3 of 3 records {Prev} 1 {Next}

