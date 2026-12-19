# Screens for phase 1 (25)
Generated from the mockups; content after the header is visible text, in order. `[input]`/`[select]` = control, `{x}` = button, `¦x` = table column. Sample values are illustrative, not rules. Open the source HTML only if layout is unclear. `SCREEN_CHANGES` in the phase file overrides this text.

## AUTH-01 · Sign In
`/auth/sign-in` · public · form · `design/stitch/auth_01_sign_in/`
Lumora Healthcare AUTH-01 Secure Access Sign in Work Email * [input] Password * [input] [input] Keep session active Reset password Sign In to Lumora Protected by role-based access & tenant isolation

## AUTH-02 · Password Reset
`/auth/password-reset` · public · form · `design/stitch/auth_02_password_reset/`
Lumora Healthcare AUTH-02 Secure Access Password reset Registered Work Email * [input] A time-limited verification link will be dispatched if this account is active in your organization. {Send Reset Link} Back to Sign in Protected by role-based access & tenant isolation

## AUTH-03 · Mfa
`/auth/mfa` · public · form · `design/stitch/auth_03_mfa/`
Lumora Healthcare AUTH-03 Secure Access MFA Enter the 6-digit verification code from your authenticator app. [input] [input] [input] [input] [input] [input] {Verify & Continue} Protected by role-based access & tenant isolation

## AUTH-04 · Accept Invitation
`/auth/accept-invitation` · public · form · `design/stitch/auth_04_accept_invitation/`
Lumora Healthcare AUTH-04 Secure Access Accept invitation Invited to Lumora North Medical Group as Pharmacist (North Campus). Full Name * [input] Set Password * [input] {Accept Invitation & Activate} Protected by role-based access & tenant isolation

## administration · Administration
`/admin` · org.read · detail · `design/stitch/administration/`
Lumora North / Core Operations / Administration Administration Configure campus module visibility, staff roles, and operational permissions. { Add Staff User } Module Visibility Control which clinical modules appear in navigation for the active branch. Pharmacy Module Dispensing queue & ward stock [input] Laboratory Module Specimen tracking & reports [input] Radiology Module Imaging suites & scan queue [input] Staff  …

## GLOBAL-01 · Organization Branch Selector
`/me/organization-branch-selector` · authenticated · detail · `design/stitch/global_01_organization_branch_selector/`
Lumora North / Global & Platform / GLOBAL-01 GLOBAL-01 Multi-Branch Staff Organization/branch selector Hospital Overview (policy-banner) North Campus · Main Hospital Active Context Lumora North Medical Group · 24/7 Emergency, OPD, IPD, Pharmacy, Lab, Radiology Currently Selected Westside Outpatient Clinic Available Lumora North Medical Group · OPD & Diagnostic Collection (Pharmacy Disabled) {Switch to Branch}

## GLOBAL-02 · Notifications
`/me/notifications` · authenticated · detail · `design/stitch/global_02_notifications/`
Lumora North / Global & Platform / GLOBAL-02 GLOBAL-02 All Staff Notifications Hospital Overview (policy-banner) Operational & Clinical Notifications {Mark All Read} Emergency Queue Arrival · PT-4133 Entered Emergency queue at 09:16 AM ahead of Routine entries. 2m ago Lab Report Authorized · LAB-7741 Lipid panel verified and ready for clinician review. 14m ago Biometric Terminal Offline · BIO-W-01 Westside Staff Gate …

## GLOBAL-03 · Profile Security
`/me/profile-security` · authenticated · detail · `design/stitch/global_03_profile_security/`
Lumora North / Global & Platform / GLOBAL-03 GLOBAL-03 All Staff Profile/security Hospital Overview (policy-banner) Account Security & Active Sessions Signed-in User Dr. Sarah Jenkins · Medical Director MFA Status Verified & Enabled Change Password Manage MFA

## ORG-01 · Setup Wizard
`/settings/setup-wizard` · org.update · form · `design/stitch/org_01_setup_wizard/`
Lumora North / Organization Administration / ORG-01 ORG-01 Organization Owner Setup wizard Hospital Overview (policy-banner) Organization Onboarding Progress 1. Organization Profile & Locale Completed 2. Branches & Operating Hours Completed 3. Departments, Rooms & Counters In Progress 4. Module Entitlements Pending 5. Staff Users & Role Permissions Pending

## ORG-02 · Profile Branding
`/settings/profile-branding` · org.update · detail · `design/stitch/org_02_profile_branding/`
Lumora North / Organization Administration / ORG-02 ORG-02 Organization Owner Profile/branding Hospital Overview Organization Legal Name * [input] Display Short Name * [input] Primary Contact Email * [input] Registration / License No. * [input] {Cancel} {Save Record}

