# Authentication and Organization Administration

## Authentication
Sign-in identifies a user account. It does not by itself grant access to a tenant. After authentication, the user selects or enters an organization context only from memberships they are authorized to use.

## Account lifecycle
Invite → invited → activated → active → locked/suspended/deactivated. Password reset and MFA recovery are auditable. Revoking membership must revoke active sessions/tokens for that tenant according to policy.

## Single login model
A common sign-in page may serve platform admins, organization owners, staff and doctors. After authentication, the platform resolves authorized memberships and routes to the appropriate workspace. Do not use a predictable organization code as proof of authorization.

## Organization onboarding
Create organization → verify owner/contact → select profile → create first branch → configure timezone/locale/currency → configure services/doctors/schedules → choose modules → invite users/assign roles → configure document identity → configure integrations → UAT checklist → activate.

## Branch administration
Branch details, working hours/holidays, departments, rooms/counters, doctor schedules, service catalogue, local Pharmacy/Lab/Radiology destination, attendance-device location and print settings are branch-aware.

## Super Admin boundaries
Platform support may manage tenant lifecycle, subscription and technical health. Clinical record access is not granted by default. Support access to sensitive data must be exceptional, purpose-bound, time-limited, audited and legally reviewed.

## User/role changes
Use invitations, role assignment and effective dates. Role changes are audited and should invalidate stale permissions/cached access. Do not permit a user to grant themselves higher privileges.

## Open decisions
Unique login ID format, email/phone login, MFA, owner verification, credential requirements for doctors/pharmacists, account recovery and break-glass support access.
