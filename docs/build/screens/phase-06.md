# Screens for phase 6 (15)
Generated from the mockups; content after the header is visible text, in order. `[input]`/`[select]` = control, `{x}` = button, `¦x` = table column. Sample values are illustrative, not rules. Open the source HTML only if layout is unclear. `SCREEN_CHANGES` in the phase file overrides this text.

## billing · Billing
`/billing` · invoice.read · detail · `design/stitch/billing/`
Lumora North / Core Operations / Billing Billing & Claims Encounter invoices, insurance payer submissions, and daily settlement status. { Export Ledger } { Create Invoice } Billed Today $148,400 Settled / Paid $112,950 Pending Insurance $31,200 Claims On Hold $4,250 Recent Invoices & Claims ¦ Invoice ID ¦ Patient Ref ¦ Payer ¦ Amount ¦ Status INV-2026-4412 PT-4041 · R. Novak BlueCross Health $3,420.00 Paid INV-2026-4 …

## FD-13 · Consultation Billing Collection
`/front-desk/consultation-billing-collection` · payment.collect · form · `design/stitch/fd_13_consultation_billing_collection/`
Lumora North / Patient & Front Desk / FD-13 FD-13 Front Desk / Cashier Consultation billing/collection Hospital Overview (patient-header) (policy-banner) [input] {All Status} {New Consultation Receipt} ¦ Consult Invoice ¦ Patient Ref ¦ Service ¦ Amount ¦ Payment State ¦ Action ¦ Action INV-CON-4411 PT-4092 · M. Alvarez Cardiology Follow-up $75.00 Paid Print Receipt {Open} INV-CON-4413 PT-4119 · L. Chen Orthopedics Ne …

## FD-14 · Documents Physical Handover
`/front-desk/documents-physical-handover` · document.handover · detail · `design/stitch/fd_14_documents_physical_handover/`
Lumora North / Patient & Front Desk / FD-14 FD-14 Front Desk Documents/physical handover Hospital Overview (patient-header) (policy-banner) Document Print & Physical Handover Queue Supports A4 & Thermal 80mm layouts with repeating table headers for long prescriptions/invoices. Physical handover and digital delivery are tracked separately. {A4 Preview} {Thermal 80mm} ¦ Document ¦Physical Handover ¦Digital Delivery Sig …

## FD-15 · Message Delivery Status
`/front-desk/message-delivery-status` · message.send · detail · `design/stitch/fd_15_message_delivery_status/`
Lumora North / Patient & Front Desk / FD-15 FD-15 Front Desk Message delivery status Hospital Overview (policy-banner) [input] {All Status} {Retry Delivery} ¦ Message ID ¦ Patient Ref ¦ Document ¦ Channel ¦ Delivery State ¦ Action MSG-771 PT-4092 · M. Alvarez Signed Prescription + Slip WhatsApp (Awaiting organization configuration) Delivered {Open} MSG-770 PT-4119 · L. Chen Appointment Confirmation SMS / WhatsApp Fai …

## FIN-01 · Billing Dashboard
`/billing/billing-dashboard` · invoice.read · dashboard · `design/stitch/fin_01_billing_dashboard/`
Lumora North / Finance / FIN-01 FIN-01 Cashier / Accountant Billing dashboard Hospital Overview (policy-banner) Billed Today $148,400 Consult + IPD + Pharmacy Collected Today $112,950 Verified settlements Pending Insurance $31,200 Submitted claims On Hold / Disputed $4,250 Requires review ¦ Invoice ID ¦ Stream ¦ Patient Ref ¦ Amount ¦ Payment State INV-CON-4411 Consultation (Separate) PT-4092 · M. Alvarez $75.00 Paid …

## FIN-02 · Invoice List Detail
`/billing/invoice-list-detail` · invoice.read · list · `design/stitch/fin_02_invoice_list_detail/`
Lumora North / Finance / FIN-02 FIN-02 Cashier / Accountant Invoice list/detail Hospital Overview (policy-banner) [input] {All Status} {Create Invoice} ¦ Invoice ID ¦ Type ¦ Patient Ref ¦ Payer ¦ Total ¦ Status ¦ Action INV-IPD-4412 Inpatient PT-4041 · R. Novak BlueCross Health $3,420.00 Paid {Open} INV-CON-4411 Consultation PT-4092 · M. Alvarez Aetna Clinical $75.00 Paid {Open} INV-PH-9012 Pharmacy PT-4092 · M. Alva …

## FIN-03 · Invoice Creation
`/billing/invoice-creation` · invoice.read · detail · `design/stitch/fin_03_invoice_creation/`
Lumora North / Finance / FIN-03 FIN-03 Cashier / Accountant Invoice creation Hospital Overview (policy-banner) Patient Reference * [input] Invoice Stream * [input] Line Items * [input] Tax & Discount Policy * [input] {Cancel} {Save Record}

