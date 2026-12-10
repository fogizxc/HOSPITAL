# Phase 1 API Contract — Foundation

**Base path:** /api/v1. **Format:** JSON over HTTPS in deployed environments. Generate OpenAPI 3.1 YAML before controllers.

## Global rules
OIDC Authorization Code + PKCE is server-managed. Browser uses opaque HttpOnly Secure SameSite session cookie; state-changing cookie-auth requests need CSRF protection. Every response includes correlation/request ID. Client-supplied organizationId/branchId/role/entitlement is not authoritative. Use stable errors: UNAUTHENTICATED, FORBIDDEN, NOT_FOUND, VALIDATION_ERROR, CONFLICT, IDEMPOTENCY_CONFLICT, RATE_LIMITED, INTERNAL_ERROR. Paginate consistently. Mutations are audited; replayable operations require idempotency.

## Phase 1 endpoints
- GET /health/live; GET /health/ready.
- OIDC initiation/callback are server routes; GET /api/v1/me; POST /api/v1/auth/logout.
- GET /api/v1/memberships.
- GET/POST /api/v1/organizations; GET/PATCH /api/v1/organizations/{organizationId}.
- GET/POST /api/v1/organizations/{organizationId}/branches; GET/PATCH /api/v1/branches/{branchId}.
- GET/POST /api/v1/branches/{branchId}/departments.
- POST /api/v1/organizations/{organizationId}/invitations; POST /api/v1/invitations/accept.
- GET/POST /api/v1/roles; PATCH /api/v1/roles/{roleId}; GET /api/v1/permissions.
- Role-permission assignment and membership-role assignment operations.
- GET /api/v1/entitlements; platform-only organization grant/revoke with audit.
- GET /api/v1/audit-events with tenant/branch/time filters and permission gate.

## Response envelope
Use { data, meta: { requestId, version } }. Error envelope uses { error: { code, message, fieldErrors, requestId } }. Do not expose stack traces, SQL, secrets, tokens, clinical data or cross-tenant existence.

## Each OpenAPI operation must define
Operation ID; method/path; auth/cookie/CSRF; permission and entitlement; tenant/branch scope; path/query/header/body schema; response schemas and examples; validation and stable errors; idempotency/concurrency; state transitions; audit event; emitted events; pagination; rate limits; version/deprecation policy; automated tests.

A Phase 1 OpenAPI 3.1 baseline is committed at docs/06-api/openapi.phase1.yaml. The coding agent must review it against the domain specifications, complete any missing schemas/error cases and contract tests, then generate the frontend client. Do not maintain duplicate hand-written API interfaces.