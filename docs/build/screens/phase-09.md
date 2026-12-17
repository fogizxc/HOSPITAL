# Screens for phase 9 (44)
Generated from the mockups; content after the header is visible text, in order. `[input]`/`[select]` = control, `{x}` = button, `¦x` = table column. Sample values are illustrative, not rules. Open the source HTML only if layout is unclear. `SCREEN_CHANGES` in the phase file overrides this text.

## ward_bed_manager · Ward Bed Manager
`/wards` · ward.manage|admission.read · detail · `design/stitch/ward_bed_manager/`
Lumora North / Core Operations / Ward & Bed Manager Ward & Bed Manager Live bed allocation, housekeeping turnover, and inpatient transfer queue. { Assign Bed } Total Staffed Beds 228 Occupied 184 Available Now 38 Maintenance / Turnover 6 {ICU · Critical Care (20)} {Cardiology (36)} {Surgical B (48)} Occupied Available Cleaning ICU-301 PT-4012 RN M. Lopez ICU-302 Turnover EVS Active ICU-303 Available Ready for admit I …

## ER-03 · Human Authored Triage
`/emergency/human-authored-triage` · er.triage · detail · `design/stitch/er_03_human_authored_triage/`
Lumora North / Emergency & ICU / ER-03 ER-03 Emergency Nurse / Doctor Human-authored triage Hospital Overview (patient-header) Patient Ref * [input] Clinician-Recorded Chief Complaint * [input] Recorded Vitals * [input] Clinician Priority Note * [input] Emergency is an operational ordering status, never an automated AI severity assessment. {Cancel} {Save Record}

## ICU-01 · Icu Dashboard
`/icu/icu-dashboard` · nursing.manage · dashboard · `design/stitch/icu_01_icu_dashboard/`
Lumora North / Emergency & ICU / ICU-01 ICU-01 ICU Staff ICU dashboard Hospital Overview (patient-header) ICU Capacity 17 / 20 85% occupied Available ICU Beds 2 ICU-303, ICU-306 Maintenance 1 ICU-307 Biomed Active Alerts 1 Bed transfer pending ¦ Bed ¦ Patient Ref ¦ Assigned RN ¦ Attending ¦ Status ICU-301 PT-4012 · J. Mercer RN M. Lopez Dr. K. Nair Monitored ICU-303 — — — Available ICU-304 PT-4044 · C. Evans RN J. Pa …

## ICU-02 · Bed Monitoring Record
`/icu/bed-monitoring-record` · nursing.manage · editor · `design/stitch/icu_02_bed_monitoring_record/`
Lumora North / Emergency & ICU / ICU-02 ICU-02 ICU Staff Bed/monitoring record Hospital Overview (patient-header) ICU-301 · PT-4012 (J. Mercer) Active Record Heart Rate 78 bpm Blood Pressure 118 / 74 mmHg SpO2 98% Assigned Nurse Marcus Lopez, RN Recorded bedside monitoring values.

## ICU-03 · Observations
`/icu/observations` · nursing.manage · detail · `design/stitch/icu_03_observations/`
Lumora North / Emergency & ICU / ICU-03 ICU-03 ICU Staff Observations Hospital Overview (patient-header) [input] {All Status} {Log Observation} ¦ Time ¦ BP ¦ HR ¦ SpO2 ¦ Temp ¦ Recorded By ¦ Action 09:00 AM 118/74 78 98% 98.2°F RN M. Lopez {Open} 08:00 AM 120/76 80 98% 98.4°F RN M. Lopez {Open} Showing 1–2 of 2 records {Prev} 1 {Next}

## INS-01 · Payer Directory
`/insurance/payer-directory` · insurance.manage · list · `design/stitch/ins_01_payer_directory/`
Lumora North / Insurance & TPA / INS-01 INS-01 Insurance / TPA Staff Payer directory Hospital Overview [input] {All Status} {Add Payer} ¦ Payer ID ¦ Insurer / TPA Name ¦ Plan Types ¦ Active Claims ¦ Status ¦ Action PAY-01 BlueCross Health PPO / HMO 18 Active {Open} PAY-02 Aetna Clinical Employer Group 11 Active {Open} Showing 1–2 of 2 records {Prev} 1 {Next}

