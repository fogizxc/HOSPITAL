# Phase Definition of Done

A development phase can be declared complete only when all relevant items below are evidenced.

## Product and specification
- Relevant decisions resolved; unresolved items are explicitly non-blocking.
- Workflow and state transitions approved.
- Page specs exist for all pages in scope.
- Stitch designs approved and stored in Git.
- Data model and API contracts reviewed.
- Requirements traceability entries point to exact pages and test IDs.

## Implementation
- Functionality matches approved spec.
- Server-side tenant, branch, role and module checks are enforced.
- Loading, empty, error, disabled, offline and permission states implemented.
- Idempotency, transaction boundaries and audit events implemented.
- No undocumented side effect or hidden workflow.

## Quality
- Unit, integration, API, E2E and security tests pass as applicable.
- Regression tests pass.
- Critical user journeys demonstrated with synthetic data.
- PDF and responsive visual checks pass where relevant.
- Performance test results meet approved NFRs.
- Accessibility and browser compatibility checks pass.

## Operations and security
- Logs, metrics and alerts present.
- Secrets are managed outside Git.
- Backup/restore and migration recovery are tested.
- Runbooks are complete for new dependencies.
- Privacy/retention/security review completed for affected data.

## Closeout
- Documentation matches implementation.
- Known issues and limitations listed.
- Test evidence and deployment version recorded.
- Product owner reviews demo and explicitly approves phase.
- Next phase starts only after approval.
