# Tenant isolation rules (applies to everything)
Tenant = `organization`. The model has three layers; all three are required.

1. **Database layer (authoritative):** RLS forced on all tenant tables; composite FKs `(organization_id, x_id)` so a row can never point at another tenant's row.
2. **Service layer:** each request transaction sets tenant context first. Repositories never accept an `organizationId` argument from controllers; they read the context.
3. **API layer:** the guard resolves organisation from the session. If a URL contains an organisation or resource id, it must belong to the session tenant; otherwise 404.

## Checklist per endpoint (agent must tick in the PR)
- [ ] Permission declared and tested for allowed + denied role.
- [ ] Test: user of org B requests org A's id → 404, and nothing changed.
- [ ] No `organizationId`/`branchId` read from body; branch checked against the user's branch grants.
- [ ] List endpoints cannot be made to return other tenants via filters or sort fields (allowlist sort/filter columns).
- [ ] Idempotency key scoped to the user and tenant.

## Places tenants leak (check each)
- **Background jobs / outbox:** the event carries `organization_id`; the worker sets context before touching data. `claim_outbox` is the only cross-tenant read.
- **Caches and SSE:** cache keys and SSE channels include organisation and branch. Never a global cache of tenant data.
- **Files:** object key prefix `org/{organizationId}/…`; signed URL issued after a check.
- **Logs, metrics, error tracker:** tenant id is a label, data is not.
- **Search:** patient search is always inside the tenant and branch scope.
- **Unique constraints:** unique per organisation (e.g. patient number), never global, except identity (Keycloak subject).
- **Webhooks and devices:** the route carries an account/device id resolved by `SECURITY DEFINER` functions that return only the tenant id.
- **Reports and exports:** run under the same tenant context; exports signed per user.
- **Migrations and seed scripts:** run as `lumora_migrator`; never run app code as owner.
- **Tests:** always seed two tenants. A suite with one tenant proves nothing.

## Noisy neighbour
Per-tenant rate limits and quotas (storage, users, devices) from the entitlement table. Heavy reports run on a queue with a per-tenant concurrency cap. Optional later step: dedicated database for a large customer (record in DECISIONS.md; schema already supports it).

## Platform admin
Platform tables (organisations, plans, entitlements) are separate from tenant data. Platform admins act through `app.platform = true` functions that expose only operational metadata, never clinical or financial detail (SEC-05).
