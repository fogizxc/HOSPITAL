# Decision Register

The register is authoritative. Add a dated change record for each owner decision. Code-agent proposals are not approvals.

| ID | Topic | Status | Current rule |
|---|---|---|---|
| DEC-001 | Platform model | CONFIRMED | One configurable multi-tenant platform |
| DEC-002 | Patient identity | CONFIRMED | Separate patient identity per organization |
| DEC-003 | Phone number | CONFIRMED | Contact/search only, never permanent identity |
| DEC-004 | Clinical AI | CONSTRAINT | No AI clinical interpretation or decisions |
| DEC-005 | Front Desk entry | CONFIRMED | Standard outpatient flow starts at Front Desk |
| DEC-006 | Doctor queue | CONFIRMED | Appointment appears automatically for assigned doctor |
| DEC-007 | Emergency priority | CONFIRMED | Emergency waiting entries above routine waiting entries |
| DEC-008 | Emergency queue insertion/order | CONFIRMED | When an appointment/visit is created or marked as Emergency for a doctor, create/activate its queue entry immediately; Emergency entries are FIFO by server-recorded queue-entry time. First stays #1, next becomes #2 |
| DEC-009 | Emergency override | PROPOSED | Authorized human override with reason and audit; owner/clinical governance approval required |
| DEC-010 | Active consultation | PROPOSED | Do not forcibly interrupt; alert doctor and keep Emergency at top of waiting list |
| DEC-011 | Prescription signature | CONSTRAINT | Unsigned prescription cannot route to Pharmacy |
| DEC-012 | Pharmacy optionality | CONFIRMED | Entitlement and configured branch destination determine availability |
| DEC-013 | Pharmacy hand-off | CONFIRMED | Signed eligible prescription routes automatically to in-house Pharmacy |
| DEC-014 | No Pharmacy path | CONFIRMED | Doctor/Front Desk gives signed prescription and consultation documents; no Pharmacy transaction |
| DEC-015 | Lab/Radiology | CONFIRMED | Separate department workflows; not forced through Pharmacy |
| DEC-016 | Invoices | CONFIRMED | Consultation and Pharmacy invoices remain separate |
| DEC-017 | Consultation payment timing | OPEN | Booking, check-in or post-consultation |
| DEC-018 | Pharmacy checkout | OPEN | Separate payments or combined checkout against separate invoices |
| DEC-019 | Fingerprint attendance | CONFIRMED | Multiple devices per org/branch; no hard-coded count |
| DEC-020 | Biometric template storage | PROPOSED | Prefer on-device templates and central punch events only; validate hardware/legal basis |
| DEC-021 | WhatsApp | CONFIRMED | Delivery channel only; failure never reverses transaction |
| DEC-022 | Documents | CONSTRAINT | Dynamic pagination, wrapping, readable print |
| DEC-023 | Subscription expiry | CONSTRAINT | Retained records are not deleted |
| DEC-024 | 0.5% commercial model | OPEN | Legal/financial review required; not implementation requirement |
| DEC-025 | Stitch-first design | CONFIRMED | Design pages in Stitch, commit approved artifacts and specs, then implement |
| DEC-026 | Phase 1 implementation authorization | CONFIRMED | Begin Phase 1 Platform Foundation only using AGENT_START_HERE.md and PHASE_1_BUILD_BRIEF.md. Phases 2–10 remain gated by acceptance evidence and explicit owner authorization; production deployment is not authorized. |

## Decision change record template
Date; decision ID; old rule; new rule; approver; reason; impacted workflows/pages/entities/APIs/tests; migration impact; rollout/backward-compatibility notes.
