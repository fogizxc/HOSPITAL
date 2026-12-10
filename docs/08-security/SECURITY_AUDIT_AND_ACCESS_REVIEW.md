# Security Audit and Access Review

## Audit scope
Authenticate/sign-in; patient read/update/merge; clinical read/sign/amend; Emergency designation/override; Pharmacy receipt/dispense/return; report authorization; invoice/payment/refund; stock adjustment; attendance mapping/correction; user/role change; subscription/entitlement; document view/export; integration credential rotation; support/break-glass access.

## Audit event fields
Event ID; tenant/branch; actor; acting role; action; target type/ID; timestamp; source; result; reason; correlation; previous/new state reference where appropriate. Avoid duplicating full clinical text or secrets.

## Tamper resistance
Audit store is append-only or tamper-evident under approved architecture. Application users cannot edit audit. Audit access and exports are separately audited. Retention is defined.

## Access review
Organization owner reviews users/roles/branches periodically and when employees exit. Platform team reviews privileged access. Remove stale memberships and revoke sessions. Review device credentials and provider tokens.

## Alerts
Unusual patient export; repeated failed login; cross-tenant denial spike; unexpected role privilege; mass document downloads; payment anomaly; device authentication failures; unusual attendance corrections; Emergency priority overrides.

## Acceptance
Sensitive actions generate audit; ordinary users cannot alter it; actor/scope is preserved; exports are logged; access revocation takes effect within approved target.
