# ADR-0009 — Initial Application Stack

## Metadata
- **ID:** ADR-0009
- **Title:** Initial TypeScript modular-monolith application stack
- **Status:** PROPOSED BASELINE FOR PHASE 1
- **Date:** 10 December 2026
- **Decision owner:** Product owner; implementation baseline prepared at the owner's request
- **Related records:** AGENTS.md; docs/02-architecture/SYSTEM_ARCHITECTURE.md; docs/09-delivery/TECH_STACK_DECISION.md; OPEN-024 and OPEN-025

## Context
The repository contains a comprehensive engineering specification but no production application runtime. The coding agent needs a consistent, pinned local/CI stack to start Phase 1 without inventing framework and database choices. Production hosting, region, data residency and numerical service objectives must remain separate pre-staging decisions.

## Options considered
1. **Separate frontend/backend languages and microservices immediately.** More independent deployments, but increases service, transaction, testing and operational complexity before real load or team boundaries are established.
2. **TypeScript modular monolith with React/NestJS/PostgreSQL.** Shared language, clear module boundaries, relational transaction support, generated API clients and a comparatively simple local environment.
3. **Other framework/database combinations.** Remain possible if a documented technical constraint or compatibility finding is discovered during Phase 1.

## Decision
Use option 2 as the Phase 1 implementation baseline:
- Node.js 24 LTS and pnpm workspaces.
- React/Vite/TypeScript frontend.
- NestJS modular-monolith backend.
- PostgreSQL 18, Prisma ORM 7 stable, reviewed SQL migrations and RLS.
- REST /api/v1 with OpenAPI 3.1 as the API source of truth.
- OIDC Authorization Code + PKCE, Keycloak for local development, opaque server-side sessions.
- PostgreSQL transactional outbox and idempotent worker; SSE for one-way live updates.
- Docker Compose and GitHub Actions for local/CI.

Exact package versions must be resolved to current stable patches, pinned in the lockfile and checked for security advisories. Do not use RC/beta/canary dependencies.

## Consequences
- Phase 1 can begin with one deployable web app and one API while preserving bounded contexts.
- Database tenancy/RLS, runtime DB roles, session handling and OpenAPI validation become required first-class implementation tasks.
- Redis, external message broker, cloud provider, production IdP, object-store vendor/region and microservices are deferred until measured or legally reviewed.
- If a selected library fails a Phase 1 security/compatibility test, pause the affected dependency and propose a versioned ADR update; do not silently substitute a stack.
- This ADR does not approve production hosting, data residency, legal processing basis or production readiness.

## Approval and review
The product owner requested the remaining build preparation and authorized Phase 1. This baseline is proposed for Phase 1 execution and must be reviewed during the first architecture PR. Production infrastructure and legal/security approvals remain separate gates.