## INS-02 · Coverage
`/insurance/coverage` · insurance.manage · detail · `design/stitch/ins_02_coverage/`
Lumora North / Insurance & TPA / INS-02 INS-02 Insurance / TPA Staff Coverage Hospital Overview Coverage Verification · PT-4092 (Mateo Alvarez) Active Record Payer Aetna Clinical Policy Number AET-88412-09 Coverage Status Verified · Active Co-pay Rule 20% Outpatient Coverage verified at Front Desk / Insurance desk.

## INS-03 · Preauthorization
`/insurance/preauthorization` · insurance.manage · detail · `design/stitch/ins_03_preauthorization/`
Lumora North / Insurance & TPA / INS-03 INS-03 Insurance / TPA Staff Preauthorization Hospital Overview [input] {All Status} {New Preauthorization} ¦ Preauth ID ¦ Patient Ref ¦ Payer ¦ Requested Procedure ¦ Status ¦ Action PA-4410 PT-4115 · D. Patel BlueCross Health Inpatient Surgical Stay Approved {Open} PA-4412 PT-4122 · B. O'Connor Aetna Clinical Arthroscopic Repair Submitted {Open} Showing 1–2 of 2 records {Prev} …

## INS-04 · Claim Submission
`/insurance/claim-submission` · insurance.manage · detail · `design/stitch/ins_04_claim_submission/`
Lumora North / Insurance & TPA / INS-04 INS-04 Insurance / TPA Staff Claim submission Hospital Overview [input] {All Status} {Submit Claim} ¦ Claim ID ¦ Invoice ¦ Payer ¦ Claimed Amount ¦ Status ¦ Action CLM-9921 INV-IPD-4412 BlueCross Health $3,420.00 Settled {Open} CLM-9922 INV-CON-4411 Aetna Clinical $75.00 Submitted {Open} Showing 1–2 of 2 records {Prev} 1 {Next}

## INS-05 · Query Tracking
`/insurance/query-tracking` · insurance.manage · detail · `design/stitch/ins_05_query_tracking/`
Lumora North / Insurance & TPA / INS-05 INS-05 Insurance / TPA Staff Query tracking Hospital Overview [input] {All Status} {Upload Response} ¦ Query ID ¦ Claim ID ¦ Payer ¦ Requested Document ¦ Due Date ¦ Status ¦ Action QRY-114 CLM-9918 BlueCross Health Itemized OT Consumables Dec 12, 2026 Response Drafted {Open} Showing 1–1 of 1 records {Prev} 1 {Next}

## INS-06 · Settlement
`/insurance/settlement` · insurance.manage · detail · `design/stitch/ins_06_settlement/`
Lumora North / Insurance & TPA / INS-06 INS-06 Insurance / Accountant Settlement Hospital Overview [input] {All Status} {Post Settlement} ¦ Remittance ID ¦ Payer ¦ Claims Included ¦ Settled Amount ¦ Date ¦ Action REM-704 BlueCross Health 12 Claims $38,400.00 Dec 09, 2026 {Open} Showing 1–1 of 1 records {Prev} 1 {Next}

## INV-01 · Inventory Dashboard
`/inventory/inventory-dashboard` · inventory.read · dashboard · `design/stitch/inv_01_inventory_dashboard/`
Lumora North / Inventory & Procurement / INV-01 INV-01 Inventory Manager Inventory dashboard Hospital Overview Total Catalog Items 1,284 Consumables & assets Low Stock Alerts 14 Below par level Open Requisitions 9 From wards Assets Due Service 5 Biomedical PM ¦ Item Code ¦ Item Name ¦ Category ¦ On Hand ¦ Par Level ¦ Status ITM-401 Nitrile Exam Gloves (M) Consumable 42 Boxes 150 Boxes Low Stock ITM-210 Sterile Gauze  …

## INV-02 · Item Catalogue
`/inventory/item-catalogue` · inventory.read · list · `design/stitch/inv_02_item_catalogue/`
Lumora North / Inventory & Procurement / INV-02 INV-02 Inventory Manager Item catalogue Hospital Overview [input] {All Status} {Add Item} ¦ Item Code ¦ Name ¦ Category ¦ Unit ¦ Status ¦ Action ITM-401 Nitrile Exam Gloves (M) Consumable Box of 100 Active {Open} ITM-210 Sterile Gauze 4×4 Surgical Pack of 50 Active {Open} Showing 1–2 of 2 records {Prev} 1 {Next}

