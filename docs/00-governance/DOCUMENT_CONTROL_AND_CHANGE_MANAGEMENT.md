# Document Control and Change Management

## Document metadata
Every substantive specification should state owner, status, version, last reviewed date, related decision IDs, dependencies and impacted tests. Use statuses: DRAFT, REVIEW, APPROVED, SUPERSEDED, DEFERRED.

## Change classes
- Editorial: spelling/clarity only; no behavior change.
- Clarification: makes an existing approved requirement more precise without changing outcome.
- Functional: changes user-visible or system behavior.
- Architectural: changes module boundary, data ownership, protocol or deployment.
- Security/privacy: changes access, retention, sensitive data or threat controls.
- Financial/clinical: changes financial calculations, medical record behavior or clinical workflow.

Functional, architectural, security/privacy, financial and clinical changes require explicit owner approval and an impact review.

## Required change record
Change ID; requester; rationale; old behavior; new behavior; affected decision IDs; impacted modules/workflows/tables/APIs/events/integrations/tests; migration/backward compatibility; rollout/rollback; approver and approval date.

## Traceability
No requirement should exist only in chat or agent memory. Once confirmed, record it in DECISION_REGISTER.md and the affected specifications. Update REQUIREMENTS_TRACEABILITY.md and tests.

## Conflict handling
Do not silently pick a convenient interpretation. The agent must:
1. identify the conflicting statements and file/section;
2. explain the implementation consequence;
3. stop affected work;
4. ask for a single explicit decision;
5. update all affected documents after approval.

## Versioning
Use Git history for every document change. For large features, use one coherent commit. Avoid deleting obsolete decisions; mark them superseded and link the replacement.
