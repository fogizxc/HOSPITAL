# Phase 1 Build Brief — Platform Foundation

**Authorization:** Begin Phase 1 immediately.  
**Target:** reproducible local development + CI-verified foundation; not production deployment.

## Goal
A user authenticates through local OIDC, creates an organization and branch, receives tenant-scoped membership and role, sees only permitted navigation/actions, and produces an auditable administrative event. Cross-tenant access must be denied at API and database/RLS layers.

## Phase 1 backend modules
health; identity; organizations; branches; departments; memberships; authorization; entitlements; audit; configuration.

## Phase 1 frontend pages
Use PAGE_IMPLEMENTATION_MAP.md for phase assignment. The exact 178-row CSV route/role/entitlement map and static Stitch HTML ZIP are inside the downloadable coding-agent start pack; place them at docs/05-ui-stitch/PAGE_IMPLEMENTATION_MAP.csv and design/exports/lumora_healthcare_stitch_screens.zip before P1-T12. The backend and infrastructure tasks can proceed before those binary assets are committed.

AUTH-01–04; GLOBAL-01–03; SA-01–05; ORG-01–05; ORG-07–10; ORG-12–14; core Administration. ORG-06 service catalogue/pricing and ORG-11 document templates are deferred to later phases. Hospital Overview core screen may serve as a neutral landing view only; do not fabricate hospital metrics.

## Data baseline
Implement user_identity, organization, branch, department, membership, role, permission, role_permission, membership_role_assignment, module_catalogue, organization_entitlement, branch_module_configuration, invitation, session and audit_event. Use UUIDs, UTC timestamptz, normalized unique codes/emails, foreign keys, composite tenant-aware constraints and audited state changes. Do not use phone as identity.

Use separate migration/runtime DB roles. Tenant RLS must deny rows when tenant context is missing. Resolve tenant context from authenticated membership and set it transaction-locally. Test with the actual runtime DB role, which must not be table owner, superuser or BYPASSRLS. Prisma operations use scoped transactions, never pooled connection session state.

## APIs to implement
- GET /health/live and /health/ready.
- OIDC server routes for initiation/callback; GET /api/v1/me; POST /api/v1/auth/logout.
- GET /api/v1/memberships.
- GET/POST /api/v1/organizations; GET/PATCH /api/v1/organizations/{organizationId}.
- GET/POST /api/v1/organizations/{organizationId}/branches; GET/PATCH /api/v1/branches/{branchId}.
- GET/POST /api/v1/branches/{branchId}/departments.
- POST /api/v1/organizations/{organizationId}/invitations; POST /api/v1/invitations/accept.
- GET/POST /api/v1/roles; PATCH /api/v1/roles/{roleId}; GET /api/v1/permissions.
- Role-permission and membership-role assignment operations.
- GET /api/v1/entitlements; privileged organization grant/revoke endpoints.
- GET /api/v1/audit-events.

Review and complete the committed docs/06-api/openapi.phase1.yaml against docs/06-api/PHASE_1_API_CONTRACT.md and domain specs. Add contract validation and generated client types before implementing controllers. Do not create undocumented endpoints.

## Security acceptance criteria
- OIDC state, nonce, issuer, audience and PKCE validation.
- Secure/HttpOnly/SameSite cookie, CSRF protection, session rotation and revocation.
- No bearer token in localStorage/sessionStorage.
- Every endpoint checks membership, branch, permission and entitlement; request-body tenant ID is never trusted.
- Platform Super Admin is a distinct platform permission.
- Invitations are high entropy, hashed at rest, expiring, single-use and consumed atomically.
- Audit log excludes tokens, secrets, raw request bodies and unnecessary clinical data.
- Tenant isolation covers joins, nested resources, exports, workers, webhooks, files and SSE as added.

## Acceptance IDs

| ID | Required evidence |
|---|---|
| P1-001 | Clean-machine install and local startup instructions pass. |
| P1-002 | CI passes lint, format, typecheck, tests and builds. |
| P1-003 | OIDC login/callback/logout passes API + Playwright tests. |
| P1-004 | Synthetic owner creates organization and first branch. |
| P1-005 | Membership/role/permission gates pass allowed and denied tests. |
| P1-006 | Cross-tenant access denied at API and RLS layers. |
| P1-007 | Branch cannot enable a module absent an active org entitlement. |
| P1-008 | Admin/security audit events persist append-only. |
| P1-009 | Phase 1 pages map to exact Stitch IDs and have loading/empty/error/restricted states. |
| P1-010 | No secrets/real data; environment and recovery docs complete. |
| P1-011 | Migration upgrade and local backup/restore test pass. |
| P1-012 | Owner reviews synthetic demo and explicitly accepts Phase 1. |

## Demo flow
Start services; sign in as platform admin; create Clinic org + branch; invite owner; accept; assign branch-scoped role; show role-scoped nav; deny protected action to unauthorized user; show entitlement cap; inspect audit events; attempt cross-tenant access from second org; show CI and tests.

## Out of scope
No patient operations, appointments, clinical records, queues, Emergency, prescription, Pharmacy, finance, payment, messaging, biometric, diagnostics, IPD or patient portal implementation. Those require later phases.

## Closeout
Update schema/API contracts, specification index, traceability and decision register where required. Record remaining Phase 2 decisions and stop. Owner acceptance is mandatory before Phase 2.