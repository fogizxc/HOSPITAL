# Security controls (binding)
Format: **ID** requirement → how it is verified. Tests cite the ID in their name.

## A. Tenancy and data access
- **SEC-01** Every tenant table has `organization_id`, RLS enabled and FORCED, and policies keyed on `app.org_id`. → `isolation_test.sql` and the CI check that fails if a table lacks RLS.
- **SEC-02** Every request runs in one DB transaction that first sets `app.org_id`, `app.user_id` with `set_config(..., true)`. No query runs outside such a transaction. → integration test: request without context returns no rows.
- **SEC-03** Only parameterised queries. No string-built SQL. Raw SQL allowed only in reviewed migrations and listed in a `docs/build/RAW_SQL.md` register. → lint rule + review.
- **SEC-04** Signed clinical versions, finalized invoices, ledgers, punches and audit events are append-only: triggers reject UPDATE/DELETE and `lumora_app` has no such grant. → privilege test.
- **SEC-05** Platform admin role cannot read patient or clinical data. Support access is "break-glass": time-boxed, reason required, notifies the organisation owner, audited. → test.
- **SEC-06** The app connects as `lumora_app` (no superuser, no BYPASSRLS, not table owner). Migrations run as `lumora_migrator` in a separate pipeline step. → startup check refuses to run otherwise.

## B. Authentication and sessions
- **SEC-10** Identity comes from the server session only; tenant, branch, role and permissions are read from the session and DB, never from the request body, headers or URL (URL ids are validated against the session tenant).
- **SEC-11** Login: Keycloak OIDC authorization code + PKCE. The browser holds only an opaque session cookie (`HttpOnly; Secure; SameSite=Lax; __Host-` prefix). No tokens in localStorage.
- **SEC-12** CSRF token required on every non-GET request; Origin header checked.
- **SEC-13** CSP without `unsafe-inline`/`unsafe-eval`; HSTS (preload-ready); `X-Content-Type-Options: nosniff`; `frame-ancestors 'none'`; `Referrer-Policy: same-origin`; `Permissions-Policy` minimal. All user text rendered escaped; no `dangerouslySetInnerHTML`.
- **SEC-14** MFA required for: platform_admin, org_owner, hospital_admin, accountant, cashier-approvers, doctors signing records. Enforced in Keycloak policy and checked by the API via the `amr` claim.
- **SEC-15** Idle timeout 30 min, absolute 12 h; re-authentication (step-up) for refund approval, role change, gateway secret change, data export. Password reset and role changes revoke sessions. Users can list and revoke their own sessions.
- **SEC-16** Rate limits: login and OTP strict per IP and per account; API per user and per tenant; webhook and device endpoints per source. Request body cap (1 MB JSON, 15 MB file), pagination cap 100.
- **SEC-17** Authorization is deny-by-default: a route with no permission declaration fails the build. Each OpenAPI operation's `x-permission` must match the guard. → contract test.

## C. Clinical privacy
- **SEC-20** Every read of clinical data (notes, prescriptions, reports, history) writes an audit event (who, patient, what, when, request ID, purpose where required). Doctors see patients they have an appointment/encounter/admission with; wider access needs a reason and is flagged. Reports of access per user are available to the owner.
- **SEC-21** Sensitive categories can be restricted per patient (VIP / confidential flag): extra reason prompt and owner alert on access.
- **SEC-22** Minimum necessary: list endpoints return summary fields only; detail endpoints return what the role's permission allows. Free clinical text is never in list responses, logs, notifications or error messages.

## D. Money
- **SEC-30** Webhooks: verify the provider signature on the raw body before parsing; reject on failure with no detail; dedupe on provider event ID; idempotent processing; always reconcile with the provider API for disputed states. Rules per provider are in `docs/build/BILLING.md`.
- **SEC-31** The server computes price, tax, discount limits and totals; the browser only sends ids and quantities. Discounts above a limit need `invoice.void`-level approval.
- **SEC-32** Refunds need a second person (requester ≠ approver) and step-up auth. Tenant gateway secrets are encrypted at rest with AES-256-GCM (envelope key from the secret manager), shown never, rotated on demand.
- **SEC-33** Device punches: per-device key, HMAC over timestamp + body, 5-minute skew, replay protection by (device, nonce/sequence), unknown devices rejected, unmapped codes quarantined.
- **SEC-34** All money in integer minor units; currency stored per record; double-entry style ledger append-only.

## E. Files and output
- **SEC-40** Uploads: type allowlist (PDF/JPEG/PNG), magic-byte check, size limits, random object keys, ClamAV scan, store SHA-256, strip image metadata, never serve from the API origin inline. Unscanned files cannot be downloaded.
- **SEC-41** Downloads use short-lived (≤5 min) signed URLs issued only after a permission and tenant check; `Content-Disposition: attachment`; buckets are private; object keys include the tenant id.
- **SEC-42** Generated PDFs are rendered by headless Chromium with network disabled and only from server-built HTML; template input is escaped.
- **SEC-43** CSV exports neutralise formula injection (prefix `'` to cells starting `= + - @`).

## F. Logging and audit
- **SEC-50** Structured logs carry request ID, organisation ID, user ID, route, status, latency. They never carry tokens, passwords, secrets, clinical text, full request bodies, or full phone/email (mask).
- **SEC-51** Audit events are written in the same transaction as the change. They include actor, role, organisation, action, target type/id, before/after summary (no clinical text), IP, user agent, request ID. They have a hash chain per organisation so tampering is detectable; platform-level checks verify it nightly.
- **SEC-52** Error tracking and APM scrub personal data and drop request bodies.
- **SEC-53** Error responses never expose stack traces, SQL, or whether a record exists in another tenant (cross-tenant ids return 404).

## G. Build and supply chain
- **SEC-60** Lockfile committed; `pnpm audit` and an SCA scanner in CI; fail on high/critical with a known fix. Dependabot or Renovate enabled.
- **SEC-61** Secret scanning (gitleaks) pre-commit and in CI; `.env` never committed.
- **SEC-62** Container images: minimal base, non-root user, read-only filesystem, no shell tools beyond need, scanned (Trivy), pinned by digest, signed.
- **SEC-63** CI uses short-lived cloud credentials (OIDC), least privilege; protected `main`, required reviews and checks; production deploy needs a manual approval.
- **SEC-64** New dependency needs a one-line justification in the PR (agent rule already says: no libraries the phase does not need).

## H. Resilience
- **SEC-70** Backups: automated daily full + continuous WAL (point-in-time recovery), encrypted, in a separate account/region, immutable retention ≥ 35 days; object storage versioned; restore tested every quarter with a recorded result.
- **SEC-71** No production data in dev/staging/CI. Use synthetic fixtures. Staging gateway runs in sandbox mode.
- **SEC-72** Health checks, graceful shutdown, outbox retry with backoff and dead-letter alerting; outage of SMS/WhatsApp/gateway never blocks clinical work.
