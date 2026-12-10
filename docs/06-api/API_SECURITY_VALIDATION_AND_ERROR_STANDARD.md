# API Security, Validation and Error Standard

## Security
Authenticate every non-public route. Tenant scope comes from validated membership. Enforce branch, role, module entitlement and record-level rules. Device webhook routes use device authentication, not user sessions. Provider webhooks verify signatures and transaction context.

## Validation
Validate schema, type, format, size, enum, numeric bounds, date/timezone, ownership, state preconditions and cross-field consistency. Reject unknown protected fields to prevent mass assignment. Normalize input safely while preserving clinically authored text.

## Concurrency
Mutable resources expose version/ETag. State-transition commands require expected current state. Return conflict when stale; do not silently overwrite.

## Idempotency
Require Idempotency-Key or deterministic business unique reference for retriable creates/commands. Define key scope, retention and conflict response. Same key + same payload returns prior outcome; same key + different payload returns conflict.

## Error format
{ code, message, correlation_id, field_errors?, retryable?, details? }. Error details must not expose SQL, stack traces, secrets or another tenant's resource existence.

## Standard categories
AUTHENTICATION_REQUIRED; SESSION_EXPIRED; PERMISSION_DENIED; TENANT_SCOPE_DENIED; BRANCH_SCOPE_DENIED; MODULE_NOT_ENTITLED; VALIDATION_FAILED; RESOURCE_NOT_FOUND; STATE_CONFLICT; VERSION_CONFLICT; DUPLICATE_REQUEST; RATE_LIMITED; PROVIDER_UNAVAILABLE; PAYMENT_UNVERIFIED; DEVICE_AUTH_FAILED; DEVICE_MAPPING_UNKNOWN; DOCUMENT_RENDER_FAILED; INTERNAL_ERROR.

## Logging
Log error code, route, tenant-safe correlation ID and sanitized details. Do not log credentials, biometric data, full clinical text, payment secrets or complete sensitive payloads.
