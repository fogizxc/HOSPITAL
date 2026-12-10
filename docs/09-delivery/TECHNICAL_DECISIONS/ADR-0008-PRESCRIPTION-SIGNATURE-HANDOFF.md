# ADR-0008: Signed Prescription Required for Pharmacy Handoff

Status: ACCEPTED PRODUCT REQUIREMENT.

## Decision
Only an explicitly doctor-signed immutable prescription version may create an internal Pharmacy work item. Routing is automatic only when Pharmacy is entitled, configured and selected as the in-house destination.

## Consequences
Prescription signing and Pharmacy routing are linked through durable event processing. Unsigned drafts and no-Pharmacy branches create no Pharmacy order, invoice or stock movement.
