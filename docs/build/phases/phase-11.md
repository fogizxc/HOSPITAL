# Phase 11 — Hardening and launch
**Read:** docs/02-architecture/THREAT_MODEL.md, docs/08-quality/{SECURITY_TEST_MATRIX,RELEASE_GATES,OPERATIONAL_RUNBOOKS}.md, docs/11-infrastructure/BACKUP_AND_DISASTER_RECOVERY.md, DECISIONS.md.

## Slices
1. Export (organisation data, audit CSV), retention and backup screens (ORG-14).
2. Security: authorisation test for every route × role, isolation sweep over every table, dependency and secret scan, headers, rate limits, upload abuse, webhook forgery.
3. Performance: seed 2 organisations, 100k patients, 1M appointments; meet targets; add only the indexes the plans show.
4. Production: images, IaC or deploy scripts, migrations step, secrets, monitoring, alerts, backup and a timed restore drill, rollback.
5. Runbooks, admin and user guides, `docs/build/LAUNCH_CHECKLIST.md` with evidence per item.

## Done when
No open critical or high finding; restore meets RPO/RTO; every SCREEN_MAP row is implemented or recorded as removed. The people-only items in `docs/build/README.md` are signed off by the owner.

Security: apply `docs/build/security/CONTROLS.md` and the rows for this phase in `docs/build/security/SCHEMA_ADDITIONS.md`; list the SEC controls and proving tests in the PR.
