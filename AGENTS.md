# Agent Operating Contract — Lumora Healthcare

## Mission and authority
Build only from approved specifications in this repository. These documents are the product contract. Do not infer missing workflows from generic hospital software patterns. Requirements are classified as CONFIRMED, PROPOSED, OPEN or CONSTRAINT. Never implement an OPEN item as if approved. If documents conflict, stop, identify both locations and request resolution. A coding agent cannot approve product decisions or release gates.

## Mandatory reading order
Read README.md, this file, the decision register, the relevant workflow, module spec, page spec and approved Stitch reference, domain/API contract, and phase acceptance criteria before implementation. If any required artifact is absent, stop that slice and report the missing artifact.

## Clinical safety constraints
- No AI diagnosis, symptom interpretation, clinical recommendations, prescription generation, report interpretation, autonomous triage or clinical decisions.
- Optional speech-to-text is literal transcription only; a clinician must review, edit and sign.
- Never auto-sign a clinical note, report, prescription or discharge summary.
- Never route an unsigned prescription to Pharmacy.
- Emergency ordering is a queue feature, not clinical triage. v1 is FIFO within the emergency group. A human override requires permission, reason and audit.

## Non-negotiable workflow invariants
- Patient identity is organization-specific; phone is not a patient key.
- A created appointment automatically appears in the assigned doctor's queue.
- Emergency waiting patients are shown above routine waiting patients in that doctor's queue. Existing emergency stays #1; the next emergency becomes #2 by FIFO queue-entry time.
- A new emergency does not forcibly interrupt an active consultation.
- Pharmacy routing occurs only after doctor signature and only where the branch has an active, configured in-house Pharmacy destination.
- If Pharmacy is absent/disabled, no Pharmacy order, invoice, stock reservation, dispense or inventory movement is created.
- Consultation and Pharmacy invoices remain separate records.
- Payment, invoice, consultation, dispensing, document handover and WhatsApp delivery are separate state machines.
- Messaging failure never rolls back a business transaction.
- Multiple fingerprint devices are supported per tenant/branch. Punch events are deduplicated.
- Tenant, branch, permission and module-entitlement checks are enforced server-side for requests, jobs and events.

## Engineering rules
- Preserve module boundaries and data ownership.
- Put business rules in testable application/domain services, not UI components.
- Use typed API/event contracts and validate all external input.
- Use transactions for atomic changes; use a transactional outbox for reliable downstream events.
- Use idempotency keys and unique constraints for retryable operations.
- Never trust browser success as proof of payment or signature.
- Never log secrets, clinical content unnecessarily or biometric templates.
- Do not hard-code tenant IDs, branch IDs, module states, device counts, tax values or statuses.
- Use versioned migrations and document rollback.
- No AI/LLM SDKs or AI services.

## Stitch and UI rules
Every implemented page must map to a page ID in PAGE_INVENTORY, have a page specification and use its approved Stitch artifact. Do not invent fields, actions, dialogs or routes. Include loading, empty, error, disabled-module, permission-denied, stale/offline, validation and success states as appropriate. Use synthetic data only in design artifacts.

## Phase control
A phase starts only after entry criteria and design approvals. It completes only after required code, tests, tenant/permission tests, documentation, manual acceptance and owner approval. Compilation alone is not acceptance.

## Required task report
Report specs read, files changed, behavior implemented, tests and results, acceptance criteria status, open decisions and documentation updates. Never claim completion without evidence.