## INV-03 · Stock By Location
`/inventory/stock-by-location` · inventory.read · list · `design/stitch/inv_03_stock_by_location/`
Lumora North / Inventory & Procurement / INV-03 INV-03 Inventory Manager Stock by location Hospital Overview [input] {All Status} {Transfer Stock} ¦ Store / Ward ¦ Item ¦ Qty Available ¦ Par Level ¦ Action Central Supply Nitrile Exam Gloves (M) 42 Boxes 150 Boxes {Open} Surgical Ward B Sterile Gauze 4×4 85 Packs 60 Packs {Open} Showing 1–2 of 2 records {Prev} 1 {Next}

## INV-04 · Vendors
`/inventory/vendors` · inventory.read · detail · `design/stitch/inv_04_vendors/`
Lumora North / Inventory & Procurement / INV-04 INV-04 Inventory Manager Vendors Hospital Overview [input] {All Status} {Add Vendor} ¦ Vendor ID ¦ Company ¦ Category ¦ Lead Time ¦ Status ¦ Action VND-01 MedSupply Co. General Consumables 2 Days Approved {Open} VND-02 BioMed Diagnostics Equipment & PM 5 Days Approved {Open} Showing 1–2 of 2 records {Prev} 1 {Next}

## INV-05 · Requisition
`/inventory/requisition` · inventory.read · detail · `design/stitch/inv_05_requisition/`
Lumora North / Inventory & Procurement / INV-05 INV-05 Ward / Inventory Requisition Hospital Overview [input] {All Status} {New Requisition} ¦ Req ID ¦ Requesting Unit ¦ Items ¦ Requested By ¦ Status ¦ Action REQ-812 Emergency Dept Gloves (20), Masks (15) RN T. Brooks Pending Issue {Open} Showing 1–1 of 1 records {Prev} 1 {Next}

## INV-06 · Purchase Order
`/inventory/purchase-order` · inventory.read · detail · `design/stitch/inv_06_purchase_order/`
Lumora North / Inventory & Procurement / INV-06 INV-06 Inventory Manager Purchase order Hospital Overview [input] {All Status} {Create PO} ¦ PO Number ¦ Vendor ¦ Total ¦ Expected ¦ Status ¦ Action PO-INV-304 MedSupply Co. $3,150.00 Dec 12, 2026 Ordered {Open} Showing 1–1 of 1 records {Prev} 1 {Next}

## INV-07 · Receiving
`/inventory/receiving` · inventory.read · form · `design/stitch/inv_07_receiving/`
Lumora North / Inventory & Procurement / INV-07 INV-07 Inventory Manager Receiving Hospital Overview Purchase Order * [input] Delivery Note * [input] Received Qty * [input] Target Store * [input] {Cancel} {Save Record}

## INV-08 · Transfer
`/inventory/transfer` · inventory.read · detail · `design/stitch/inv_08_transfer/`
Lumora North / Inventory & Procurement / INV-08 INV-08 Inventory Manager Transfer Hospital Overview From Store * [input] To Unit * [input] Item * [input] Quantity * [input] {Cancel} {Save Record}

## INV-09 · Stock Adjustment
`/inventory/stock-adjustment` · inventory.read · form · `design/stitch/inv_09_stock_adjustment/`
Lumora North / Inventory & Procurement / INV-09 INV-09 Inventory Manager Stock adjustment Hospital Overview Store Location * [input] Item * [input] Adjustment Type * [input] Delta * [input] {Cancel} {Save Record}

## INV-10 · Asset Maintenance
`/inventory/asset-maintenance` · inventory.read · detail · `design/stitch/inv_10_asset_maintenance/`
Lumora North / Inventory & Procurement / INV-10 INV-10 Biomedical / Inventory Asset maintenance Hospital Overview [input] {All Status} {Log Service} ¦ Asset ID ¦ Equipment ¦ Location ¦ Next PM Due ¦ Status ¦ Action AST-104 CT Scanner #2 Radiology Today · 02:00 PM In Calibration {Open} AST-208 Infusion Pump #14 Surgical Ward B (Bed 214) Today · 02:00 PM In Inspection {Open} Showing 1–2 of 2 records {Prev} 1 {Next}

## IPD-01 · Admissions Dashboard
`/ipd/admissions-dashboard` · admission.read · dashboard · `design/stitch/ipd_01_admissions_dashboard/`
Lumora North / IPD / IPD-01 IPD-01 IPD Coordinator / Nurse Admissions dashboard Hospital Overview (patient-header) Active Admissions 184 Across 5 inpatient units Available Beds 38 Ready for allocation Pending Transfers 3 Including ED Bay 4 Planned Discharges 14 Scheduled today ¦ Admission ID ¦ Patient Ref ¦ Ward / Bed ¦ Attending ¦ Status ADM-7712 PT-4115 · D. Patel Surgical B · 212B Dr. H. Okafor Admitted ADM-7709 P …

