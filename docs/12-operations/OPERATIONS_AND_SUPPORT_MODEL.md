# Operations and Support Model

## Operational ownership
Define service owner for platform, database, object storage, queue/event infrastructure, payment, messaging, biometric adapters and customer support. Each dependency has support hours, severity and escalation path.

## Support tiers
Tier 1 handles user access/basic workflow and device connectivity checks using approved scripts. Tier 2 handles configuration, tenant/branch, integrations and reconciliation. Tier 3 handles engineering/data integrity/security incidents. Clinical decisions are referred to the provider's authorized clinical staff, not software support.

## Access
Support uses named accounts, MFA, least privilege and time-limited elevated access. Any tenant support access is purpose-bound and audited. No shared admin credentials.

## Maintenance
Patch OS/runtime/dependencies; rotate secrets; review privileged access; test backup; check device adapter versions; monitor storage and queue backlog; review failed payments/messages.

## Customer onboarding and offboarding
Document setup checklist, admin training, integration inventory, data export, retention/hold and credential revocation. Offboarding does not delete legally retained records.

## SLA
Support hours and response/restore targets remain commercial decisions and must be explicitly contracted. Do not make unsupported uptime promises.
