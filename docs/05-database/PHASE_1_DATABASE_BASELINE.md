# Phase 1 Database Baseline

**Scope:** Platform/organization foundation only. This is not the final hospital database.

## Conventions
PostgreSQL 18.x; UUID technical IDs; tenant-specific human-readable codes; UTC timestamptz; tenant-owned rows carry organization_id; branch-owned rows also carry branch_id; money is excluded from Phase 1. Append-only security/audit records do not have ordinary update/delete paths.

## Entity groups
**Platform-level:** user_identity (OIDC issuer + subject, normalized email, display name, state); module_catalogue; permission_catalogue.

**Tenant-owned:** organization (name, unique code, organization_type, status, locale, timezone, currency); branch (organization, branch_code, name, status, address/contact, optional timezone override); department (organization, branch, code/name/status); membership (organization/user/state); role (system template or tenant role); role_permission; membership_role_assignment (optional branch scope); organization_entitlement; branch_module_configuration; invitation (target email, token hash, intended role/branch, expiry/consumed); session (token hash, identity, expiry/revocation); audit_event (actor, org/branch, action, target, result, reason, correlation ID, allowlisted minimal metadata).

## Integrity
- Branch code unique within organization; department and membership references must be same-tenant.
- A branch cannot activate a module without an active organization entitlement.
- Membership unique per organization/user; user may belong to multiple organizations.
- Invitation token is high entropy, hashed, expiring and single-use; consume atomically.
- Session token is opaque and hashed at rest.
- Audit events cannot be mutated/deleted by runtime role.
- Archive/disable by state; do not cascade-delete audit or future clinical/financial history.

## RLS
Use transaction-local tenant context derived from authenticated membership; never accept client tenant ID as authoritative. Missing/empty context denies tenant rows. Runtime DB role is not owner/superuser/BYPASSRLS; migration role is distinct. Apply FORCE ROW LEVEL SECURITY where compatible. Platform-level administrative access must be explicit, narrow and audited. Prisma queries that rely on RLS context execute inside the same scoped transaction; do not set tenant state at connection/session level in pooled connections.

## Migration deliverables
Versioned SQL and Prisma schema; grants/RLS; constraints/indexes; two-org/two-branch synthetic fixtures; cross-tenant and missing-context tests; migration compatibility and rollback/forward-recovery notes; local backup/restore test.