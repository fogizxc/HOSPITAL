# Module Specification Completeness Matrix

## Meaning
"Documented" means a module-level Markdown scope/spec exists. It does not mean every vendor, clinical policy, field, endpoint, database migration or screen has final approval.

| Module/domain | Specification(s) | Detail level | Main unresolved work |
|---|---|---|---|
| Patient Registry | PATIENT_REGISTRY_DOMAIN_SPECIFICATION; PATIENT_AND_FRONT_DESK; PATIENT_IDENTITY_AND_CONSENT | Domain foundation | Full field policy, import, merge approval |
| Front Desk | PATIENT_AND_FRONT_DESK; OUTPATIENT_MASTER_WORKFLOW | Workflow foundation | Exact counter policies, billing triggers |
| Appointment/Scheduling | APPOINTMENT_AND_SCHEDULING_DOMAIN_SPECIFICATION; APPOINTMENT_SCHEDULING_AND_LIFECYCLE | Domain foundation | Slot policies, payment timing, resource scheduling |
| Emergency queue | APPOINTMENT_QUEUE_AND_EMERGENCY_PRIORITY; EMERGENCY_QUEUE_AND_DEPARTMENT_WORKFLOW; EMERGENCY_AND_QUEUE_BUSINESS_RULES | Specified FIFO | Alert/override policy, clinical governance |
| Doctor/Clinical | DOCTOR_AND_CLINICAL_RECORDS; DOCTOR_CONSULTATION_AND_PRESCRIPTION | Domain foundation | Specialty forms, sign-off, retention |
| Prescription | PRESCRIPTION_AND_SIGNATURE_DOMAIN_SPECIFICATION; PRESCRIPTION_TO_PHARMACY_HANDOFF | Domain foundation | Signature/legal validation, amendments after dispensing |
| Pharmacy | PHARMACY_DOMAIN_SPECIFICATION; PHARMACY_WORKFLOW; PHARMACY_AND_STOCK_RULES | Domain foundation | Payment-before-dispense, central Pharmacy, substitutions |
| Lab | LAB_DOMAIN_SPECIFICATION; DIAGNOSTICS_LAB_AND_RADIOLOGY | Scope foundation | Test catalog, equipment and report rules |
| Radiology | RADIOLOGY_DOMAIN_SPECIFICATION; DICOM_PACS_INTEGRATION | Scope foundation | Selected RIS/PACS/device contracts |
| IPD/Beds | IPD_AND_BED_MANAGEMENT | Scope foundation | Admission policies, billing/clinical dependencies |
| Emergency Department/ICU | EMERGENCY_AND_ICU | Scope foundation | Clinical triage protocol and device integration |
| Nursing | NURSING_OPERATIONS | Scope foundation | Medication workflow and governance |
| OT/Surgery | OT_AND_SURGERY | Scope foundation | Consent/checklists/clinical governance |
| Billing/Finance | BILLING_AND_FINANCE_DOMAIN_SPECIFICATION; FINANCIAL_CALCULATION_AND_RECONCILIATION_RULES | Domain foundation | Tax/accounting policy, payment timing |
| HR/Workforce | HR_EMPLOYEE_AND_WORKFORCE_DOMAIN; HR_EMPLOYEE_SHIFTS_AND_ATTENDANCE_POLICY | Domain foundation | Credential verification, payroll statutes |
| Biometric Attendance | BIOMETRIC_ATTENDANCE; ATTENDANCE_PUNCH_TO_PAYROLL_WORKFLOW; ATTENDANCE_CALCULATION_RULES; FINGERPRINT_DEVICE_INTEGRATION | Integration foundation | Hardware vendor/protocol and shift policy |
| Inventory/Procurement | INVENTORY_AND_PROCUREMENT; PHARMACY_AND_STOCK_RULES | Domain foundation | Non-Pharmacy catalog and approvals |
| Insurance/TPA | INSURANCE_AND_TPA | Scope foundation | Payer contracts/API specifics |
| Documents | DOCUMENT_MANAGEMENT_AND_RENDERING; DOCUMENT_HANDOVER_AND_PDF | Domain foundation | Renderer, exact templates, retention |
| Notifications | NOTIFICATIONS_AND_MESSAGING; WHATSAPP_AND_NOTIFICATION_INTEGRATION | Domain foundation | Provider/template/consent details |
| Platform Admin | PLATFORM_AND_TENANT_ADMINISTRATION; SUBSCRIPTIONS_AND_ENTITLEMENTS | Domain foundation | Final onboarding and support policy |
| Patient Portal | PATIENT_PORTAL_DOMAIN_SPECIFICATION | Deferred scope | Owner approval and identity proofing |
| Dental | DENTAL_MODULE_SPECIFICATION | Scope foundation | Dental chart and workflow approval |
| Physiotherapy | PHYSIOTHERAPY_MODULE_SPECIFICATION | Scope foundation | Specialty templates |
| Dialysis | DIALYSIS_MODULE_SPECIFICATION | Scope foundation | Device/vendor and clinical governance |
| Maternity | MATERNITY_AND_OBSTETRICS_MODULE | Scope foundation | Obstetric protocol and consent |
| Vaccination | VACCINATION_MODULE_SPECIFICATION | Scope foundation | Approved schedules and stock process |
| Blood Bank | BLOOD_BANK_MODULE_SPECIFICATION | Scope foundation | Regulatory and quality-system approval |
| Ambulance | AMBULANCE_MODULE_SPECIFICATION | Scope foundation | Dispatch protocol/location provider |
| Telemedicine | TELEMEDICINE_MODULE_SPECIFICATION | Scope foundation | Applicable legal and provider review |
| Dietetics | DIETETICS_AND_NUTRITION_MODULE | Scope foundation | Specialty template/consent |
| MRD | MEDICAL_RECORDS_DEPARTMENT_MODULE | Scope foundation | Release/retention rules |
| Mortuary | MORTUARY_MODULE_SPECIFICATION | Scope foundation | Identity/release legal process |

## Implementation rule
A module may enter implementation only when all blocking OPEN decisions are resolved, its domain/data/API/event/integration contract is complete, tests exist, and the owner authorizes that phase. Specialty scope documents do not authorize immediate production use.
