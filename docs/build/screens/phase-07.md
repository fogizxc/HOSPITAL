# Screens for phase 7 (15)
Generated from the mockups; content after the header is visible text, in order. `[input]`/`[select]` = control, `{x}` = button, `¦x` = table column. Sample values are illustrative, not rules. Open the source HTML only if layout is unclear. `SCREEN_CHANGES` in the phase file overrides this text.

## HR-01 · Hr Dashboard
`/hr/hr-dashboard` · employee.manage · dashboard · `design/stitch/hr_01_hr_dashboard/`
Lumora North / HR & Biometric Attendance / HR-01 HR-01 HR / Attendance Admin HR dashboard Hospital Overview (policy-banner) Active Staff 342 Across 3 branches Punched In Today 198 Deduplicated across terminals Online Fingerprint Devices 11 / 12 Multi-device sync Quarantined Punches 4 Unmapped device codes ¦ Terminal ¦ Branch / Location ¦ Status ¦ Last Sync ¦ Backlog BIO-N-01 North Campus · Main Lobby Online 2m ago 0  …

## HR-02 · Employee Directory
`/hr/employee-directory` · employee.manage · list · `design/stitch/hr_02_employee_directory/`
Lumora North / HR & Biometric Attendance / HR-02 HR-02 HR Manager Employee directory Hospital Overview [input] {All Status} {Add Employee} ¦ Employee ID ¦ Name ¦ Role / Dept ¦ Primary Branch ¦ Mapped Devices ¦ Status ¦ Action EMP-101 Dr. Kavita Nair Emergency Physician North Campus 2 terminals Active {Open} EMP-108 Marcus Lopez, RN ICU Charge Nurse North Campus 3 terminals Active {Open} EMP-114 David Kim Front Desk / …

## HR-03 · Employee Profile
`/hr/employee-profile` · employee.manage · detail · `design/stitch/hr_03_employee_profile/`
Lumora North / HR & Biometric Attendance / HR-03 HR-03 HR Manager Employee profile Hospital Overview EMP-108 · Marcus Lopez, RN Active Record Department ICU — Critical Care Shift Pattern Day Shift 07:00–19:00 Authorized Devices BIO-N-01, BIO-N-02, BIO-N-04 Biometric Template Protected (Never exposed in UI) Attendance timeline merges punches from all authorized mapped terminals with automatic duplicate suppression.

## HR-04 · Shift Roster
`/hr/shift-roster` · employee.manage · detail · `design/stitch/hr_04_shift_roster/`
Lumora North / HR & Biometric Attendance / HR-04 HR-04 HR Manager Shift/roster Hospital Overview (policy-banner) [input] {All Status} {Create Shift} ¦ Shift Name ¦ Hours ¦ Grace / Break Policy ¦ Overnight / OT ¦ Assigned Staff ¦ Action Clinical Day Shift 07:00 – 19:00 Configurable (Awaiting organization configuration) Configurable (Awaiting organization configuration) 148 staff {Open} Clinical Night Shift 19:00 – 07: …

## HR-05 · Attendance Calendar List
`/hr/attendance-calendar-list` · attendance.read · list · `design/stitch/hr_05_attendance_calendar_list/`
Lumora North / HR & Biometric Attendance / HR-05 HR-05 Attendance Admin Attendance calendar/list Hospital Overview (policy-banner) [input] {All Status} {Export Attendance} ¦ Employee ¦ Date ¦ First In (Device) ¦ Last Out (Device) ¦ Hours ¦ Status ¦ Action Marcus Lopez, RN Dec 10, 2026 06:54 AM (BIO-N-02) — (On Shift) In Progress Present {Open} David Kim Dec 10, 2026 08:28 AM (BIO-N-01) — (On Shift) In Progress Presen …

## HR-06 · Attendance Day Punch Timeline
`/hr/attendance-day-punch-timeline` · attendance.read · detail · `design/stitch/hr_06_attendance_day_punch_timeline/`
Lumora North / HR & Biometric Attendance / HR-06 HR-06 Attendance Admin Attendance day/punch timeline Hospital Overview Punch In · BIO-N-02 (North ER Entrance) Mapped EMP-108 · Accepted 06:54:12 AM Duplicate Tap · BIO-N-02 (6s window) Deduplicated · Ignored 06:54:18 AM Break Out · BIO-N-04 (Cafeteria Corridor) Mapped EMP-108 · Accepted 12:30:05 PM

