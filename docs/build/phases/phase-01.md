# Phase 1 — Foundation, login, tenants, roles, audit
**Read:** ARCHITECTURE.md, CONVENTIONS.md, RBAC.md, schema/01_foundation.sql, openapi/openapi.yaml, screens/phase-01.md, FRONTEND.md.
**Screens (25):** AUTH-01–04, GLOBAL-01–03, SA-01–05, ORG-01–05, 07–10, 12–14, administration.

## Slices, in order
1. Workspace, Compose (PostgreSQL, Keycloak with realm import, MinIO, Mailpit, ClamAV), CI, `pnpm verify`, health endpoints, env validation.
2. Migrations from 01_foundation, Prisma models, tenant transaction helper, run `schema/validate.sh` and port `isolation_test.sql` to CI.
3. Common layer: errors, validation, pagination, idempotency, audit writer, outbox + worker.
4. OIDC login, server session, CSRF, logout, `/me`, `/me/context`, sessions; `bootstrap:admin` CLI; permission and module seeds; system roles per organisation.
5. Organisations, branches, departments, locations, settings, files.
6. Members, invitations (email via Mailpit), roles, assignments, entitlements, branch modules.
7. Audit viewer, platform screens, notifications.
8. UI kit and app shell, then the 25 screens.

All endpoints for this phase are already in `openapi.yaml`.

## Screen changes
- AUTH-01: one "Sign in" button to Keycloak; remove email/password inputs. AUTH-02 and 03: delete as app pages; theme the Keycloak reset and OTP pages instead.
- AUTH-04: shows invited email, "Accept and sign in"; no name or password inputs.
- ORG-02/ORG-01: legal name, registration number, email, phone, GSTIN, logo. ORG-04: address, phone, opening hours, emergency hours.
- ORG-03: add "Add branch" form; drop columns with no data (Type, Pharmacy Enabled shows module state).
- ORG-05: add/edit dialogs for department, room, counter. ORG-08: invite dialog (email, role, branch), pending list with revoke, member list with suspend.
- ORG-09: permission-key matrix from `/permissions`. ORG-10: numbering series, timezone, locale, fee timing setting.
- SA-02: remove "Plan". SA-03: status action with reason. SA-04: module grants with validity dates.
- ORG-12 and ORG-14: build the page with a "available in a later phase" state (ORG-12 completed in phase 6, ORG-14 in phase 11). Audit export button hidden until phase 11.

## Done when
Every endpoint has permission, validation and isolation tests; suspended member loses access at once; repeated POST with the same key creates one row; audit rows exist for every admin change; a new developer can run `docker compose up && pnpm dev` from the README.

Security: apply `docs/build/security/CONTROLS.md` and the rows for this phase in `docs/build/security/SCHEMA_ADDITIONS.md`; list the SEC controls and proving tests in the PR.