## ORG-03 · Branch List
`/settings/branch-list` · branch.manage · list · `design/stitch/org_03_branch_list/`
Lumora North / Organization Administration / ORG-03 ORG-03 Organization Owner / Admin Branch list Hospital Overview (policy-banner) [input] {All Status} {Add Branch} ¦ Branch Code ¦ Branch Name ¦ Type ¦ Departments ¦ Pharmacy Enabled ¦ Status ¦ Action BR-01 North Campus · Main Hospital Multi-specialty Hospital 14 Enabled Active {Open} BR-02 Westside Surgical Center Day Surgery & OPD 6 Disabled (Handover Only) Active  …

## ORG-04 · Branch Details Hours
`/settings/branch-details-hours` · branch.manage · detail · `design/stitch/org_04_branch_details_hours/`
Lumora North / Organization Administration / ORG-04 ORG-04 Branch Administrator Branch details/hours Hospital Overview (policy-banner) Branch Name * [input] Branch Code * [input] OPD Operating Hours * [input] Emergency Department * [input] {Cancel} {Save Record}

## ORG-05 · Departments Rooms Counters
`/settings/departments-rooms-counters` · department.manage · detail · `design/stitch/org_05_departments_rooms_counters/`
Lumora North / Organization Administration / ORG-05 ORG-05 Branch Administrator Departments/rooms/counters Hospital Overview [input] {All Status} {Add Department} ¦ Code ¦ Department / Unit ¦ Rooms / Bays ¦ Front Desk Counters ¦ Status ¦ Action DEPT-ED Emergency Department 16 Bays Counter ED-1 Active {Open} DEPT-CARD Cardiology 6 Consult Rooms Counter C-1, C-2 Active {Open} DEPT-ORTH Orthopedics 4 Consult Rooms Count …

## ORG-07 · Module Entitlements Settings
`/settings/module-entitlements-settings` · entitlement.configure · detail · `design/stitch/org_07_module_entitlements_settings/`
Lumora North / Organization Administration / ORG-07 ORG-07 Organization Owner Module entitlements/settings Hospital Overview (policy-banner) Module Entitlements & Feature Controls Disabling Pharmacy hides Pharmacy orders/invoices cleanly and routes signed prescriptions to patient handover. ¦ Module ¦State ¦Operational Behavior Core OPD & Front Desk Enabled Included in base plan Pharmacy & Dispensing Enabled Disabled  …

## ORG-08 · Users Invitations
`/settings/users-invitations` · user.invite · form · `design/stitch/org_08_users_invitations/`
Lumora North / Organization Administration / ORG-08 ORG-08 Hospital Administrator Users/invitations Hospital Overview (policy-banner) [input] {All Status} {Invite User} ¦ Staff Name ¦ Email ¦ Assigned Role ¦ Branch Scope ¦ Invite / Account Status ¦ Action Sarah Jenkins s.jenkins@lumora.org Hospital Administrator All Branches Active {Open} Dr. Kavita Nair k.nair@lumora.org Doctor (Emergency) North Campus Active {Open} …

## ORG-09 · Roles Permissions
`/settings/roles-permissions` · role.manage · detail · `design/stitch/org_09_roles_permissions/`
Lumora North / Organization Administration / ORG-09 ORG-09 Organization Owner Roles/permissions Hospital Overview (policy-banner) Role & Permission Matrix Enforces strict separation: pharmacists cannot edit signed prescriptions; destructive overrides require elevated approval. ¦ Role ¦Read Scope ¦Write Scope ¦Authorize ¦Admin/Audit Organization Admin Full Full Full Audit View Doctor Assigned Clinical Sign Rx/Notes No …

## ORG-10 · Numbering Timezone Locale
`/settings/numbering-timezone-locale` · settings.manage · detail · `design/stitch/org_10_numbering_timezone_locale/`
Lumora North / Organization Administration / ORG-10 ORG-10 Organization Owner Numbering/timezone/locale Hospital Overview (policy-banner) Patient ID Prefix * [input] Invoice Numbering Format * [input] Default Timezone * [input] Default Currency & Language * [input] {Cancel} {Save Record}

## ORG-12 · Integrations
`/settings/integrations` · integration.manage · detail · `design/stitch/org_12_integrations/`
Lumora North / Organization Administration / ORG-12 ORG-12 Hospital Administrator Integrations Hospital Overview (policy-banner) [input] {All Status} {Configure Connector} ¦ Integration ¦ Category ¦ Configuration Status ¦ Owner Decision ¦ Action Biometric Attendance Gateway HR Hardware Multi-device Ready Policy pending configuration / Policy pending configuration {Open} Payment Gateway Adapter Finance Pending Selecti …

