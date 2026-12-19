# Incident response (summary for build and operations)
Detailed on-call roles live in `docs/12-operations/OPERATIONS_AND_SUPPORT_MODEL.md`.

## Severity
- **S1:** confirmed or suspected cross-tenant exposure, data leak, ransomware, forged payments, loss of signing integrity. Respond immediately, all hands.
- **S2:** partial outage of a care-critical function, auth bypass attempt with no confirmed access.
- **S3:** degraded non-critical function.

## First hour (S1)
1. Declare, assign an incident lead and a scribe; open a private timeline.
2. Contain: disable the affected tenant/user/key/route; revoke sessions; rotate exposed secrets; block IPs at the WAF. Do not delete evidence.
3. Preserve: snapshot logs, audit events, DB state; record times in UTC and IST.
4. Assess: which organisations, which data classes, how many patients, time window (use audit events and access logs).
5. Notify: affected organisation owners promptly with facts known and next update time; legal counsel; the organisation decides on notifying the Data Protection Board and patients, and Lumora supplies the facts and support.
6. Recover and verify: fix, restore from backup if integrity is in doubt, run the isolation suite, monitor.
7. Review within 5 working days: root cause, timeline, what detection missed, new test or control added (update `CONTROLS.md`).

## Built-in capabilities the system must provide (Phase 11)
Per-user and per-tenant session kill; per-tenant read-only/suspend switch; audit search by user, patient and time; export of access history for a patient; break-glass log; tamper-check report for the audit chain; runbook for secret rotation; status page process.

## Communication
One spokesperson; plain language; no speculation; never include patient data in incident channels.
