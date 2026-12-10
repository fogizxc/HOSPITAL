# Patient Portal Domain Specification

## Status
Optional future channel; scope and authentication policy require approval. Patient portal pages are part of the later frontend-design phase, not current implementation scope.

## Capabilities
Patient/authorized guardian sign-in; view appointments; request bookings where enabled; view released documents; view payment/invoice history; update contact preferences; communication consent; request correction/export subject to policy.

## Access model
Portal identity links to one or more tenant-specific patient records only after verified linkage. A phone number alone is insufficient to link records. Guardian access requires explicit relationship/authority and effective dates. No cross-organization records are exposed without separately approved consent and interoperability model.

## Controls
MFA/verification options; short-lived sessions; record-level authorization; document download audit; sensitive record release rules; revoked guardian access; no unrestricted editing of clinical records.
