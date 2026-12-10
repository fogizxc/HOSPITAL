# OpenAPI and Contract Review Rules

## Required artifact
The repository must eventually contain an OpenAPI 3.x specification for all versioned HTTP APIs and JSON Schema or equivalent definitions for asynchronous events and webhooks.

## Every operation documents
Operation ID; method/path; summary; authentication; permission; entitlement; tenant/branch scope; request path/query/header/body; response schemas/statuses; examples; validation; idempotency; concurrency; state transition; audit event; emitted events; error catalogue; pagination; rate limits; deprecation/version policy.

## Schema conventions
Use reusable schemas for tenant context, pagination, money, timestamps, identifiers, errors and audit metadata. Explicitly distinguish nullable from optional. Do not use arbitrary free-form JSON for core financial or clinical data.

## Review
Review API against domain ownership and no cross-module direct writes. Verify authorization matrix, idempotency, replay, backward compatibility and test coverage. Generated clients must not override backend validation.

## Not ready
A list of route names is not an API contract. No route is implementation-ready until its request/response schema, error cases and tests exist.
