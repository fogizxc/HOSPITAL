# Platform and Tenant Administration Specification

## Platform responsibilities
Tenant onboarding/suspension, subscription/entitlement administration, platform health, integration support, support access governance, incident management and platform-level configuration. Platform role does not automatically grant access to patient or clinical records.

## Tenant onboarding
Create tenant; identify owner; configure organization profile; create initial branch; set timezone/locale/currency; create departments/services; invite admin; assign roles; configure entitlements; configure documents and integrations; validate onboarding; activate.

## Admin separation
Platform Admin operates platform-wide controls. Organization Owner controls organization settings. Hospital Admin controls branch/department operational settings. Clinical/finance actions require their own permissions.

## Support access
Exceptional break-glass support requires purpose, ticket/reference, tenant approval where required, time-limited grant, minimum scope, visible banner and audit. No hidden universal backdoor.

## Tenant lifecycle
trial/onboarding → active → past_due/grace → restricted/suspended → cancelled/expired, according to approved commercial policy. Preserve retained records and export rights. Pending work must be resolved safely before disabling dependent operations.

## Audit
All tenant creation, owner change, admin impersonation/support access, entitlement adjustment, data export and suspension/restore must be audited.
