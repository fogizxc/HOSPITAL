# ADR-0002: Tenant-Scoped Patient Identity

Status: ACCEPTED AS PRODUCT REQUIREMENT; physical schema details pending.

## Decision
Every organization owns its own patient record and patient number. Phone/email are mutable contact attributes, not global identity. No automatic cross-organization merge.

## Rationale
Families may share phones, contact details change and records must remain under each provider's control.

## Consequences
Patient search/duplicate resolution is tenant-local. Cross-organization record sharing requires a separate consent/legal architecture and is not part of this product scope.
