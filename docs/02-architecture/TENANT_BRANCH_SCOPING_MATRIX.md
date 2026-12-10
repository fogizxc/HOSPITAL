# Tenant and Branch Scoping Matrix

## Rule
All business records are tenant-scoped. Operational records are branch-scoped where a physical branch or service location is relevant. Authorization is based on authenticated membership and explicit scope, never on a raw client-supplied tenant identifier.

| Record family | Tenant scope | Branch scope | Cross-branch access |
|---|---|---|---|
| Organization, subscription | Required | No | Owner/platform policy |
| User identity | Global account | Through memberships | Explicit memberships |
| Patient | Required | Registration branch metadata | Controlled by tenant policy |
| Appointment/queue/encounter | Required | Required | Provider/role-specific |
| Prescription | Required | Origin branch | Explicit authorized care team |
| Pharmacy order/stock | Required | Pharmacy destination | Only configured central Pharmacy |
| Lab/Radiology order | Required | Performing branch | Only configured central service |
| Invoice/payment | Required | Origin/service branch | Finance permission |
| Attendance device/punch | Required | Device's registered branch | HR cross-branch permission |
| Employee | Required | Home branch plus assignments | HR permission |
| Document | Required | Source branch | Same authorization as source record |
| Audit | Required | Optional target branch | Restricted audit roles |

## Data access checklist
- Resolve tenant from session/membership.
- Validate branch belongs to tenant.
- Validate actor branch membership or explicitly granted multi-branch permission.
- Validate target record belongs to tenant and branch scope.
- Apply record-level restrictions.
- Apply module entitlement for write operations.
- Apply field-level masking/permission.
- Audit sensitive access and exports.

## Cross-branch operations
Central Pharmacy, central Lab, roaming doctors, shared attendance terminals and group-level reports require explicit mappings and authority. Do not silently infer a shared service from common ownership.

## Tests
Every repository/data access method must be covered for tenant scoping. Include guessed IDs, altered branch IDs, nested resources, exports, background events, realtime channels and document URLs.
