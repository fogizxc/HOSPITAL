# Complete Page Inventory

This is the master page register, not proof that pages are already designed. Each page needs its own page specification and approved Stitch artifact before implementation.

## Global and platform
AUTH-01 Sign in; AUTH-02 password reset; AUTH-03 MFA; AUTH-04 accept invitation; GLOBAL-01 organization/branch selector; GLOBAL-02 notifications; GLOBAL-03 profile/security.
SA-01 platform dashboard; SA-02 organization directory; SA-03 organization detail; SA-04 subscription/entitlement administration; SA-05 platform audit/operations.

## Organization administration
ORG-01 setup wizard; ORG-02 profile/branding; ORG-03 branch list; ORG-04 branch details/hours; ORG-05 departments/rooms/counters; ORG-06 service catalogue/pricing; ORG-07 module entitlements/settings; ORG-08 users/invitations; ORG-09 roles/permissions; ORG-10 numbering/timezone/locale; ORG-11 document templates; ORG-12 integrations; ORG-13 audit viewer; ORG-14 export/retention/backup settings.

## Patient and Front Desk
FD-01 daily dashboard; FD-02 patient search/results; FD-03 new patient registration; FD-04 patient profile; FD-05 edit contacts/demographics; FD-06 encounter/history timeline; FD-07 appointment calendar; FD-08 create appointment/walk-in; FD-09 appointment detail/edit/reschedule; FD-10 check-in/token; FD-11 doctor/department availability; FD-12 active queue overview; FD-13 consultation billing/collection; FD-14 documents/physical handover; FD-15 message delivery status; FD-16 cancellation/no-show management.

## Doctor workspace
DOC-01 doctor dashboard; DOC-02 assigned queue; DOC-03 patient pre-consultation view; DOC-04 encounter workspace; DOC-05 permitted clinical history; DOC-06 vitals/examination; DOC-07 diagnosis/notes editor; DOC-08 prescription editor; DOC-09 prescription review/sign; DOC-10 Lab order composer; DOC-11 Radiology order composer; DOC-12 follow-up/referral/certificate; DOC-13 encounter summary/close; DOC-14 signed record/amendment history.

## Pharmacy (only when enabled)
PH-01 dashboard; PH-02 incoming prescription queue; PH-03 order detail/review; PH-04 medicine catalogue; PH-05 medicine/formulation detail; PH-06 stock by location; PH-07 batch/expiry; PH-08 purchase orders; PH-09 goods receiving; PH-10 suppliers; PH-11 dispensing/fulfilment; PH-12 Pharmacy invoice/checkout; PH-13 returns/refunds; PH-14 stock transfer/adjustment; PH-15 reports.

## Finance
FIN-01 billing dashboard; FIN-02 invoice list/detail; FIN-03 invoice creation; FIN-04 payment collection; FIN-05 payment attempts/status; FIN-06 refund/credit note; FIN-07 cash shift closing; FIN-08 reconciliation; FIN-09 expenses; FIN-10 reports.

## HR and biometric attendance
HR-01 HR dashboard; HR-02 employee directory; HR-03 employee profile; HR-04 shift/roster; HR-05 attendance calendar/list; HR-06 attendance day/punch timeline; HR-07 attendance correction; HR-08 device directory; HR-09 device detail/sync health; HR-10 employee-device mapping; HR-11 unmapped/quarantined punches; HR-12 attendance policies; HR-13 leave; HR-14 payroll attendance export; HR-15 reports.

## Lab
LAB-01 dashboard; LAB-02 catalogue/packages; LAB-03 incoming orders; LAB-04 sample collection/labels; LAB-05 sample worklist/status; LAB-06 result entry; LAB-07 result review/authorization; LAB-08 report preview/delivery; LAB-09 reagents/consumables; LAB-10 reports/analytics.

## Radiology
RAD-01 dashboard; RAD-02 modality/catalogue; RAD-03 imaging schedule; RAD-04 orders; RAD-05 technician worklist; RAD-06 study/image association; RAD-07 radiologist report; RAD-08 report review/sign; RAD-09 report delivery; RAD-10 analytics.

## Later hospital modules
IPD-01 admissions dashboard; IPD-02 admission create; IPD-03 admission detail; IPD-04 ward/room/bed directory; IPD-05 bed board; IPD-06 transfer; IPD-07 progress notes; IPD-08 inpatient billing; IPD-09 discharge planning; IPD-10 discharge summary.
NUR-01 nursing dashboard; NUR-02 shift assignment; NUR-03 patient task list; NUR-04 vitals; NUR-05 medication administration; NUR-06 notes/handover; NUR-07 care plan.
ER-01 emergency dashboard; ER-02 emergency registration; ER-03 human-authored triage; ER-04 emergency queue. ICU-01 ICU dashboard; ICU-02 bed/monitoring record; ICU-03 observations.
OT-01 OT dashboard; OT-02 schedule; OT-03 procedure detail; OT-04 pre-op checklist; OT-05 surgical/anaesthesia record; OT-06 recovery.
INV-01 inventory dashboard; INV-02 item catalogue; INV-03 stock by location; INV-04 vendors; INV-05 requisition; INV-06 purchase order; INV-07 receiving; INV-08 transfer; INV-09 stock adjustment; INV-10 asset maintenance.
INS-01 payer directory; INS-02 coverage; INS-03 preauthorization; INS-04 claim submission; INS-05 query tracking; INS-06 settlement.

## Patient portal (scope requires approval)
PAT-PORTAL-01 appointment list/booking; PAT-PORTAL-02 appointment detail; PAT-PORTAL-03 documents; PAT-PORTAL-04 profile/contact/consent; PAT-PORTAL-05 payment history.

## Page definition gate
Every page must specify role/permission, route, branch scope, entry conditions, fields, data sources, actions, validations, state transitions, error/empty/loading/disabled states, audit needs, accessibility, responsive behavior, page dependencies and acceptance tests. If a page is out of release scope, mark DEFERRED rather than silently dropping it.
