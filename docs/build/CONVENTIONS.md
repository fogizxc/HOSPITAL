# Conventions

## API
- JSON, camelCase. IDs are UUIDs. Times are RFC 3339 UTC. Money is integer minor units (`amountMinor`) plus `currency`.
- Success: `{ "data": ..., "meta": { "requestId", "version": 1, "nextCursor"? } }`.
- Error (the only shape): `{ "error": { "code", "message", "requestId", "fieldErrors"?: [{field,code,message}] } }`.
- Codes: UNAUTHENTICATED 401, FORBIDDEN 403, MODULE_NOT_ENTITLED 403, NOT_FOUND 404 (also other tenants' records), VALIDATION_ERROR 400, CONFLICT 409 (state, version, slot), IDEMPOTENCY_CONFLICT 409, RATE_LIMITED 429, PROVIDER_UNAVAILABLE 502, INTERNAL_ERROR 500.
- Lists: `?cursor=&limit=` (default 25, max 100), stable sort, filters as query parameters.
- Updates: responses carry `version`; `PATCH` sends `If-Match: "<version>"`; mismatch → 409.
- State changes are commands (`POST /x/{id}/sign`), never `PATCH status`.
- Creates and money/stock/clinical commands require `Idempotency-Key`; store key, request hash and response for 24 h; same key with other body → IDEMPOTENCY_CONFLICT.
- Organisation comes from the session context (`PUT /me/context`). A path `organizationId` must equal it, except for platform admins on platform routes.

## Database
- `snake_case`, singular table names, `uuid` keys, `timestamptz`, money `bigint` minor units, quantities `numeric(12,3)`.
- Every tenant table: `organization_id`, `UNIQUE (organization_id, id)`, and composite foreign keys `(organization_id, x_id)`. The project name for tenant scope is `organization_id` (there is no `hospital_id`).
- Branch-owned rows also carry `branch_id`.
- Human numbers (patient, invoice, token) come from `number_sequence`, incremented with `UPDATE ... RETURNING` inside the creating transaction.
- Mutable rows have `version` (optimistic lock). Append-only tables get no UPDATE/DELETE grant.
- No cascade deletes. Retire by status.

## Row-level security
- Roles: `lumora_migrator` owns objects; `lumora_app` is used by API and worker: not owner, no superuser, no BYPASSRLS.
- Each transaction runs `set_config('app.org_id', ..., true)`, `set_config('app.user_id', ..., true)`. Missing setting → no rows.
- Platform admin routes also set `app.platform = 'on'`; it opens only organisation, membership, entitlement, subscription and audit tables, never patient, clinical, finance or HR tables.
- Cases that start without a tenant (accept invitation, payment webhook, device ingest) call the `SECURITY DEFINER` functions in `schema/01_foundation.sql`, which return only the tenant ID; then continue normally.
- The worker reads `outbox_event` through `claim_outbox()` and then sets the event's tenant.

## Sessions and limits
Staff: idle 30 min, absolute 12 h. Portal: idle 15 min, absolute 2 h. Rotate on login and privilege change; revoke on role removal or suspension. Rate limits per minute: login 10 per IP, invite accept 5 per IP, general 300 per user, webhooks 600 per provider account.

## Files
Allowed: PDF, JPEG, PNG; DICOM only through the PACS adapter. Max 15 MB per file, 10 per record. Check magic bytes, scan (ClamAV), random object key, store SHA-256. Flow: `POST /files` (get upload URL) → upload → `POST /files/{id}/complete` (verify and scan) → link. Unscanned files cannot be downloaded.

## Testing (required per slice)
1. Unit tests for every state transition, allowed and refused.
2. API test: success, validation error, missing permission, disabled module.
3. Isolation test: organisation B gets 404 / zero rows for A's record, through API and directly in SQL as `lumora_app`.
4. Concurrency test for anything that books, numbers, ranks, deducts stock or takes money.
5. One Playwright path per user workflow.
