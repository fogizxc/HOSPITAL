# Quality Engineering and CI Gates

## Pull request required checks
- Formatting and lint.
- Type/static analysis.
- Unit tests.
- Module boundary/dependency checks where available.
- Database migration validation.
- API schema validation and compatibility.
- Integration tests using controlled provider fakes/sandboxes.
- Security/dependency scanning.
- Secret scanning.
- Build artifact validation.
- Test coverage and changed-code review.

## Merge rules
Protect main branch. Require review for changes to approved specifications, schema migrations, security/authentication, clinical/financial modules and integration adapters. Do not allow direct production pushes by an autonomous agent.

## Testing layers
Unit, repository/integration, API contract, event contract, end-to-end, visual (later frontend stage), performance and security.

## Flaky tests
Do not hide flakiness by unconditional retries. Track flaky test, cause, owner and fix. Financial/clinical/tenant/attendance acceptance tests must not be skipped without owner-approved risk record.

## Release artifact
Each release records source commit, schema migration version, configuration version, test report, security scan, deployment environment and rollback plan.
