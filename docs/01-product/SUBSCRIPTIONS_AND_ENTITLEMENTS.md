# Subscriptions and Module Entitlements

## Purpose
Define how an organization purchases, activates, upgrades, downgrades, suspends and cancels access without deleting retained business records.

## Domain concepts
Plan; Subscription; SubscriptionItem; ModuleEntitlement; EntitlementLimit; SubscriptionInvoice; SubscriptionPayment; Trial; GracePeriod; EntitlementChange; UsageCounter.

## Entitlement evaluation
For every request, evaluate:
1. Tenant exists and is operational.
2. Subscription state and effective dates permit the action.
3. Module entitlement is active at its configured scope.
4. Branch is within any plan limit/scope.
5. User has required role permission.
6. Resource-level rules permit the action.

Backend is authoritative. The frontend may hide/disable unavailable features but cannot grant access.

## Lifecycle
Suggested subscription states: trial, active, past_due, grace, suspended, cancelled, expired. Exact transition rules must be approved. Entitlement changes have effective_at and audit. Do not infer a module is enabled because it was previously purchased.

## Expiry and cancellation
- Never delete patient, clinical, prescription, invoice, payment, audit, attendance or legal retention records solely due to subscription expiry.
- New write operations may be restricted according to approved grace/read-only policy.
- Provide owner notifications and export route.
- Preserve access needed to meet legal retention duties.
- Define behavior for partially completed appointments/orders when entitlement expires.
- A subscription downgrade must not silently destroy data or alter signed clinical records.

## Module dependency handling
For each module declare required dependencies and optional integrations. Activation validates dependencies and scope. Deactivation blocks new work according to effective time, but historic data remains accessible under permission/retention rules. Pending work must be resolved or grandfathered by approved policy.

## Limits and metering
Possible limits: doctors, staff seats, branches, monthly appointments, storage, device count (avoid product hard limits unless commercial policy requires them), API volume, messaging and document volume. Device architecture itself remains unbounded by hard-coded counts; pricing may have transparent commercial tiers.

## Platform owner tooling
Subscription timeline; current plan; active modules; limits/usage; invoice/payment history; grace/expiry dates; manual adjustments with reason and audit; tenant suspension controls; export/retention status.

## OPEN decisions
Plan catalog/prices; branch-vs-org entitlement scope; grace period; read-only policy; treatment of pending workflows; usage metering; taxes/refunds; 0.5% fee model remains legally/financially unresolved.
