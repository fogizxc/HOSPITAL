# Deployment and Environments

## Status
Provider, region, hosting topology and production stack remain OPEN. This file defines the minimum deployment design decisions.

## Environments
- Local development: synthetic data, developer-only credentials.
- Shared development: integration testing; no real patient data by default.
- Staging/UAT: production-like configuration with synthetic or appropriately de-identified data; owner acceptance.
- Production: restricted access, monitored, backups and incident response.
- Optional sandbox environments for payment and device adapters.

No environment may use real patient data without approved purpose, access controls and contractual/legal basis.

## Deployment components
Web frontend; API/application runtime; worker/event publisher; relational database; object/document storage; cache/realtime transport if selected; integration gateway for LAN devices if needed; observability/alerting; secret manager; backup storage.

## CI/CD
- Pull request checks: format, lint, type check, unit tests, security/dependency scan.
- Build immutable artifacts.
- Deploy to staging before production.
- Use migrations with compatibility and rollback plan.
- Require approval for production release.
- Store deployment version and migration status.
- Support quick rollback where safe; database rollback may require forward-fix instead of destructive downgrade.

## Secrets and configuration
Use environment/secret manager. Never commit secrets, private keys, biometric device credentials, gateway keys or patient data. Separate secrets by environment and tenant/device scope.

## Database migration
Every schema change has version, author, forward migration, rollback/forward-recovery plan, lock/availability analysis and test evidence. Destructive migrations require explicit review and backup.

## Device networking
If devices are LAN-only, define secure local gateway/agent lifecycle, update/signing, site network requirements, buffering, remote diagnostics, tenant identity and support responsibilities. Do not expose biometric terminals directly to the public internet without a vetted design.

## Operations
Health checks, readiness/liveness, structured logs, metrics, alerts, deployment runbook, incident contacts and backup-restore drill.

## Open decisions
Cloud/provider, region, topology, database, container/orchestration needs, edge gateway support, CI/CD platform, RPO/RTO and environment naming.
