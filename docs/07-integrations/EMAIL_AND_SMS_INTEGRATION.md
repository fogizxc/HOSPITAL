# Email and SMS Integration

## Purpose
Provide provider-neutral adapters for appointment notices, account/security messages and optional document-ready notifications. Provider selection remains open.

## Provider contract
Record provider, tenant/account mapping, sender identity, template/message ID, delivery callbacks, rate limits, cost, retry policy, region, retention, opt-out and webhook security.

## Sending
Create message job from approved business event; validate recipient and consent; render approved template; submit with idempotency key; store provider reference; process status callback; retry transient errors; surface failures.

## Security
Do not include sensitive clinical details in SMS/email body by default. Use authenticated short-lived document links only if delivery of a document is approved. Avoid permanent public URLs and open redirects.

## Reliability and independence
Notification failure does not block appointment creation, clinical workflow, invoice or payment. Prevent retry storms and duplicate sends. Respect suppression and opt-out rules.

## Acceptance
Provider failure/retry; duplicate callback; invalid recipient; opt-out; tenant isolation; signed link expiry; no sensitive text in logs.