## FIN-04 · Payment Collection
`/billing/payment-collection` · payment.collect · form · `design/stitch/fin_04_payment_collection/`
Lumora North / Finance / FIN-04 FIN-04 Cashier Payment collection Hospital Overview (policy-banner) Target Invoice * [input] Payment Method * [input] Amount Tendered * [input] Receipt Delivery * [input] Payment state is independent of encounter and messaging state. A gateway redirect is not proof of payment. {Cancel} {Save Record}

## FIN-05 · Payment Attempts Status
`/billing/payment-attempts-status` · invoice.read · detail · `design/stitch/fin_05_payment_attempts_status/`
Lumora North / Finance / FIN-05 FIN-05 Cashier / Accountant Payment attempts/status Hospital Overview (policy-banner) [input] {All Status} {Re-verify Status} ¦ Attempt ID ¦ Invoice ¦ Gateway / Method ¦ Amount ¦ Gateway State ¦ Verified? ¦ Action PAY-8812 INV-CON-4411 POS Terminal #2 $75.00 Settled Verified {Open} PAY-8813 INV-PH-9012 Online Redirect (Awaiting organization configuration) $48.50 Redirected / Pending No …

## FIN-06 · Refund Credit Note
`/billing/refund-credit-note` · refund.request|refund.approve · form · `design/stitch/fin_06_refund_credit_note/`
Lumora North / Finance / FIN-06 FIN-06 Accountant Refund/credit note Hospital Overview (policy-banner) [input] {All Status} {Issue Credit Note} ¦ Credit Note ¦ Original Invoice ¦ Reason ¦ Amount ¦ Approval Status ¦ Action CN-2026-081 INV-PH-8990 Pharmacy Return RET-PH-104 $24.00 Approved {Open} Showing 1–1 of 1 records {Prev} 1 {Next}

## FIN-07 · Cash Shift Closing
`/billing/cash-shift-closing` · cash_session.manage · form · `design/stitch/fin_07_cash_shift_closing/`
Lumora North / Finance / FIN-07 FIN-07 Cashier Cash shift closing Hospital Overview Cashier Shift Closing · Counter M-1 (Morning) Active Record Opening Float $500.00 Cash Collected $1,840.00 Card / POS Batch $6,420.00 Variance $0.00 (Balanced) Requires supervisor sign-off before shift handover.

## FIN-08 · Reconciliation
`/billing/reconciliation` · reconciliation.manage · detail · `design/stitch/fin_08_reconciliation/`
Lumora North / Finance / FIN-08 FIN-08 Accountant Reconciliation Hospital Overview (policy-banner) [input] {All Status} {Run Reconciliation} ¦ Batch Date ¦ Source ¦ Expected ¦ Settled ¦ Variance ¦ Status ¦ Action Dec 09, 2026 POS Terminals (All) $42,180.00 $42,180.00 $0.00 Reconciled {Open} Dec 09, 2026 Insurance Remittances $38,900.00 $38,400.00 -$500.00 In Review {Open} Showing 1–2 of 2 records {Prev} 1 {Next}

## FIN-09 · Expenses
`/billing/expenses` · expense.manage · detail · `design/stitch/fin_09_expenses/`
Lumora North / Finance / FIN-09 FIN-09 Accountant Expenses Hospital Overview [input] {All Status} {Record Expense} ¦ Expense ID ¦ Category ¦ Vendor ¦ Amount ¦ Branch ¦ Status ¦ Action EXP-401 Medical Consumables Apex Sterile $4,920.00 North Campus Approved {Open} EXP-402 Biomedical Calibration MedTech Service $1,250.00 North Campus Paid {Open} Showing 1–2 of 2 records {Prev} 1 {Next}

## FIN-10 · Reports
`/billing/reports` · report.read · report · `design/stitch/fin_10_reports/`
Lumora North / Finance / FIN-10 FIN-10 Accountant Reports Hospital Overview (policy-banner) [input] {All Status} {Export Ledger} ¦ Financial Report ¦ Scope ¦ Period ¦ Status ¦ Action Daily Revenue by Stream Consult / Pharmacy / Lab / IPD Dec 10, 2026 Ready {Open} Tax & Discount Summary All Branches (Awaiting organization configuration) MTD Dec 2026 Ready {Open} Showing 1–2 of 2 records {Prev} 1 {Next}

## ORG-11 · Document Templates
`/settings/document-templates` · template.manage · detail · `design/stitch/org_11_document_templates/`
Lumora North / Organization Administration / ORG-11 ORG-11 Hospital Administrator Document templates Hospital Overview (policy-banner) [input] {All Status} {Edit Template} ¦ Template ID ¦ Document Type ¦ Pagination Mode ¦ Delivery Channels ¦ Last Updated ¦ Action TPL-RX Signed Prescription Auto-wrap + Repeating Header Print / PDF / Portal Dec 01, 2026 {Open} TPL-INV-CON Consultation Invoice Dynamic Row Height Print / …