## IPD-02 · Admission Create
`/ipd/admission-create` · admission.read · form · `design/stitch/ipd_02_admission_create/`
Lumora North / IPD / IPD-02 IPD-02 IPD Coordinator Admission create Hospital Overview (patient-header) Patient Reference * [input] Admitting Physician * [input] Target Ward & Bed * [input] Admission Source * [input] {Cancel} {Save Record}

## IPD-03 · Admission Detail
`/ipd/admission-detail` · admission.read · detail · `design/stitch/ipd_03_admission_detail/`
Lumora North / IPD / IPD-03 IPD-03 IPD Coordinator / Doctor Admission detail Hospital Overview (patient-header) ADM-7712 · Dev Patel (PT-4115) Active Record Ward & Bed Surgical Ward B · Bed 212B Admitted At Dec 09, 2026 · 02:15 PM Attending Dr. H. Okafor Assigned Nurse RN M. Lopez Tracks inpatient stay, bed transfers, progress notes, and discharge readiness.

## IPD-04 · Ward Room Bed Directory
`/ipd/ward-room-bed-directory` · admission.read · list · `design/stitch/ipd_04_ward_room_bed_directory/`
Lumora North / IPD / IPD-04 IPD-04 IPD Coordinator Ward/room/bed directory Hospital Overview (patient-header) [input] {All Status} {Add Bed / Room} ¦ Ward ¦ Floor ¦ Total Beds ¦ Occupied ¦ Available ¦ Maintenance ¦ Action ICU — Critical Care Floor 3 20 17 2 1 {Open} Cardiology Telemetry Floor 4 36 30 6 0 {Open} General Medicine A Floor 2 64 52 10 2 {Open} Surgical Ward B Floor 2 48 39 7 2 {Open} Pediatrics & Maternit …

## IPD-05 · Bed Board
`/ipd/bed-board` · admission.read · queue · `design/stitch/ipd_05_bed_board/`
Lumora North / IPD / IPD-05 IPD-05 IPD Coordinator / Charge Nurse Bed board Hospital Overview (patient-header) Ward A · Bed 101 Occupied Mateo Alvarez (PT-4092) Manage Transfer / Discharge Ward A · Bed 102 Available Unassigned Manage Transfer / Discharge Ward A · Bed 103 Cleaning Housekeeping Manage Transfer / Discharge ICU · Bed 04 Emergency Elena Vance (PT-4108) Manage Transfer / Discharge

## IPD-06 · Transfer
`/ipd/transfer` · admission.read · detail · `design/stitch/ipd_06_transfer/`
Lumora North / IPD / IPD-06 IPD-06 IPD Coordinator Transfer Hospital Overview (patient-header) Admission & Patient * [input] Current Bed * [input] Destination Bed * [input] Transfer Reason * [input] {Cancel} {Save Record}

## IPD-07 · Progress Notes
`/ipd/progress-notes` · admission.read · detail · `design/stitch/ipd_07_progress_notes/`
Lumora North / IPD / IPD-07 IPD-07 Doctor Progress notes Hospital Overview (patient-header) Morning Round Note · Dr. H. Okafor Post-op day 1 recovery stable; ambulating with assistance. Today, 08:15 AM Evening Note · Dr. H. Okafor Pain controlled; vitals within baseline. Yesterday, 06:30 PM

## IPD-08 · Inpatient Billing
`/ipd/inpatient-billing` · admission.read · detail · `design/stitch/ipd_08_inpatient_billing/`
Lumora North / IPD / IPD-08 IPD-08 IPD Billing / Cashier Inpatient billing Hospital Overview (patient-header) (policy-banner) [input] {All Status} {Generate Interim Bill} ¦ Charge Date ¦ Category ¦ Description ¦ Qty ¦ Amount ¦ Action Dec 09, 2026 Bed & Nursing Surgical Ward B (Daily) 1 Day $850.00 {Open} Dec 09, 2026 OT / Procedure OR Suite 2 Usage 1 $2,400.00 {Open} Showing 1–2 of 2 records {Prev} 1 {Next}

