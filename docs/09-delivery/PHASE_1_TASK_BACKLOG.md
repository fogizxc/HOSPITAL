# Phase 1 Task Backlog

Only Phase 1 is authorized. Keep each item independently reviewable.

| Order | ID | Deliverable |
|---:|---|---|
| 1 | P1-T01 | Inspect repository; bootstrap pnpm monorepo; preserve all docs. |
| 2 | P1-T02 | Pin Node/pnpm; workspace packages; lint/format/typecheck/build scripts. |
| 3 | P1-T03 | Docker Compose PostgreSQL 18 + local OIDC provider + safe .env.example. |
| 4 | P1-T04 | CI with frozen install, lint, typecheck, unit/integration tests, migrations and builds. |
| 5 | P1-T05 | Phase 1 OpenAPI 3.1 contract and generated TypeScript client. |
| 6 | P1-T06 | Prisma schema, SQL migrations, DB roles, grants and RLS. |
| 7 | P1-T07 | Two-organization/two-branch synthetic fixture and security helpers. |
| 8 | P1-T08 | OIDC callback, session rotation/revocation, CSRF and /me. |
| 9 | P1-T09 | Tenant/branch context, RBAC and entitlement policy engine. |
| 10 | P1-T10 | Organization/branch/department/membership/invitation APIs. |
| 11 | P1-T11 | Permission assignments, module entitlements and append-only audit. |
| 12 | P1-T12 | Shared Lumora tokens, authenticated shell and Phase 1 pages. |
| 13 | P1-T13 | Unit/API/DB/RLS/Playwright/security regression tests. |
| 14 | P1-T14 | Developer setup, migration and recovery documentation. |
| 15 | P1-T15 | Synthetic demo, evidence report and owner acceptance request. |

Suggested PR slicing: workspace/CI/dev environment; database/RLS; identity/session; organization/membership/authorization APIs; UI shell/pages; tests/evidence/docs.

Every PR cites exact spec files and acceptance IDs, includes tests, migration/rollback notes, tenant/permission tests, no real data/secrets, and doc/traceability updates. No future-phase modules may be added to Phase 1 for convenience.