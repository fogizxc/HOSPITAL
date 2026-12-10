# Environment Configuration and Secrets

## Environment separation
Local, shared development, test/CI, staging/UAT and production are isolated. Production patient data is prohibited in lower environments unless formally approved and protected.

## Configuration
Separate environment-level configuration from tenant configuration. Tenant-specific settings are stored in protected configuration with audit. Do not commit .env files or tokens.

## Secret classes
Database credentials; signing keys; payment gateway secret; WhatsApp provider token; fingerprint device/gateway credentials; object-storage keys; encryption keys; OAuth credentials; CI deploy credentials.

## Secret rules
Use a secret manager; least privilege; unique secret per environment/device where possible; rotation schedule; revocation process; no secret in logs or screenshots; access audit; incident rotation runbook.

## Configuration validation
Validate startup required variables and safe defaults. Fail closed if security-critical secret or signing key is missing. Never ship development keys in production.

## Tenant credentials
Do not store vendor/API secrets in generic plaintext organization settings. Encrypt at rest, limit reveal/use operations and audit credential changes.
