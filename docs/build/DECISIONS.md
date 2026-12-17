# Decisions

This file settles every open item. **OWNER** = chosen by the owner on 16 Dec 2026. **DEFAULT** = proposed by the architect; it takes effect when the owner merges this file, and can be changed by editing the row before that phase starts. **REVIEW** = build as written, but a qualified professional must confirm before real use.

## Owner choices
| Topic | Decision |
|---|---|
| Release scope (OPEN-022) | OWNER: all 178 screens, built in 11 phases |
| Login | OWNER: Keycloak. The app never sees passwords; password reset and MFA happen in Keycloak |
| Payments (OPEN-017) | OWNER: Razorpay and Cashfree, plus cash and other manual methods |
| Consultation fee timing (OPEN-001) | OWNER: each organisation chooses `at_booking`, `at_check_in` or `after_consultation` |

## Everything else
| Item | Decision | Status |
|---|---|---|
| Gateway accounts | Each organisation connects its own merchant account; money never passes through Lumora. It may enable either or both gateways and pick a default | DEFAULT |
| OPEN-002 checkout | One payment may cover several invoices; invoices stay separate | DEFAULT |
| OPEN-003 dispense before payment | Setting; default: payment required before handover | DEFAULT |
| Partial payments | Setting per invoice type; on for IPD deposits and balances, off otherwise; cash may be partial if enabled | DEFAULT |
| Refunds | Requested by one user, approved by another; returned by the original method, cash if paid in cash | DEFAULT |
| OPEN-018 tax and numbering | GST fields; rate per service item, default 0; invoice number `SERIES/YYZZ/000001` per series per April–March year, at most 16 characters; corrections by credit note | REVIEW (accountant) |
| OPEN-004 who marks Emergency | doctor, front_desk; reason required | DEFAULT |
| OPEN-005 queue override | None. Strict FIFO | DEFAULT |
| OPEN-006/007 emergency alert | Persistent alert to the doctor until acknowledged; never interrupts a consultation | DEFAULT |
| OPEN-008 routine order | FIFO by check-in time, then entry ID | DEFAULT |
| OPEN-009 walk-in | Appointment with source `walk_in`, checked in at creation | DEFAULT |
| Slots | Doctor weekly schedule with slot length; one patient per slot; overbooking needs `schedule.manage` and a reason | DEFAULT |
| OPEN-010 pending diagnostics | Encounter may close; orders continue | DEFAULT |
| OPEN-011 pharmacy model | One destination per branch; a destination may serve several branches only if mapped | DEFAULT |
| OPEN-012 prescription intent | Doctor chooses `in_house` or `external` before signing; default in-house where configured | DEFAULT |
| OPEN-013/014 fingerprint devices | Vendor-neutral push API plus CSV import and a simulator. A real vendor adapter is added when the model is bought | REVIEW (hardware) |
| OPEN-015/016 attendance | Shift settings for grace, break, overnight; no overtime pay calculation; corrections need a second approver; monthly lock | DEFAULT |
| OPEN-019 messaging | Adapters: WhatsApp Cloud API, SMTP email, SMS provider interface; all off until configured | REVIEW (templates, DLT, consent) |
| OPEN-020 entitlements | Organisation grant is the upper limit; branch may switch a granted module off | DEFAULT |
| OPEN-021 subscriptions | Platform admin grants modules manually with validity dates; after expiry 14 days grace, then read-only. No automated SaaS billing | DEFAULT |
| OPEN-023 locale | en-IN, INR, Asia/Kolkata; stored UTC. Ignore `$` and US values in mockups | DEFAULT |
| OPEN-024 hosting | AWS Mumbai: containers, managed PostgreSQL, S3; code stays provider-neutral | DEFAULT |
| OPEN-025 targets | 99.5% monthly, API p95 under 500 ms, RPO 15 min, RTO 4 h | DEFAULT |
| OPEN-026 consent | Explicit per channel and purpose; guardian required for minors | REVIEW (legal) |
| OPEN-027 retention | Never auto-delete clinical, financial or audit data; amendments only | REVIEW (legal) |
| OPEN-028 portal login | Separate Keycloak realm; staff sends a one-time link that binds the account to a patient record; view records, request appointments, pay invoices | DEFAULT |
| OPEN-029 credentials | Manual verification by org_owner or hospital_admin before signing is allowed | DEFAULT |
| OPEN-030 0.5% pricing | Not built | DEFAULT |
| Emergency override (DEC-009) | Not built | DEFAULT |
| Lab critical values | Authoriser flags manually; no automatic thresholds | DEFAULT |
| Payroll | Export of approved attendance only; no salary or statutory calculation | DEFAULT |
| PACS | Store study reference and upload report attachments; DICOM adapter only after a PACS is chosen | REVIEW |
| Not in scope | Dental, dialysis, physiotherapy, maternity, vaccination, blood bank, ambulance, telemedicine, dietetics, mortuary, MRD: no screens exist; do not build | DEFAULT |

## Change log
Add: date, item, old, new, who approved.
