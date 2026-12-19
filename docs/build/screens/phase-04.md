# Screens for phase 4 (4)
Generated from the mockups; content after the header is visible text, in order. `[input]`/`[select]` = control, `{x}` = button, `¦x` = table column. Sample values are illustrative, not rules. Open the source HTML only if layout is unclear. `SCREEN_CHANGES` in the phase file overrides this text.

## ER-01 · Emergency Dashboard
`/emergency/emergency-dashboard` · queue.read · dashboard · `design/stitch/er_01_emergency_dashboard/`
Lumora North / Emergency & ICU / ER-01 ER-01 Emergency Staff Emergency dashboard Hospital Overview (patient-header) (policy-banner) Active Queue (Emergency FIFO Ahead of Routine) Emergency intake & immediate FIFO registration — No automated clinical severity scoring. 3 Emergency Active Add Walk-in / Emergency ¦ Position ¦Patient Ref ¦Queue Entry Time ¦Wait Time ¦Status ¦Action #1 PT-4108 · Elena Vance 09:05:02 AM 14m …

## ER-02 · Emergency Registration
`/emergency/emergency-registration` · er.register · form · `design/stitch/er_02_emergency_registration/`
Lumora North / Emergency & ICU / ER-02 ER-02 Emergency Staff / Front Desk Emergency registration Hospital Overview (patient-header) (policy-banner) Patient Lookup / Unknown ER Temp ID * [input] Arrival Mode * [input] Assigned ED Bay & Doctor * [input] Queue Activation * [input] Policy pending configuration: Emergency patients are inserted into the Emergency queue at creation ahead of Routine patients. {Cancel} {Save  …

## ER-04 · Emergency Queue
`/emergency/emergency-queue` · queue.read · queue · `design/stitch/er_04_emergency_queue/`
Lumora North / Emergency & ICU / ER-04 ER-04 Emergency Staff Emergency queue Hospital Overview (patient-header) (policy-banner) Active Queue (Emergency FIFO Ahead of Routine) Emergency disposition & stabilization handoff queue. 3 Emergency Active Add Walk-in / Emergency ¦ Position ¦Patient Ref ¦Queue Entry Time ¦Wait Time ¦Status ¦Action #1 PT-4108 · Elena Vance 09:05:02 AM 14m Emergency Open #2 PT-4129 · Omar Farooq …

## FD-12 · Active Queue Overview
`/front-desk/active-queue-overview` · queue.read · dashboard · `design/stitch/fd_12_active_queue_overview/`
Lumora North / Patient & Front Desk / FD-12 FD-12 Front Desk Active queue overview Hospital Overview (policy-banner) Active Queue (Emergency FIFO Ahead of Routine) Front Desk live queue monitor — Emergency arrivals enter ahead of Routine in server-recorded arrival order. 3 Emergency Active Add Walk-in / Emergency ¦ Position ¦Patient Ref ¦Queue Entry Time ¦Wait Time ¦Status ¦Action #1 PT-4108 · Elena Vance 09:05:02 AM …

