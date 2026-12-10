# Module Boundaries and Dependencies

## Purpose
Prevent modules from reading/writing each other's tables arbitrarily or accumulating hidden dependencies.

## Bounded contexts and source-of-truth ownership

| Context | Owns authoritative data | Publishes facts |
|---|---|---|
| Identity & Organization | users, memberships, branches, roles, permissions | user/branch/membership changes |
| Entitlements | plans, subscriptions, module grants and limits | entitlement changes |
| Patient Registry | patient identities, contacts, demographics, guardian links | patient registered/updated |
| Scheduling | schedules, slots and appointment booking | appointment created/assigned/cancelled |
| Queue | queue-entry episodes, queue projection, priority audit | queue position/status changes |
| Clinical | encounters, clinical notes, vitals, clinician-entered diagnoses | encounter/note signed |
| Prescription | prescriptions, items, immutable signed versions | prescription signed/amended |
| Pharmacy | pharmacy orders, dispensing, stock ledger and Pharmacy invoices | order accepted/dispensed |
| Diagnostics | Lab orders, samples, results and authorized reports | sample/result/report lifecycle |
| Radiology | imaging orders/studies/reports | study/report lifecycle |
| Billing | invoices, payment attempts, verified payments, allocations, refunds | invoice/payment/refund facts |
| Documents | rendered documents, versions and delivery artifacts | document generated/delivered |
| HR | employee, job, roster, leave and payroll input | employee/shift changes |
| Attendance | registered devices, mappings, raw punches and calculated days | punch/attendance facts |
| Inventory/Procurement | vendors, purchase orders, receipt and stock ledger for non-Pharmacy stock | purchase/stock changes |
| Hospital Operations | admission, bed, nursing, OT and ICU operational records | operational state changes |
| Notifications | message jobs, provider receipts and communication preferences | delivery results |
| Reporting | read models/materialized aggregates; not source transactions | report refresh/status |

## Dependency direction
- Clinical may reference Patient, Appointment and Organization contracts.
- Prescription references Encounter/Patient/Doctor and emits a signed fact.
- Pharmacy consumes signed prescription facts and owns its downstream state.
- Billing references billable service facts; it does not own clinical or dispense facts.
- Documents render from authorized source snapshots; they do not own source business facts.
- Attendance consumes device events and HR shift/employee references; HR does not mutate raw punch history.
- Reporting reads published data/read models and cannot become an alternate write path.

## Forbidden coupling
- Pharmacy must not update prescription tables.
- Cashier must not edit clinical notes.
- Doctor UI must not directly decrement stock.
- Appointment service must not mark an invoice paid.
- WhatsApp delivery must not mutate clinical, invoice or dispense status.
- HR correction must not overwrite raw attendance punch events.
- Platform admin must not receive clinical access simply because of platform role.
- Frontend must not directly call third-party devices or gateways with privileged credentials.

## Dependencies
An entitlement dependency graph must be defined before enabling modules. Typical technical dependencies include Identity/Organization, Patient Registry, Audit, Documents and Billing. A module may be sold separately while still relying on shared platform capabilities. Exact commercial packaging remains a product decision.

## Contracts
Cross-module interaction occurs through versioned application interfaces or events. Every contract documents owner, consumer, payload, permissions, idempotency, transaction boundary, failure handling and compatibility.
