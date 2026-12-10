# Operational Runbooks

Each runbook must include trigger, severity, owner, diagnosis steps, safe recovery, communications, audit, data integrity checks and post-incident review.

## Required runbooks
1. API/application outage.
2. Database unavailable or failover.
3. Backup restore and disaster recovery.
4. Outbox backlog/dead-letter growth.
5. Doctor queue projection stale or inconsistent; rebuild from source events.
6. Emergency priority order incorrect; freeze affected queue mutations, inspect audit and rebuild projection without deleting history.
7. Prescription signed but Pharmacy hand-off pending.
8. Payment webhook failure or settlement mismatch.
9. Duplicate payment/dispensing investigation.
10. PDF generation failure or document storage outage.
11. WhatsApp provider outage and delivery retry.
12. Fingerprint terminal offline/backlog/replay.
13. Unknown employee mapping/quarantined punches.
14. Compromised device credential rotation/revocation.
15. Tenant data access incident or suspected breach.
16. Subscription/entitlement mismatch.
17. Failed migration and rollback/forward fix.

## Safety
Never manually edit database rows to "fix" clinical, payment, stock or attendance history without a reviewed incident procedure. Prefer audited compensating events. Preserve evidence. Never ask support staff to request patient passwords, gateway secrets or raw fingerprint templates.

## Production readiness
Runbooks must be filled with actual provider dashboards, commands, contacts, severity levels, access roles and tested recovery steps before go-live. Current file is an index, not a substitute for environment-specific operational procedures.