## IPD-09 · Discharge Planning
`/ipd/discharge-planning` · admission.read · detail · `design/stitch/ipd_09_discharge_planning/`
Lumora North / IPD / IPD-09 IPD-09 IPD Coordinator / Nurse Discharge planning Hospital Overview (patient-header) [input] Final Doctor Discharge Order Signed Completed · Dr. A. Lind Completed [input] Pharmacy Take-Home Medications Handed Over Completed Completed [input] IPD Billing & Insurance Clearance In Progress Pending [input] Bed Turnover Notification Sent to EVS Pending Pending

## IPD-10 · Discharge Summary
`/ipd/discharge-summary` · admission.read · detail · `design/stitch/ipd_10_discharge_summary/`
Lumora North / IPD / IPD-10 IPD-10 Doctor Discharge summary Hospital Overview (patient-header) Discharge Summary · ADM-7709 (Roman Novak · PT-4041) Active Record Admission Date Dec 06, 2026 Discharge Date Dec 10, 2026 Discharging Physician Dr. A. Lind Follow-up Outpatient Clinic in 14 days Clinician-authored summary with multi-page PDF pagination.

## NUR-01 · Nursing Dashboard
`/nursing/nursing-dashboard` · nursing.manage · dashboard · `design/stitch/nur_01_nursing_dashboard/`
Lumora North / Nursing / NUR-01 NUR-01 Nurse Nursing dashboard Hospital Overview (patient-header) Assigned Patients 6 Surgical Ward B Medications Due 9 Next 2 hours Vitals Pending 3 09:00 AM round Handover Notes 2 Shift change ¦ Bed ¦ Patient Ref ¦ Next Task ¦ Due ¦ Status 212B PT-4115 · D. Patel 09:00 AM Vitals + Dressing Now Due 214A PT-4080 · S. Grant Oral Medication Admin 09:30 AM Scheduled

## NUR-02 · Shift Assignment
`/nursing/shift-assignment` · nursing.manage · detail · `design/stitch/nur_02_shift_assignment/`
Lumora North / Nursing / NUR-02 NUR-02 Charge Nurse Shift assignment Hospital Overview (patient-header) [input] {All Status} {Reassign Bed} ¦ Nurse ¦ Ward ¦ Assigned Beds ¦ Shift ¦ Acuity Load ¦ Action Marcus Lopez, RN ICU ICU-301, ICU-304 07:00–19:00 2 Beds {Open} Priya Nair, RN Surgical Ward B 210A–215B 07:00–19:00 6 Beds {Open} Showing 1–2 of 2 records {Prev} 1 {Next}

## NUR-03 · Patient Task List
`/nursing/patient-task-list` · nursing.manage · list · `design/stitch/nur_03_patient_task_list/`
Lumora North / Nursing / NUR-03 NUR-03 Nurse Patient task list Hospital Overview (patient-header) [input] Bed 212B · Record 09:00 AM Vitals PT-4115 · Due Now Pending [input] Bed 212B · Administer Cefazolin 1g IV Signed Order RX-8835 Pending [input] Bed 210A · Ambulation Assistance Completed 08:20 AM Completed

## NUR-04 · Vitals
`/nursing/vitals` · vitals.record · detail · `design/stitch/nur_04_vitals/`
Lumora North / Nursing / NUR-04 NUR-04 Nurse Vitals Hospital Overview (patient-header) Patient & Bed * [input] BP (mmHg) * [input] Heart Rate / SpO2 * [input] Temperature / Resp Rate * [input] {Cancel} {Save Record}

## NUR-05 · Medication Administration
`/nursing/medication-administration` · medication.administer · detail · `design/stitch/nur_05_medication_administration/`
Lumora North / Nursing / NUR-05 NUR-05 Nurse Medication administration Hospital Overview (patient-header) [input] {All Status} {Record Administration} ¦ Scheduled ¦ Medication (Signed Order) ¦ Patient / Bed ¦ Route ¦ MAR Status ¦ Action 09:00 AM Cefazolin 1g PT-4115 · 212B IV Due Now {Open} 08:00 AM Acetaminophen 500mg PT-4080 · 214A Oral Administered (RN P. Nair) {Open} Showing 1–2 of 2 records {Prev} 1 {Next}

## NUR-06 · Notes Handover
`/nursing/notes-handover` · nursing.manage · detail · `design/stitch/nur_06_notes_handover/`
Lumora North / Nursing / NUR-06 NUR-06 Nurse Notes/handover Hospital Overview (patient-header) Shift Handover * [input] Patient Ref * [input] Nursing Observation * [input] Pending Follow-ups * [input] {Cancel} {Save Record}

