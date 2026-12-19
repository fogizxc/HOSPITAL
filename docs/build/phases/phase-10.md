# Phase 10 — Patient portal and analytics
**Read:** schema/10_portal.sql, screens/phase-10.md, docs/03-modules/PATIENT_PORTAL_DOMAIN_SPECIFICATION.md, CONVENTIONS.md.
**Screens (6):** PAT-PORTAL-01–05, analytics.

## Slices
1. Separate Keycloak realm, `portal_link` invite, portal session with no staff permissions; routes under `/api/v1/portal`.
2. RLS: portal transactions set `app.patient_id`; add RESTRICTIVE policies on every table the portal reads.
3. Appointments (request → `requested`, staff confirms), released documents, profile and consent, invoices and online payment.
4. Analytics: fixed metric list (appointments, waiting time, revenue by stream, collections, occupancy, stock expiry) with written definitions; aggregate queries only.

## Done when
Tests prove a portal user cannot reach another patient by ID guessing; unsigned or unreleased records never appear; guardian revocation is immediate.

Security: apply `docs/build/security/CONTROLS.md`; list the SEC controls and proving tests in the PR.
