# Threat model

## Assets (most to least critical)
1. Patient clinical records, prescriptions, reports (confidentiality, integrity).
2. Tenant separation: no organisation can see another's data.
3. Money records: invoices, payments, refunds, gateway credentials.
4. Staff identity data, attendance punches, payroll-relevant records.
5. Availability during care (appointments, ER queue, pharmacy).
6. Audit trail (must be trustworthy).

## Actors
External attacker; malicious tenant user (insider, any role); curious staff snooping on patients; compromised staff account; malicious/compromised patient portal user; compromised attendance device or gateway webhook sender; platform admin account compromise; supply-chain (npm packages, container images); cloud operator mistakes.

## Trust boundaries
Browser ↔ API · API ↔ PostgreSQL · API ↔ object storage · API/worker ↔ Keycloak · gateway webhooks ↔ API · attendance devices ↔ API · worker ↔ SMTP/WhatsApp/SMS providers · CI ↔ registry/cloud.
Everything crossing a boundary inward is untrusted input. This includes the browser's organisationId, branchId, role, price, payment status, file names and content types.

## Top threats and where they are stopped
| # | Threat | Primary defence | Backup defence |
|---|---|---|---|
| T1 | Cross-tenant read/write (IDOR, missing filter) | RLS on every tenant table (SEC-01) | composite FKs, isolation tests in CI (SEC-02) |
| T2 | Privilege escalation via role/permission tampering | server-side permission guard from session (SEC-10) | permission tests per endpoint |
| T3 | Staff snooping on unrelated patients | clinical read audit + purpose and relationship rules (SEC-20) | review report of access by user |
| T4 | Session theft / CSRF / XSS | HttpOnly cookie, CSRF token, strict CSP (SEC-11..13) | short idle timeout, session list and revoke |
| T5 | Forged payment webhook / replay | signature check on raw body, dedupe by event ID (SEC-30) | reconcile against provider API |
| T6 | Price or payment-status tampering | server computes all money (SEC-31) | totals recomputed on issue |
| T7 | Malicious file upload | allowlist, magic bytes, ClamAV, private bucket (SEC-40) | no inline render, download only |
| T8 | Forged attendance punches | per-device HMAC, timestamp window (SEC-33) | quarantine, audit, approval for corrections |
| T9 | SQL injection | parameterised queries only (SEC-03) | `lumora_app` has least privilege |
| T10 | Secret leakage (repo, logs, error tracker) | secret manager, secret scanning, log scrubbing (SEC-50..53) | rotation runbook |
| T11 | Tampering with signed records / audit | immutable triggers + no UPDATE/DELETE grants (SEC-04) | hash on signed content, audit hash chain |
| T12 | Brute force / credential stuffing | Keycloak lockout, MFA for privileged roles, rate limit (SEC-14, SEC-15) | alerts |
| T13 | Supply-chain compromise | pinned lockfile, audit, minimal deps, signed images (SEC-60..62) | no postinstall scripts from unknown packages |
| T14 | Data loss / ransomware | encrypted, versioned, off-account backups, restore drills (SEC-70) | object versioning, point-in-time recovery |
| T15 | Denial of service / noisy tenant | rate limits, per-tenant quotas, request size caps (SEC-16) | autoscale, queue backpressure |
| T16 | Insecure direct file URL sharing | short-lived signed URLs bound to a permission check (SEC-41) | URL expiry 5 min |
| T17 | Platform admin abuse | platform admin cannot read clinical data (SEC-05) | break-glass with reason, audit, owner alert |
| T18 | Data in non-prod environments | synthetic data only (SEC-71) | production data never copied down |

## Out of scope (state it, do not pretend)
Compromised hospital workstations with keyloggers, physical theft of unlocked devices, nation-state attackers. Mitigated only by short sessions, MFA and audit.