## NUR-07 · Care Plan
`/nursing/care-plan` · nursing.manage · detail · `design/stitch/nur_07_care_plan/`
Lumora North / Nursing / NUR-07 NUR-07 Nurse Care plan Hospital Overview (patient-header) Nursing Care Plan · PT-4115 (Bed 212B) Active Record Fall Risk Protocol Standard Mobility Plan Assisted ambulation 2× daily Diet Order Soft Diet Discharge Target Dec 12, 2026 Human-authored nursing care plan.

## OT-01 · Ot Dashboard
`/ot/ot-dashboard` · ot.manage · dashboard · `design/stitch/ot_01_ot_dashboard/`
Lumora North / Operating Theatre / OT-01 OT-01 OT Staff OT dashboard Hospital Overview (patient-header) Scheduled Surgeries 11 Today across 4 ORs In Theatre Now 2 OR-2, OR-3 In Recovery (PACU) 3 Monitored OR Turnaround 22m Avg cleaning ¦ OR Suite ¦ Time ¦ Patient Ref ¦ Lead Surgeon ¦ Status OR Suite 1 10:00 AM PT-4122 · B. O'Connor Dr. S. Morales Pre-Op Ready OR Suite 2 08:30 AM PT-4115 · D. Patel Dr. H. Okafor In Pr …

## OT-02 · Schedule
`/ot/schedule` · ot.manage · detail · `design/stitch/ot_02_schedule/`
Lumora North / Operating Theatre / OT-02 OT-02 OT Staff Schedule Hospital Overview (patient-header) [input] {All Status} {Book Theatre Slot} ¦ Time ¦ OR Suite ¦ Procedure ¦ Surgeon ¦ Anaesthetist ¦ Status ¦ Action 08:30 AM OR Suite 2 Laparoscopic Cholecystectomy Dr. H. Okafor Dr. P. Verma In Progress {Open} 10:00 AM OR Suite 1 Arthroscopic Meniscus Repair Dr. S. Morales Dr. P. Verma Pre-Op {Open} Showing 1–2 of 2 rec …

## OT-03 · Procedure Detail
`/ot/procedure-detail` · ot.manage · detail · `design/stitch/ot_03_procedure_detail/`
Lumora North / Operating Theatre / OT-03 OT-03 OT Staff Procedure detail Hospital Overview (patient-header) OT-2026-312 · OR Suite 2 Active Record Patient PT-4115 · Dev Patel Lead Surgeon Dr. H. Okafor Anaesthetist Dr. P. Verma Assigned Post-Op Bed Surgical Ward B · 212B Surgical theatre operational detail.

## OT-04 · Pre Op Checklist
`/ot/pre-op-checklist` · ot.manage · list · `design/stitch/ot_04_pre_op_checklist/`
Lumora North / Operating Theatre / OT-04 OT-04 OT Nurse Pre-op checklist Hospital Overview (patient-header) [input] Patient Identity & Consent Verified Signed · PT-4122 Completed [input] Surgical Site Marked by Surgeon Verified · Dr. S. Morales Completed [input] Anaesthesia Equipment Check Complete Verified · Dr. P. Verma Completed [input] Time-Out Sign-in Complete Pending OR Entry Pending

## OT-05 · Surgical Anaesthesia Record
`/ot/surgical-anaesthesia-record` · ot.manage · editor · `design/stitch/ot_05_surgical_anaesthesia_record/`
Lumora North / Operating Theatre / OT-05 OT-05 Surgeon / Anaesthetist Surgical/anaesthesia record Hospital Overview (patient-header) Procedure & Suite * [input] Incision / Closure Time * [input] Anaesthesia Type * [input] Surgeon Operative Note * [input] {Cancel} {Save Record}

## OT-06 · Recovery
`/ot/recovery` · ot.manage · detail · `design/stitch/ot_06_recovery/`
Lumora North / Operating Theatre / OT-06 OT-06 PACU Nurse Recovery Hospital Overview (patient-header) [input] {All Status} {Record PACU Vitals} ¦ PACU Bay ¦ Patient Ref ¦ Arrived ¦ Vitals Status ¦ Target Ward ¦ Action ¦ Action PACU-01 PT-4122 · B. O'Connor 09:40 AM Stable · Monitored Surgical Ward B Ready for Transfer {Open} Showing 1–1 of 1 records {Prev} 1 {Next}

