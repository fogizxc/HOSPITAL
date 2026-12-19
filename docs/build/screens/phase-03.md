# Screens for phase 3 (12)
Generated from the mockups; content after the header is visible text, in order. `[input]`/`[select]` = control, `{x}` = button, `¦x` = table column. Sample values are illustrative, not rules. Open the source HTML only if layout is unclear. `SCREEN_CHANGES` in the phase file overrides this text.

## DOC-01 · Doctor Dashboard
`/doctor/doctor-dashboard` · encounter.manage_own · dashboard · `design/stitch/doc_01_doctor_dashboard/`
Lumora North / Doctor Workspace / DOC-01 DOC-01 Doctor (Dr. Raymond Chen) Doctor dashboard Hospital Overview (patient-header) (policy-banner) Emergency Queue (FIFO) 3 Ahead of routine queue Routine Waiting 9 Avg wait 18m Lab / Rad Results Ready 6 Awaiting clinician review Unsigned Draft Rx 2 Not routed until signed Active Consultation: PT-4092 · Mateo Alvarez Started 08:55 AM · Active consultations are never auto-ter …

## DOC-02 · Assigned Queue
`/doctor/assigned-queue` · encounter.manage_own · queue · `design/stitch/doc_02_assigned_queue/`
Lumora North / Doctor Workspace / DOC-02 DOC-02 Doctor Assigned queue Hospital Overview (patient-header) (policy-banner) Active Queue (Emergency FIFO Ahead of Routine) Doctor assigned queue — Active consultation is never auto-terminated when a new Emergency arrives. 3 Emergency Active Add Walk-in / Emergency ¦ Position ¦Patient Ref ¦Queue Entry Time ¦Wait Time ¦Status ¦Action #1 PT-4108 · Elena Vance 09:05:02 AM 14m  …

## DOC-03 · Patient Pre Consultation View
`/doctor/patient-pre-consultation-view` · encounter.manage_own · detail · `design/stitch/doc_03_patient_pre_consultation_view/`
Lumora North / Doctor Workspace / DOC-03 DOC-03 Doctor Patient pre-consultation view Hospital Overview (patient-header) PT-4092 · Mateo Alvarez (Pre-Consultation) Active Record Recorded Allergies Penicillin (Recorded) Current Medicines Atorvastatin 20mg, Lisinopril 10mg Latest Vitals BP 126/78 · HR 72 · Temp 98.4°F Visit Type Cardiology Follow-up Displays recorded patient history and vitals only. No AI clinical inter …

## DOC-04 · Encounter Workspace
`/doctor/encounter-workspace` · encounter.manage_own · editor · `design/stitch/doc_04_encounter_workspace/`
Lumora North / Doctor Workspace / DOC-04 DOC-04 Doctor Encounter workspace Hospital Overview (patient-header) (policy-banner) Active Encounter Workspace Clinician-authored documentation only · No AI diagnosis, triage, or prescription generation. In Consultation Latest Vitals BP 128/82 · HR 74 · SpO2 98% Edit Vitals Diagnosis & Clinical Notes Essential hypertension, stable on therapy. Open Notes Editor Orders & Prescr …

## DOC-05 · Permitted Clinical History
`/doctor/permitted-clinical-history` · clinical.read · report · `design/stitch/doc_05_permitted_clinical_history/`
Lumora North / Doctor Workspace / DOC-05 DOC-05 Doctor Permitted clinical history Hospital Overview (patient-header) (policy-banner) Lab Report · Lipid Panel & HbA1c Authorized by Dr. L. Gomez · View PDF Nov 14, 2026 Encounter · Internal Medicine Dr. A. Lind · Signed Record Oct 02, 2026 Radiology · Chest X-Ray Dr. V. Rao · Signed Report Aug 19, 2026

