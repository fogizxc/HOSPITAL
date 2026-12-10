# Technical Stack Decision — Lumora Healthcare

**Status:** Phase 1 implementation baseline selected at the owner's request; see ADR-0009. Production infrastructure remains subject to pre-staging review.  
**Architecture:** Modular monolith; TypeScript-first; API-contract-first.  
**Deployment:** Provider-neutral local development first. Production cloud/region remains a pre-staging approval.

| Layer | Selected baseline | Rule |
|---|---|---|
| Runtime | Node.js 24 LTS, minimum 24.11 | Pin exact patch in CI/runtime files. |
| Package manager | pnpm 10.x stable line | Commit lockfile; frozen install in CI. |
| Monorepo | pnpm workspaces | One web app + one API; no microservices initially. |
| Frontend | React 19.3.x, Vite 8.x, TypeScript 5.9.x stable | No RC/beta/canary packages. |
| Styling | Tailwind CSS 4.x + CSS variables | Compile/bundle locally; no browser CDN in production. |
| Routing/data | React Router 7.x + TanStack Query 5.x | Server remains source of truth. |
| Forms | React Hook Form + Zod | Server validation is authoritative. |
| Backend | NestJS 12.x on Node 24 | Modular monolith with bounded contexts. |
| API | REST /api/v1 + OpenAPI 3.1 | Generate typed client/types from committed contract. |
| Database | PostgreSQL 18.x | UUID IDs, UTC timestamptz, relational integrity. |
| ORM | Prisma ORM 7 GA | Do not use Prisma ORM 8 release candidates. Use reviewed SQL migrations for RLS/grants/advanced constraints. |
| Identity | OIDC Authorization Code + PKCE | Keycloak 26.8.x for local development; production IdP selected before staging. |
| Session | Opaque server-side session, Secure/HttpOnly/SameSite cookie | No persistent bearer tokens in localStorage/sessionStorage. |
| Background events | PostgreSQL transactional outbox + idempotent worker | No message broker until measured need. |
| Realtime | Server-Sent Events for one-way queue/notification updates | Re-fetch authoritative snapshot after reconnect. |
| Object storage | S3-compatible abstraction | Local adapter in dev; production provider/region deferred. |
| Tests | Jest backend; Vitest frontend/shared; Playwright E2E; Testcontainers PostgreSQL | Synthetic fixtures; include tenant/RBAC negative cases. |
| Local infra | Docker Compose | Same PostgreSQL major version across dev/CI/prod. |
| CI | GitHub Actions | Frozen install, lint, typecheck, tests, migration check, build and dependency/security checks. |

## Rationale and verified support
- Modular monolith follows the repository system architecture recommendation and simplifies transactional invariants during early development.
- Node.js 24 is supported LTS through 30 April 2028; Node 26 is newer Active LTS, but Node 24 is selected as a conservative compatibility baseline. Re-evaluate Node 26 via explicit compatibility PR. Source: https://github.com/nodejs/Release
- React 19.3.1 released 14 October 2026. Source: https://github.com/facebook/react/releases
- Vite 8.4 is a supported release line. Source: https://vite.dev/releases
- NestJS 12 released August 2026. Source: https://docs.nestjs.com/faq/versions
- PostgreSQL 18.7 is supported through 14 November 2030. Source: https://www.postgresql.org/support/versioning/
- Prisma ORM 8 remains a release candidate as of 10 December 2026; Prisma ORM 7 remains maintained. Use stable Prisma 7. Source: https://www.prisma.io/docs/orm/release-status
- TypeScript 7.1 is an RC as of 4 December 2026; use stable TypeScript 5.9.x until GA and compatibility are verified. Source: https://devblogs.microsoft.com/typescript/announcing-typescript-7-1-rc/

## Required repository layout
- apps/web — React/Vite application.
- apps/api — NestJS modular monolith.
- packages/contracts — generated OpenAPI client/types.
- packages/ui — Lumora design tokens and shared accessible components.
- packages/config — shared TS/lint/test/build config.
- packages/test-kit — synthetic fixtures and tenant test helpers.
- infra/dev — Docker Compose and local adapters.

## Phase 1 backend modules
health, identity, organizations, branches, departments, memberships, authorization, entitlements, audit and configuration. Future domains follow SYSTEM_ARCHITECTURE.md ownership. No cross-module direct table writes.

## Tenant/database security
1. Every tenant-owned row has organization_id; branch-owned rows also have branch_id.
2. Use composite tenant-aware foreign keys and uniqueness.
3. PostgreSQL RLS is defense-in-depth; transaction-local organization context is derived from authenticated membership, never trusted from the browser.
4. Runtime DB role must not own tables, be superuser or have BYPASSRLS. Migration role is distinct.
5. Test RLS using the runtime role, including missing tenant context.
6. Prisma operations requiring tenant context execute inside the same scoped transaction; never set pooled connection session-wide tenant state.
7. Also enforce application-level permission/branch/entitlement checks on APIs, jobs, webhooks, exports, files and realtime.
8. Signed clinical versions, final financial rows, stock ledger, attendance punches and audit events are append-only.

## Decision record
See [ADR-0009 — Initial Application Stack](TECHNICAL_DECISIONS/ADR-0009-application-stack.md). This baseline is for Phase 1 local/CI development; it is not production hosting or regulatory approval.

## Explicitly deferred
- Cloud provider/region, managed DB, object storage and CDN: before staging, after legal/data-residency/security/cost review.
- Payment gateway, messaging provider, biometric vendor/model, PACS/DICOM and printer/scanner: before their implementation phase.
- Redis/message broker: only with measured need and ADR.
- Microservices: only with measured need and ADR.

Do not use latest/RC/beta packages blindly. Pin exact resolved versions in lockfiles and review security advisories before upgrades.