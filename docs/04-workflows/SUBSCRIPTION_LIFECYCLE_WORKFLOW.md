# Subscription and Entitlement Lifecycle Workflow

## Lifecycle
Trial/onboarding → active → past_due → grace → restricted/suspended → renewed/reactivated or cancelled/expired. Exact timing, access restriction and billing policy remain open.

## Activation
Order/contract recorded; subscription invoice/payment verified as applicable; entitlement rows become active at effective time; dependent modules are validated; tenant admin notified.

## Upgrade/downgrade
Change plan/modules/limits with effective date, proration policy and audit. Downgrade must identify active users/branches/modules exceeding limits; never silently delete records.

## Failed renewal/expiry
Notify owner; enter approved grace; restrict new operations only according to policy. Preserve patient, clinical, prescription, invoice, payment, attendance and audit history. Provide export/read-only access as legally and contractually required.

## Module deactivation
Stop new operations after effective time. Pending appointments, prescriptions, Pharmacy orders, lab samples and invoices must be resolved or safely grandfathered according to a per-module policy. Never orphan active work.

## Acceptance
Entitlement checks server-side; no feature access after restriction beyond allowed grace; no data deletion; pending workflow handling; clear audit and customer notice.
