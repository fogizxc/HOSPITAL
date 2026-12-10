# Authentication and Session Design

## Account versus membership
A user account identifies a person. OrganizationMembership grants access to a tenant. Role assignments grant actions within defined scope. Successful login alone must not expose any tenant data.

## Sign-in lifecycle
1. User authenticates using the approved login identifier and credential mechanism.
2. Server verifies account status, credential and configured MFA.
3. Create revocable session with device/session metadata and expiry.
4. Resolve active organization memberships.
5. If one valid membership, route to that context; if multiple, require an authorized organization selection.
6. Validate branch access before loading data.
7. Enforce current roles/entitlements on every API action; do not rely only on claims cached at login.

## Session controls
- Secure, HttpOnly, SameSite cookies or another reviewed token strategy.
- Short-lived access and controlled refresh/re-authentication.
- Logout and admin revocation invalidate sessions.
- Password reset uses one-time, short-lived, single-use tokens.
- MFA recovery is controlled and audited.
- Rate-limit login, reset and MFA attempts.
- Alert/lock according to approved account policy.
- Avoid revealing whether an email/phone belongs to a user.

## Privileged accounts
Require stronger authentication for platform admins, organization owners and users with finance, security, clinical-signing or device-administration privileges where feasible. Platform support access is purpose-bound, time-limited and audited.

## Identity proofing
Doctor, pharmacist, radiologist and other regulated-professional credential verification requirements must be defined by organization policy and applicable law. Do not assume a self-entered registration number is verified.

## Open decisions
Login identifier, password/SSO options, MFA policy, session duration, device/session limits, credential strength, lockout threshold, medical-professional verification and account recovery authority.