## DOC-06 · Vitals Examination
`/doctor/vitals-examination` · vitals.record · detail · `design/stitch/doc_06_vitals_examination/`
Lumora North / Doctor Workspace / DOC-06 DOC-06 Doctor Vitals/examination Hospital Overview (patient-header) Blood Pressure (mmHg) * [input] Heart Rate (bpm) * [input] Temperature (°F) * [input] Clinician Examination Findings * [input] {Cancel} {Save Record}

## DOC-07 · Diagnosis Notes Editor
`/doctor/diagnosis-notes-editor` · encounter.manage_own · editor · `design/stitch/doc_07_diagnosis_notes_editor/`
Lumora North / Doctor Workspace / DOC-07 DOC-07 Doctor Diagnosis/notes editor Hospital Overview (patient-header) Chief Complaint * [input] Doctor-Entered Diagnosis / ICD * [input] Clinical Notes * [input] Plan & Advice * [input] {Cancel} {Save Record}

## DOC-08 · Prescription Editor
`/doctor/prescription-editor` · encounter.manage_own · editor · `design/stitch/doc_08_prescription_editor/`
Lumora North / Doctor Workspace / DOC-08 DOC-08 Doctor Prescription editor Hospital Overview (patient-header) (policy-banner) Clinician Prescription Editor (Draft) Draft prescriptions are NOT routed to Pharmacy until explicitly signed. Draft · Editable Medicine * [input] Frequency * [input] Prescribed Qty * [input] {+ Add Medicine Line} {Save Draft} Review & Sign

## DOC-09 · Prescription Review Sign
`/doctor/prescription-review-sign` · prescription.sign · editor · `design/stitch/doc_09_prescription_review_sign/`
Lumora North / Doctor Workspace / DOC-09 DOC-09 Doctor Prescription review/sign Hospital Overview (patient-header) (policy-banner) Final Prescription Review & Digital Signature Once signed, this prescription becomes immutable. If Pharmacy is disabled, handover documents print/export directly for the patient. Awaiting Signature 1. Atorvastatin 20mg Tablet — 1 tab OD × 30 days (Qty: 30) 2. Lisinopril 10mg Tablet — 1 ta …

## DOC-12 · Follow Up Referral Certificate
`/doctor/follow-up-referral-certificate` · encounter.manage_own · detail · `design/stitch/doc_12_follow_up_referral_certificate/`
Lumora North / Doctor Workspace / DOC-12 DOC-12 Doctor Follow-up/referral/certificate Hospital Overview (patient-header) Follow-up Interval * [input] Internal / External Referral * [input] Medical Certificate Type * [input] Clinician Signature * [input] {Cancel} {Save Record}

## DOC-13 · Encounter Summary Close
`/doctor/encounter-summary-close` · encounter.manage_own · editor · `design/stitch/doc_13_encounter_summary_close/`
Lumora North / Doctor Workspace / DOC-13 DOC-13 Doctor Encounter summary/close Hospital Overview (patient-header) (policy-banner) Encounter Summary · PT-4092 (Mateo Alvarez) Active Record Signed Prescription RX-8840 (Signed & Immutable) Lab Orders 1 Pending (Policy pending configuration close policy) Radiology Orders None Consultation Invoice INV-CON-4411 (Separate from Pharmacy) Closing encounter while Lab/Radiology …

## DOC-14 · Signed Record Amendment History
`/doctor/signed-record-amendment-history` · encounter.manage_own · report · `design/stitch/doc_14_signed_record_amendment_history/`
Lumora North / Doctor Workspace / DOC-14 DOC-14 Doctor Signed record/amendment history Hospital Overview (patient-header) (policy-banner) [input] {All Status} {Append Addendum (Awaiting organization configuration)} ¦ Version ¦ Timestamp ¦ Author ¦ Change Type ¦ Signature Hash ¦ Action v1 (Signed) 09:24:10 AM Dr. R. Chen Initial Signed Prescription SHA256:9f82...c41a {Open} v0 (Draft) 09:21:04 AM Dr. R. Chen Draft Sav …

