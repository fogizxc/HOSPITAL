# Screens for phase 2 (17)
Generated from the mockups; content after the header is visible text, in order. `[input]`/`[select]` = control, `{x}` = button, `¦x` = table column. Sample values are illustrative, not rules. Open the source HTML only if layout is unclear. `SCREEN_CHANGES` in the phase file overrides this text.

## appointments · Appointments
`/appointments` · appointment.read · detail · `design/stitch/appointments/`
Lumora North / Core Operations / Appointments Appointments Manage outpatient consultation slots, arrivals, and department queues. Thu, Dec 10, 2026 { Schedule Appointment } Scheduled Today 142 Checked In / Waiting 28 Completed 86 Cancelled / No-Show 6 {All (142)} {Waiting (28)} {In Consultation (22)} {Completed (86)} [select] ¦ Time Slot ¦ Patient Ref ¦ Physician ¦ Department ¦ Visit Type ¦ Status ¦ Action 09:15 AM P …

## doctor_schedules · Doctor Schedules
`/schedules` · schedule.read · detail · `design/stitch/doctor_schedules/`
Lumora North / Core Operations / Doctor Schedules Doctor Schedules Active shift rosters, clinic room assignments, and consultation slot availability. [select] { Manage Roster } Physicians On Duty 48 In Consultation / OR 22 Open Walk-in Slots 14 On-Call Backup 8 Active Day Shift Roster [select] ¦ Physician ¦ Department ¦ Assigned Location ¦ Shift Hours ¦ Slot Load ¦ Availability Dr.Kavita Nair Emergency Dept ED Bays 1 …

## hospital_overview_dashboard · Hospital Overview Dashboard
`/overview` · report.read|queue.read · dashboard · `design/stitch/hospital_overview_dashboard/`
Lumora North / Core Operations / Hospital Overview Good morning, Sarah Here is your hospital's operational overview for today. Thu, Dec 10, 2026 { Export Shift Brief } Active Admissions Inpatient across 6 units 184 +6 vs yesterday Available Beds Of 228 staffed beds 38 16.7% open Emergency Intake Active ED bays · 3 awaiting bed 14 Priority Queue Pending Lab Reports 18 stat · 11 routine panels 29 34m avg TAT Ward & Bed …

