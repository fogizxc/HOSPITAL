# Implementation Workflow for AI Coding Agent

## Before starting a task
1. Read AGENTS.md and README.md.
2. Read MASTER_SPECIFICATION_INDEX.md and DECISION_REGISTER.md.
3. Read domain, workflow, data, API and test specs relevant to the task.
4. Verify no related OPEN decision blocks work.
5. Confirm task belongs to the currently authorized phase.
6. Identify acceptance IDs before coding.

## Task decomposition
Every task is a vertical slice with:
- scope and explicit non-scope;
- spec references and decision IDs;
- data/API/event changes;
- authorization and tenant checks;
- state transitions and failure behavior;
- tests and acceptance evidence;
- migration/rollback;
- documentation update.

## During implementation
- Work only within approved module boundaries.
- Do not generate frontend pages in the documentation-only stage.
- Do not add behavior because it is common in another HMS.
- Ask for owner decision when spec is OPEN/ambiguous.
- Never change a CONFIRMED rule without approval.
- Add unit, integration and API tests with code.
- Treat duplicate delivery/retries as normal.
- Log correlation IDs and safe diagnostic context.
- Avoid real patient data in tests and fixtures.

## Before declaring done
Run required tests; review changed files for secrets/PII; check cross-tenant access; check migration and rollback; update specs/index/traceability; report deviations; show evidence; wait for owner acceptance.

## Agent task report
Specs read; changed files; domain behavior; API/data change; tests/results; security/privacy review; acceptance IDs; blockers; deviations; next phase readiness.
