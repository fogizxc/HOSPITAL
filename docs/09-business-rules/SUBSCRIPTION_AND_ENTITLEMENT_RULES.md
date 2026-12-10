# Subscription and Entitlement Business Rules

## Entitlement decision
A user action is permitted only when tenant status permits it, module entitlement is active at required scope, branch is included, role permission is granted and resource state permits action.

## Module change
Activation/deactivation is versioned and effective-dated. Dependency checks happen before activation. Any pending workflow is assessed before deactivation.

## Expiry
No deletion of retained records. Restrict new write operations only according to approved grace/read-only policy. Existing prescriptions/orders/admissions must follow module-specific transition plan.

## Limits
Doctor/staff/branch/usage/storage/device limits are business policy. Do not hard-code as architectural limits. Device count has no hard-coded technical cap; any commercial cap is separately disclosed and configurable.

## Metering
Usage counter must be traceable, reset period clear and idempotent. Do not count duplicate retries as new usage.

## Pricing
Plan prices, GST, billing period, proration, renewal and refunds require owner and finance/legal approval. 0.5% transaction pricing remains OPEN.
