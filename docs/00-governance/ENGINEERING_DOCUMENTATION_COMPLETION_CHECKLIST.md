# Engineering Documentation Completion Checklist

This checklist is used to decide whether the documentation for a particular implementation slice is sufficiently complete. It is not a page-design checklist.

## Product and decisions
- [ ] Scope, user roles and non-scope defined.
- [ ] All affected CONFIRMED decisions referenced.
- [ ] Blocking OPEN decisions resolved by owner.
- [ ] Business terminology and state ownership unambiguous.
- [ ] Acceptance criteria defined.

## Architecture and domain
- [ ] Bounded context and source-of-truth owner identified.
- [ ] Dependencies and forbidden coupling documented.
- [ ] State machine and valid transitions defined.
- [ ] Transaction boundaries and concurrency behavior defined.
- [ ] Async event, retry, idempotency and dead-letter behavior defined.
- [ ] Tenant/branch/role/entitlement checks defined.

## Data
- [ ] ERD and table/field dictionary complete for slice.
- [ ] PK/FK/unique/check constraints and indexes defined.
- [ ] Money/time/identifier standards applied.
- [ ] Immutability, correction and retention defined.
- [ ] Migration/backfill/rollback plan approved.

## API and integrations
- [ ] Every endpoint request/response schema documented.
- [ ] Authorization, validation, error codes and rate limits documented.
- [ ] Event/webhook schemas versioned.
- [ ] Provider/hardware protocol verified, not assumed.
- [ ] Secret, retry, replay, reconciliation and outage behaviors documented.

## Security/privacy/operations
- [ ] Data classification and lawful purpose reviewed.
- [ ] Threat scenarios and security tests defined.
- [ ] Audit events and monitoring metrics defined.
- [ ] Backup/restore and incident runbook updated.
- [ ] Vendor and customer support ownership defined.

## Tests and acceptance
- [ ] Unit, integration, API, E2E, security and performance cases identified.
- [ ] Synthetic fixtures exist.
- [ ] Tests executed and evidence stored.
- [ ] Defects and residual risk documented.
- [ ] Owner approves phase completion.

## Frontend exclusion
No frontend page spec or Stitch design is required for this documentation-only engineering completion phase. When frontend work begins, it must follow a separate page-spec/design approval gate.