## patient_records · Patient Records
`/patients` · patient.read · editor · `design/stitch/patient_records/`
Lumora North / Core Operations / Patient Records Patient Records Centralized operational directory for registered inpatient and outpatient records. { Export Directory } { Register Patient } Total Registered 14,820 Active Inpatient 184 Outpatient Today 142 Pending Discharge 19 [input] [select] [select] ¦ MRN / Patient ¦ Unit / Bed ¦ Attending ¦ Status ¦ Action PT-4108 · Elena Vance ED Bay 4 Dr. K. Nair Emergency {Insp …

## FD-01 · Daily Dashboard
`/front-desk/daily-dashboard` · patient.read · dashboard · `design/stitch/fd_01_daily_dashboard/`
Lumora North / Patient & Front Desk / FD-01 FD-01 Front Desk Daily dashboard Hospital Overview (policy-banner) Scheduled Today 142 Across 6 departments Checked In 31 28 Routine · 3 Emergency Pending Handover 12 Slips & receipts ready Walk-ins Logged 18 Today ¦ Queue # ¦ Patient Ref ¦ Doctor / Dept ¦ Type ¦ Status #1 (ER) PT-4108 · Elena Vance Dr. K. Nair · Emergency Emergency (FIFO) Emergency #2 (ER) PT-4129 · Omar F …

## FD-02 · Patient Search Results
`/front-desk/patient-search-results` · patient.read · detail · `design/stitch/fd_02_patient_search_results/`
Lumora North / Patient & Front Desk / FD-02 FD-02 Front Desk Patient search/results Hospital Overview [input] {All Status} {New Registration} ¦ Tenant Patient ID ¦ Full Name ¦ DOB ¦ Phone (Contact Only) ¦ Last Branch Visit ¦ Action ¦ Action PT-4108 Elena Vance 1978-05-14 +1 (555) 234-8910 Today · ED Bay 4 Open Profile {Open} PT-4092 Mateo Alvarez 1984-11-02 +1 (555) 398-4412 Today · Cardiology Open Profile {Open} PT- …

## FD-03 · New Patient Registration
`/front-desk/new-patient-registration` · patient.create · form · `design/stitch/fd_03_new_patient_registration/`
Lumora North / Patient & Front Desk / FD-03 FD-03 Front Desk New patient registration Hospital Overview (policy-banner) Full Legal Name * [input] Date of Birth * [input] Primary Phone (Contact Only) * [input] Guardian / Consent Status (Awaiting organization configuration) * [input] Generates a unique organization-specific Patient ID upon submission. No automatic cross-tenant merging. {Cancel} {Save Record}

## FD-04 · Patient Profile
`/front-desk/patient-profile` · patient.read · detail · `design/stitch/fd_04_patient_profile/`
Lumora North / Patient & Front Desk / FD-04 FD-04 Front Desk Patient profile Hospital Overview (patient-header) (policy-banner) PT-4092 · Mateo Alvarez Active Record Tenant Patient ID PT-4092 (North Medical Group) Date of Birth Nov 02, 1984 Contact Phone +1 (555) 398-4412 Communication Consent Configurable (Awaiting organization configuration) Front Desk views demographic, appointment, billing, and document handover  …

## FD-05 · Edit Contacts Demographics
`/front-desk/edit-contacts-demographics` · patient.update · form · `design/stitch/fd_05_edit_contacts_demographics/`
Lumora North / Patient & Front Desk / FD-05 FD-05 Front Desk Edit contacts/demographics Hospital Overview (patient-header) (policy-banner) Primary Contact Phone * [input] Residential Address * [input] Emergency Contact Name * [input] Emergency Contact Phone * [input] {Cancel} {Save Record}

## FD-06 · Encounter History Timeline
`/front-desk/encounter-history-timeline` · patient.read · report · `design/stitch/fd_06_encounter_history_timeline/`
Lumora North / Patient & Front Desk / FD-06 FD-06 Front Desk Encounter/history timeline Hospital Overview (patient-header) Outpatient Consultation · Cardiology Dr. R. Chen · In Consultation Today, 09:15 AM Lab Specimen Collection · Hematology Completed · Report Delivered Nov 14, 2026 Outpatient Consultation · Internal Medicine Dr. A. Lind · Discharged Oct 02, 2026

## FD-07 · Appointment Calendar
`/front-desk/appointment-calendar` · appointment.read · detail · `design/stitch/fd_07_appointment_calendar/`
Lumora North / Patient & Front Desk / FD-07 FD-07 Front Desk Appointment calendar Hospital Overview (policy-banner) [input] {All Status} {Create Appointment} ¦ Time ¦ Dr. R. Chen (Cardiology) ¦ Dr. S. Morales (Ortho) ¦ Dr. A. Lind (Internal Med) ¦ Action 09:00 AM PT-4081 · Booked PT-4085 · Completed PT-4041 · Discharged {Open} 09:30 AM PT-4092 · In Consult PT-4119 · Waiting Open Slot {Open} 10:00 AM PT-4120 · Confirm …

## FD-08 · Create Appointment Walk In
`/front-desk/create-appointment-walk-in` · appointment.manage · form · `design/stitch/fd_08_create_appointment_walk_in/`
Lumora North / Patient & Front Desk / FD-08 FD-08 Front Desk Create appointment/walk-in Hospital Overview (policy-banner) Patient Lookup (Org ID / Name) * [input] Branch & Department * [input] Doctor & Visit Type * [input] Priority Designation * [input] Emergency designation inserts immediately into the Doctor's Emergency FIFO queue by server-recorded timestamp. {Cancel} {Save Record}

## FD-09 · Appointment Detail Edit Reschedule
`/front-desk/appointment-detail-edit-reschedule` · appointment.manage · form · `design/stitch/fd_09_appointment_detail_edit_reschedule/`
Lumora North / Patient & Front Desk / FD-09 FD-09 Front Desk Appointment detail/edit/reschedule Hospital Overview (patient-header) (policy-banner) APT-2026-9914 · PT-4119 (Linnea Chen) Active Record Assigned Doctor Dr. S. Morales · Orthopedics Scheduled Slot Thu, Dec 10 · 09:45 AM Queue Priority Routine Fee Collection Point Configurable (Awaiting organization configuration) Rescheduling updates the assigned doctor's  …

## FD-10 · Check In Token
`/front-desk/check-in-token` · checkin.manage · detail · `design/stitch/fd_10_check_in_token/`
Lumora North / Patient & Front Desk / FD-10 FD-10 Front Desk Check-in/token Hospital Overview (patient-header) (policy-banner) Check-in & Queue Token Issuance Active Record Patient PT-4119 · Linnea Chen Assigned Token ORT-014 Queue Entry Time 09:38:12 AM (Server) Check-in Status Routine Queue Active Routine queue entry activates on patient check-in. Emergency appointments activate at creation.

## FD-11 · Doctor Department Availability
`/front-desk/doctor-department-availability` · schedule.read · detail · `design/stitch/fd_11_doctor_department_availability/`
Lumora North / Patient & Front Desk / FD-11 FD-11 Front Desk Doctor/department availability Hospital Overview [input] {All Status} {Book Next Slot} ¦ Doctor ¦ Department ¦ Room ¦ Shift ¦ Next Open Slot ¦ Emergency Queue ¦ Action Dr. R. Chen Cardiology Clinic 4B 08:00–17:00 11:15 AM 0 waiting {Open} Dr. S. Morales Orthopedics Clinic 2A 09:00–18:00 10:15 AM 0 waiting {Open} Dr. K. Nair Emergency Dept ED Bays 1–6 07:00– …

## FD-16 · Cancellation No Show Management
`/front-desk/cancellation-no-show-management` · appointment.manage · detail · `design/stitch/fd_16_cancellation_no_show_management/`
Lumora North / Patient & Front Desk / FD-16 FD-16 Front Desk Cancellation/no-show management Hospital Overview (policy-banner) [input] {All Status} {Log No-Show} ¦ Appointment ID ¦ Patient Ref ¦ Doctor ¦ Original Slot ¦ Reason ¦ Refund / Credit ¦ Action APT-9890 PT-3912 · G. Diaz Dr. A. Lind 08:30 AM No-Show (30m) Policy Pending (Awaiting organization configuration) {Open} APT-9902 PT-4019 · P. Wu Dr. R. Chen 10:30 A …

## ORG-06 · Service Catalogue Pricing
`/settings/service-catalogue-pricing` · service.manage · list · `design/stitch/org_06_service_catalogue_pricing/`
Lumora North / Organization Administration / ORG-06 ORG-06 Hospital Administrator Service catalogue/pricing Hospital Overview (policy-banner) [input] {All Status} {Add Service Item} ¦ Service Code ¦ Service Name ¦ Category ¦ Base Fee ¦ Tax Rule ¦ Status ¦ Action SRV-101 Specialist Consultation (New) Consultation $120.00 Configurable (Awaiting organization configuration) Active {Open} SRV-102 Specialist Consultation ( …