## HR-07 · Attendance Correction
`/hr/attendance-correction` · attendance.correct|attendance.approve · detail · `design/stitch/hr_07_attendance_correction/`
Lumora North / HR & Biometric Attendance / HR-07 HR-07 Attendance Admin Attendance correction Hospital Overview (policy-banner) [input] {All Status} {Submit Correction} ¦ Request ID ¦ Employee ¦ Date ¦ Requested Adjustment ¦ Approver Policy ¦ Status ¦ Action COR-302 Dr. A. Lind Dec 09, 2026 Missed Out Punch (17:45) Configurable (Awaiting organization configuration) Pending Approval {Open} Showing 1–1 of 1 records {Pr …

## HR-08 · Device Directory
`/hr/device-directory` · attendance.device · list · `design/stitch/hr_08_device_directory/`
Lumora North / HR & Biometric Attendance / HR-08 HR-08 Attendance Admin Device directory Hospital Overview (policy-banner) Biometric Fingerprint Terminal Directory (Multi-Device) Supports any number of terminals across branches. Duplicate punches are deduplicated; unmapped punches are quarantined; raw templates are never displayed. Quarantined Punches {Register Terminal} ¦ Device Name ¦Terminal Profile ¦Branch & Loca …

## HR-09 · Device Detail Sync Health
`/hr/device-detail-sync-health` · attendance.device · detail · `design/stitch/hr_09_device_detail_sync_health/`
Lumora North / HR & Biometric Attendance / HR-09 HR-09 Attendance Admin Device detail/sync health Hospital Overview (policy-banner) BIO-W-01 · Westside Staff Gate Terminal Active Record Vendor & Model Configurable (Awaiting organization configuration) Connectivity Mode Push / Polling / Gateway (Awaiting organization configuration) Last Sync 48 minutes ago (Offline) Pending Event Backlog 14 queued events Raw fingerpri …

## HR-10 · Employee Device Mapping
`/hr/employee-device-mapping` · attendance.device · detail · `design/stitch/hr_10_employee_device_mapping/`
Lumora North / HR & Biometric Attendance / HR-10 HR-10 Attendance Admin Employee-device mapping Hospital Overview [input] {All Status} {Map Employee to Device} ¦ Employee ¦ Device Code ¦ Terminal ¦ Branch ¦ Mapping Status ¦ Action EMP-108 · Marcus Lopez, RN DEV-0108 BIO-N-01 (Main Lobby) North Campus Mapped {Open} EMP-108 · Marcus Lopez, RN DEV-0108 BIO-N-02 (ER Entrance) North Campus Mapped {Open} EMP-114 · David Ki …

## HR-11 · Unmapped Quarantined Punches
`/hr/unmapped-quarantined-punches` · attendance.device · detail · `design/stitch/hr_11_unmapped_quarantined_punches/`
Lumora North / HR & Biometric Attendance / HR-11 HR-11 Attendance Admin Unmapped/quarantined punches Hospital Overview [input] {All Status} {Resolve All} ¦ Quarantine ID ¦ Device Code ¦ Terminal ¦ Timestamp ¦ Reason ¦ Action ¦ Action QRN-901 DEV-9942 BIO-N-02 (ER Entrance) 07:12:44 AM Unknown device employee code Map to Employee {Open} QRN-902 DEV-8810 BIO-W-01 (Westside Gate) 08:02:19 AM Unassigned badge code Map to …

## HR-12 · Attendance Policies
`/hr/attendance-policies` · employee.manage · detail · `design/stitch/hr_12_attendance_policies/`
Lumora North / HR & Biometric Attendance / HR-12 HR-12 HR Manager Attendance policies Hospital Overview (policy-banner) Deduplication Window * [input] Grace Period & Rounding * [input] Overtime & Holiday Rules * [input] Period Lock & Approver * [input] {Cancel} {Save Record}

## HR-13 · Leave
`/hr/leave` · employee.manage · detail · `design/stitch/hr_13_leave/`
Lumora North / HR & Biometric Attendance / HR-13 HR-13 HR Manager Leave Hospital Overview [input] {All Status} {Request Leave} ¦ Leave ID ¦ Employee ¦ Leave Type ¦ Dates ¦ Status ¦ Action LV-218 Dr. S. Morales Conference Leave Dec 18–19, 2026 Approved {Open} LV-219 RN A. Patel Annual Leave Dec 24–26, 2026 Pending {Open} Showing 1–2 of 2 records {Prev} 1 {Next}

## HR-14 · Payroll Attendance Export
`/hr/payroll-attendance-export` · attendance.export · detail · `design/stitch/hr_14_payroll_attendance_export/`
Lumora North / HR & Biometric Attendance / HR-14 HR-14 HR / Payroll Payroll attendance export Hospital Overview (policy-banner) Payroll Attendance Export · Dec 2026 Cycle Active Record Included Employees 342 Active Quarantined Punches 4 Unresolved (Must clear before lock) Period Lock Status Open (Awaiting organization configuration) Export Format CSV / Payroll Adapter Unmapped punches remain excluded until resolved i …

## HR-15 · Reports
`/hr/reports` · employee.manage · report · `design/stitch/hr_15_reports/`
Lumora North / HR & Biometric Attendance / HR-15 HR-15 HR Manager Reports Hospital Overview [input] {All Status} {Generate Report} ¦ Report ¦ Scope ¦ Period ¦ Action ¦ Action Multi-Device Sync & Uptime All 12 Terminals Last 7 Days Download CSV {Open} Department Attendance Summary North Campus MTD Dec 2026 Download PDF {Open} Showing 1–2 of 2 records {Prev} 1 {Next}