## ORG-13 · Audit Viewer
`/settings/audit-viewer` · audit.read · report · `design/stitch/org_13_audit_viewer/`
Lumora North / Organization Administration / ORG-13 ORG-13 Organization Owner / Admin Audit viewer Hospital Overview [input] {All Status} {Export CSV} ¦ Timestamp ¦ User ¦ Branch ¦ Action ¦ Record Ref ¦ Action 09:18:11 Dr. R. Chen North Campus Signed Prescription Version v1 RX-8840 {Open} 09:05:02 Front Desk · M. Lee North Campus Created Emergency Queue Entry PT-4108 {Open} 08:52:40 Cashier · D. Kim North Campus Reco …

## ORG-14 · Export Retention Backup Settings
`/settings/export-retention-backup-settings` · export.run · detail · `design/stitch/org_14_export_retention_backup_settings/`
Lumora North / Organization Administration / ORG-14 ORG-14 Organization Owner Export/retention/backup settings Hospital Overview (policy-banner) Data Retention & Export Policy Active Record Clinical & Audit Retention Indefinite / Non-destructive (Awaiting organization configuration) Storage Region Configurable (Awaiting organization configuration) RPO / RTO Targets Pending Sign-off (Awaiting organization configuratio …

## SA-01 · Platform Dashboard
`/platform/platform-dashboard` · platform.org.manage · dashboard · `design/stitch/sa_01_platform_dashboard/`
Lumora North / Global & Platform / SA-01 SA-01 Platform Super Admin Platform dashboard Hospital Overview (policy-banner) Active Organizations 24 Isolated multi-tenant DBs Total Hospital Branches 61 Across 4 regions Expired (Read-Only Retained) 2 Historical data preserved Platform Audit Events 1,482 Last 24 hours Subscription expiry restricts write actions cleanly without deleting patient, prescription, invoice, or au …

## SA-02 · Organization Directory
`/platform/organization-directory` · platform.org.manage · list · `design/stitch/sa_02_organization_directory/`
Lumora North / Global & Platform / SA-02 SA-02 Platform Super Admin Organization directory Hospital Overview (policy-banner) [input] {All Status} {Provision Organization} ¦ Org ID ¦ Organization Name ¦ Profile Type ¦ Branches ¦ Plan ¦ Status ¦ Action ORG-101 Lumora North Medical Group Multi-branch Hospital 3 Enterprise Active {Open} ORG-102 Valley Care Polyclinic Polyclinic 1 Growth Active {Open} ORG-103 Horizon Diag …

## SA-03 · Organization Detail
`/platform/organization-detail` · platform.org.manage · detail · `design/stitch/sa_03_organization_detail/`
Lumora North / Global & Platform / SA-03 SA-03 Platform Super Admin Organization detail Hospital Overview (policy-banner) ORG-101 · Lumora North Medical Group Active Record Organization Type Multi-branch Hospital Group Primary Region US-West (Awaiting organization configuration) Active Branches 3 Branches Data Retention Retained even on expiry Subscription expiry never deletes retained patient, clinical, prescription …

## SA-04 · Subscription Entitlement Administration
`/platform/subscription-entitlement-administration` · platform.entitlement.manage · detail · `design/stitch/sa_04_subscription_entitlement_administration/`
Lumora North / Global & Platform / SA-04 SA-04 Platform Super Admin Subscription/entitlement administration Hospital Overview (policy-banner) Module Entitlements & Feature Controls Disabling Pharmacy hides Pharmacy orders/invoices cleanly and routes signed prescriptions to patient handover. ¦ Module ¦State ¦Operational Behavior Core OPD & Front Desk Enabled Included in base plan Pharmacy & Dispensing Enabled Disabled …

## SA-05 · Platform Audit Operations
`/platform/platform-audit-operations` · platform.audit.read · detail · `design/stitch/sa_05_platform_audit_operations/`
Lumora North / Global & Platform / SA-05 SA-05 Platform Super Admin Platform audit/operations Hospital Overview (policy-banner) [input] {All Status} {Export Audit Log} ¦ Timestamp ¦ Actor ¦ Tenant ¦ Event ¦ Outcome ¦ Action 09:12:04 UTC superadmin@lumora.io ORG-101 Enabled Radiology Module Recorded {Open} 08:45:19 UTC superadmin@lumora.io ORG-104 Subscription Grace Notice Pending Policy pending configuration {Open} 0 …

