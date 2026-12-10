# Authorization and Permission Model

## Model
RBAC with scoped role assignments and optional attribute/record checks. Permissions are granular action identifiers. Scope may be organization, branch, department, assigned clinician, patient relationship or owned resource.

## Decision algorithm
For each operation:
1. Authenticate actor.
2. Resolve active session and tenant membership.
3. Resolve branch/department scope.
4. Verify permission for action.
5. Verify module entitlement and limit.
6. Verify resource/record relationship and state preconditions.
7. Verify separation-of-duty/approval rules.
8. Execute and write audit event in a reliable transaction.

## Field-level authorization
A role may view patient demographics but not clinical notes; may view invoice status but not change payment; may view an attendance summary but not map devices. API response serialization must apply field permissions, not just page guards.

## Scoped permissions
Examples:
- appointment.read.branch
- appointment.read.assigned
- appointment.mark_emergency
- queue.override_emergency_priority
- encounter.read.assigned
- clinical_note.sign
- prescription.amend
- pharmacy.dispense
- payment.refund.approve
- attendance.device.manage
- attendance.correct
- document.export
- audit.read

## Delegation
Delegation must specify delegator, delegate, permission, scope, effective dates and revocation. No implicit sharing based solely on department membership.

## Break-glass access
If emergency access is offered, require explicit reason, limited duration, minimum scope, prominent audit and retrospective review. Do not implement a universal admin bypass.

## Separation of duties
Consider separate requester/approver for refunds, high-value discounts, stock adjustments, user privilege changes and attendance period corrections. Exact thresholds are tenant-configurable only after approval.

## Caching
Permission/entitlement caches require short invalidation windows and event-driven invalidation. Revocation must take effect within an approved maximum delay. Background jobs must revalidate actor/service authorization at execution time.
