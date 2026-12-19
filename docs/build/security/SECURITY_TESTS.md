# Security testing plan

## Automated, every pull request (agent writes these with the endpoint)
1. **Isolation suite:** two tenants; each endpoint tried across tenants for read, write, list, file, SSE, export → 404 and no change. DB-level `isolation_test.sql` also runs.
2. **Permission matrix:** for each endpoint, every role either succeeds or gets 403 exactly as `RBAC.md` says; generated from OpenAPI `x-permission`.
3. **Input validation:** malformed, oversize, wrong-type and extra-field bodies → 400 with field errors; no stack traces.
4. **Mass assignment:** forbidden fields in body (`organizationId`, `role`, `status`, `price`, `paidMinor`) are rejected or ignored and proven unchanged.
5. **Immutability:** attempts to update/delete signed versions, finalized invoices, ledger, punches, audit → fail.
6. **Idempotency and concurrency:** same key twice yields one effect; stale `If-Match` yields 409; double booking and double payment attempts fail.
7. **Webhook tests:** bad signature, replay, out-of-order, duplicate → correct handling.
8. **File tests:** wrong magic bytes, EICAR test file, oversize, path tricks → rejected; unscanned download blocked.
9. **Log hygiene test:** run the flow with sentinel secrets and clinical strings; assert logs and error payloads do not contain them.
10. **Static checks:** lint rules for raw SQL, cross-module imports, missing permission decorators, `dangerouslySetInnerHTML`; secret scan; dependency audit; container scan.

## Per phase gate (before the owner approves the next phase)
- Run the full suite and paste the real output.
- Run OWASP ZAP baseline against staging; fix medium+ findings.
- Walk the OWASP ASVS Level 2 chapters relevant to the phase and note the status in `docs/build/security/ASVS_STATUS.md` (met / not applicable / gap with owner).

## Before go-live (people, not the agent)
- Independent penetration test of the staging environment, including tenant-isolation attempts with two real tenant accounts; fix all high/critical.
- Restore drill from backup with measured recovery time and data-loss window.
- Load test with realistic multi-tenant traffic; confirm rate limits and noisy-neighbour controls.
- Review of third-party processors and DPA contracts; privacy notice and consent text approved by counsel.
- Incident-response tabletop exercise.
- Verify alert routing by triggering test alerts.

## Ongoing
Quarterly: restore test, access review (who has which role, platform admin, cloud access), key rotation check. Monthly: dependency updates. After any security incident: add a test that would have caught it.
