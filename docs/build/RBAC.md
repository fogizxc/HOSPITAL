# Roles and permissions

Permission = `resource.action`. Guards check permissions, never role names. Roles below are seeded templates; an organisation may create custom roles from the same keys but cannot exceed what the creator holds.
A role assignment has a branch (limits it) or none (all branches). "Own" means assigned to that doctor, nurse or patient.

## Roles
`platform_admin`, `org_owner`, `hospital_admin`, `front_desk` (Receptionist), `doctor`, `nurse`, `pharmacist`, `lab_tech`, `lab_authorizer`, `radiology_tech`, `radiologist`, `cashier`, `accountant`, `hr_manager`, `attendance_admin`, `inventory_manager`, `patient` (portal only).

## Matrix (keys each role receives)
| Role | Permission keys |
|---|---|
| platform_admin | platform.org.manage, platform.entitlement.manage, platform.audit.read |
| org_owner | org.read, org.update, branch.manage, department.manage, user.invite, user.manage, role.manage, entitlement.configure, integration.manage, audit.read, export.run, report.read, service.manage, template.manage, settings.manage |
| hospital_admin | org.read, branch.manage, department.manage, user.invite, user.manage, audit.read, report.read, service.manage, template.manage, schedule.manage, ward.manage |
| front_desk | patient.read, patient.create, patient.update, appointment.read, appointment.manage, appointment.mark_emergency, checkin.manage, queue.read, schedule.read, invoice.read, invoice.create, payment.collect, document.read, document.print, document.handover, message.send, er.register, admission.request |
| doctor | patient.read, appointment.read, appointment.mark_emergency, queue.read, queue.call, schedule.read, encounter.manage_own, clinical.read, note.sign, prescription.create, prescription.sign, lab_order.create, radiology_order.create, document.read, document.print, er.triage, admission.approve, discharge.sign, ot.manage |
| nurse | patient.read, queue.read, clinical.read, vitals.record, nursing.manage, medication.administer, er.triage, admission.read |
| pharmacist | patient.read, pharmacy.read, pharmacy.dispense, pharmacy.stock, pharmacy.return, invoice.read, invoice.create, payment.collect |
| lab_tech | patient.read, lab.read, lab.collect, lab.result |
| lab_authorizer | patient.read, lab.read, lab.authorize, lab.catalogue |
| radiology_tech | patient.read, radiology.read, radiology.schedule, radiology.acquire |
| radiologist | patient.read, clinical.read, radiology.read, radiology.report, radiology.authorize |
| cashier | patient.read, invoice.read, invoice.create, payment.collect, refund.request, cash_session.manage |
| accountant | invoice.read, invoice.void, refund.approve, reconciliation.manage, expense.manage, insurance.manage, report.read, export.run |
| hr_manager | employee.manage, roster.manage, leave.approve, attendance.read, attendance.approve, attendance.export |
| attendance_admin | attendance.read, attendance.device, attendance.correct |
| inventory_manager | inventory.read, inventory.manage, procurement.approve |
| patient | portal.self |

## Rules
- Administrative roles never get `clinical.read`, `note.sign` or `prescription.sign`.
- Doctors need a VERIFIED credential before any `*.sign` permission takes effect (lab and radiology authorisers too).
- A user cannot grant a permission they do not hold, or change their own roles. `org_owner` cannot be removed if last.
- Requester and approver must differ: refunds, stock adjustments, attendance corrections, purchase orders.
- MFA required: platform_admin, org_owner, hospital_admin, accountant.
- Module keys: core, pharmacy, billing, hr, attendance, lab, radiology, ipd, nursing, emergency, icu, ot, inventory, insurance, portal, analytics.
- First platform admin: CLI `pnpm bootstrap:admin --email x` (idempotent, audited) links a Keycloak user; no HTTP endpoint can grant platform rights.
- Account link: invitation email must equal the verified OIDC email; identity is keyed by issuer + subject afterwards.
