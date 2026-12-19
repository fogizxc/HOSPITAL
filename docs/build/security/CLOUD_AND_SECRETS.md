# Cloud, secrets and delivery security

## Network
- Public: only the load balancer / CDN / WAF (TLS 1.2+, HTTP→HTTPS, HSTS). WAF with managed rules and rate limiting in front of the API.
- Private subnets for API, worker, PostgreSQL, object storage endpoints, ClamAV, Keycloak admin. Database has no public IP. Admin access through a bastion/SSM with MFA and logging; no SSH keys on servers.
- Egress allowlist: workers can reach only listed providers (Razorpay, Cashfree, SMTP/WhatsApp/SMS, object storage, Keycloak).
- Attendance devices connect outbound to a branch agent or directly to the ingest endpoint over TLS; see `docs/11-infrastructure/NETWORK_AND_DEVICE_EDGE_ARCHITECTURE.md`.

## Identity and access (cloud)
- Separate accounts/projects for dev, staging, prod. Least-privilege roles; no long-lived access keys; MFA for all humans; break-glass account sealed and alarmed.
- Services use workload identity to reach storage and the secret manager.

## Secrets
- All secrets in a managed secret manager; never in git, images, CI logs or `.env` files outside local development. `.env.example` lists names only.
- Rotation: DB passwords 90 days, session/encryption keys with key IDs (support old + new during rotation), device keys on demand, gateway secrets on demand. A rotation runbook per secret in `docs/12-operations/`.
- Envelope encryption: a master key in the cloud KMS wraps data keys; tenant gateway secrets and ID numbers use data keys; store key ID with ciphertext.
- Compromised secret: rotate first, investigate second.

## Database
- PostgreSQL 16+, managed service with Multi-AZ, encryption at rest, PITR, TLS required, `pgaudit` for DDL and role changes, log slow queries without parameters.
- Roles: `lumora_migrator` (owner, used only by the migration step), `lumora_app` (runtime), `lumora_readonly_reports` (replica, RLS applies), human DBA access only by approved, time-boxed, logged sessions.
- Connection pooling in transaction mode must be compatible with `set_config(..., true)` (per-transaction only).

## Containers and runtime
Immutable images from CI, non-root, read-only root filesystem, dropped capabilities, resource limits, no secrets in environment dumps, health probes, rolling deploy, auto-rollback on failed readiness.

## CI/CD
Pipeline order: lint → typecheck → unit → integration with isolation tests → build → dependency and image scan → secret scan → migration dry run on a copy → deploy to staging → smoke + security tests → manual approval → production. Migrations are forward-only, backward-compatible with the previous app version (expand → migrate → contract). Production deploy is by tag from `main` only.

## Monitoring and alerting
Alert on: login failure spikes, 403/404 spikes per tenant, RLS or permission errors, webhook signature failures, outbox lag, queue depth, DB replica lag, backup failure, certificate expiry, admin/break-glass use, audit chain mismatch, antivirus detections, unusual export volume. Alerts go to an on-call channel with a runbook link.

## Environments
Dev and staging use synthetic data only. Staging mirrors prod config (including RLS, roles, WAF) so tests mean something. Feature flags default off.
