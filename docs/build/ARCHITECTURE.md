# Architecture

Modular monolith, one web app, one API, one worker, one PostgreSQL database. Optimised for a new developer: every feature lives in one folder with the same file names.

## Stack
| Layer | Choice |
|---|---|
| Runtime | Node.js LTS, pnpm workspaces |
| API | NestJS, REST `/api/v1`, OpenAPI 3.1 |
| Database | PostgreSQL 16 or newer (dev and CI use one pinned major) |
| Data access | Prisma for queries; hand-reviewed SQL migrations for tables, constraints, RLS, grants |
| Web | React, Vite, TypeScript, Tailwind (compiled), React Router, TanStack Query, React Hook Form, Zod |
| Identity | Keycloak (OIDC code + PKCE); opaque server session cookie |
| Jobs and events | Transactional outbox + worker process (no broker) |
| Live updates | Server-Sent Events; client refetches after reconnect |
| Files | S3-compatible storage (MinIO locally) |
| PDF | HTML templates rendered by headless Chromium in the worker |
| Tests | Jest (API), Vitest (web), Playwright (E2E), Testcontainers PostgreSQL |

Use the newest stable release of each at bootstrap, pin exact versions, no pre-releases.

## Repository layout
```
apps/api/src/
  main.ts, app.module.ts
  common/        guards, tenant transaction, errors, pagination, idempotency, audit, outbox
  modules/<name>/
    <name>.module.ts
    <name>.controller.ts   HTTP only: parse, authorise, call service
    <name>.service.ts      business rules and transaction boundaries
    <name>.repository.ts   the only place this module's tables are queried
    <name>.policy.ts       state transitions, pure functions
    dto/                   Zod schemas
    events.ts              published and consumed events
    <name>.spec.ts, <name>.e2e-spec.ts
apps/worker/     outbox publisher, message delivery, PDF, reconciliation, scheduled jobs
apps/web/src/
  app/           router, shell, auth, providers
  features/<name>/  pages (one file per screen ID), components, api hooks
packages/contracts   generated API client and types
packages/ui          tokens and shared components
packages/test-kit    fixtures, two-tenant helpers
infra/dev            Docker Compose (postgres, keycloak, minio, mailpit)
infra/deploy         production container and migration scripts
prisma/              schema.prisma, migrations/
```

## Request pipeline (same for every endpoint)
request ID → rate limit → session → CSRF (mutations) → tenant context from session → permission guard → module entitlement guard → Zod validation → idempotency → service in one DB transaction (`SET LOCAL` tenant settings) → audit + outbox in that transaction → response envelope.

## Module boundaries
A module writes only its own tables. To change another module's data, call its exported service or publish an outbox event. Lint rule forbids cross-module repository imports.

## Security baseline
TLS only; `HttpOnly; Secure; SameSite=Lax` cookie; CSRF token; CSP without inline script; HSTS; strict CORS (same origin); parameterised queries; per-IP and per-user rate limits; secrets from a secret manager; tenant gateway secrets encrypted with AES-256-GCM using a key from the secret manager; private buckets with short-lived signed URLs; virus scan on upload; dependency and secret scanning in CI; RLS on every tenant table.

## Scale path (do not build early)
Stateless API and worker → add replicas. Then read replica for reports, partition `audit_event`, `outbox_event` and `punch_event` by month, then a queue or cache only when measurements show need (record it in DECISIONS.md).

## Observability
Structured JSON logs with request ID and organisation ID; metrics for latency, errors, outbox lag, webhook failures and job failures; health endpoints `/health/live`, `/health/ready`; error tracking with personal data scrubbed.

## Environments
local (Compose) → CI → staging (synthetic data, gateway sandbox) → production. Variables: `.env.example`. The app must refuse to start if a required variable is missing.
