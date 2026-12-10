# LUMORA HEALTHCARE — CODING AGENT START HERE

**Owner authorization:** 10 December 2026  
**Current authorized phase:** Phase 1 — Platform Foundation  
**Architecture:** Modular monolith; vertical slices; evidence-based gates.

## Mission
Build Lumora Healthcare as one configurable, multi-tenant healthcare SaaS platform. Start with Phase 1 only. Do not generate or claim a complete 178-screen production application in one pass. The repository specifications, selected stack, first-release defaults and acceptance tests are the implementation contract.

## Mandatory reading order
Before coding, run `git pull --ff-only origin main` in the repository clone.

1. AGENTS.md and README.md.
2. docs/00-governance/MASTER_SPECIFICATION_INDEX.md.
3. docs/00-governance/DECISION_REGISTER.md and OPEN_DECISIONS_AND_BLOCKERS.md.
4. docs/09-delivery/TECH_STACK_DECISION.md and docs/09-delivery/TECHNICAL_DECISIONS/ADR-0009-application-stack.md.
5. docs/06-api/openapi.phase1.yaml and docs/06-api/PHASE_1_API_CONTRACT.md.
6. docs/01-product/FIRST_RELEASE_SCOPE_AND_EXECUTION_DEFAULTS.md.
7. docs/09-delivery/PHASE_1_BUILD_BRIEF.md and PHASE_1_TASK_BACKLOG.md.
8. docs/05-ui-stitch/PAGE_IMPLEMENTATION_MAP.md and design.md. The full 178-row CSV and screen ZIP are included in the downloadable coding-agent start pack. Copy the CSV to `docs/05-ui-stitch/PAGE_IMPLEMENTATION_MAP.csv` and the ZIP to `design/exports/lumora_healthcare_stitch_screens.zip` before implementing Phase 1 UI, using `GITHUB_ASSET_UPLOAD_REQUIRED.md`.
9. Relevant domain, database, API, security, workflow and testing specs.

## Authorization boundary
- Authorized immediately: Phase 1 — local environment, CI, authentication/session foundation, tenant/branch foundations, organization setup, memberships, roles/permissions, entitlement foundation, audit and observability.
- Phases 2–10 are prepared but gated. Start a later phase only after the prior phase's Definition of Done is evidenced and the owner explicitly approves the transition.
- This is not blanket authorization for production deployment or live clinical/financial operations.
- Synthetic data only. No real patient, clinical, financial or employee data in fixtures or screenshots.
- No live payment, WhatsApp/SMS, biometric-device or PACS integrations in Phase 1.

## Hard rules
- Never guess an OPEN business policy. Apply the coding defaults only where explicitly documented. If a decision blocks the current slice, stop that slice and report the exact decision.
- No AI diagnosis, symptom interpretation, clinical recommendations, diagnosis/prescription generation, report interpretation or autonomous triage.
- UI guards are not security. Enforce tenant, branch, role, permission and entitlement rules server-side for APIs, jobs, webhooks, files, exports and realtime.
- Patient identity is organization-specific. Phone/email are contact/search fields, not identity keys.
- Signed clinical versions, finalized financial records, stock ledger entries and audit events are immutable/versioned.
- Use transactions, constraints, idempotency, audit events and transactional outbox where domain rules require them.
- Browser state and redirects are never proof of identity, payment, signature or attendance.

## Phase 1 execution order
1. Inspect the repository and preserve all specifications.
2. Bootstrap the monorepo and pinned toolchain from TECH_STACK_DECISION.md.
3. Add Docker Compose for PostgreSQL and local OIDC; commit only safe .env.example placeholders.
4. Add fail-closed CI: frozen install, formatting/lint, typecheck, tests, migration checks and builds.
5. Review/complete the committed Phase 1 OpenAPI contract and generate typed client contracts.
6. Implement schema/migrations, runtime/migration DB roles, tenant constraints and RLS.
7. Add two-organization synthetic fixtures and isolation tests.
8. Implement OIDC Authorization Code + PKCE, server-side session lifecycle, CSRF and /me.
9. Implement tenant/branch resolution, memberships, RBAC and entitlement policies.
10. Implement organization/branch/department/invitation/audit APIs.
11. Implement the Phase 1 UI shell and exact Phase 1 pages from PAGE_IMPLEMENTATION_MAP.md.
12. Run tests, prepare a synthetic-data demo and provide evidence for owner review.

## Stop conditions
Stop only the affected slice when a blocking policy is missing, specifications conflict, tenant isolation cannot be proven, a migration is unsafe, provider/hardware contracts are unverified, or required tests cannot be deterministic. Continue independent authorized Phase 1 tasks where safe.

## Required task/PR report
Specs read; phase and acceptance IDs; files changed; domain behavior; migration/data/API/event changes; tenant/branch/RBAC/entitlement checks; audit/idempotency behavior; test commands/results; security/privacy findings; known gaps; screenshots/demo evidence; rollback/forward recovery; phase gate status.

## Phase 1 gate
Do not mark Phase 1 complete until P1-001 through P1-012 in PHASE_1_BUILD_BRIEF.md pass, migration/restore checks pass, tenant/RBAC negative tests pass, the owner reviews the demo and explicitly accepts the phase. Then stop and request Phase 2 authorization.