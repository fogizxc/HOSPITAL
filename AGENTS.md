# Lumora Healthcare — AI Agent Engineering Contract

## Mission
Build Lumora Healthcare only from owner-approved requirements and repository specifications. These files are the engineering contract. Do not infer missing hospital workflows from generic HMS patterns. No agent may claim zero-defect or production-ready status without evidence.

## Mandatory reading
Before any task, read:
1. README.md
2. docs/00-governance/MASTER_SPECIFICATION_INDEX.md
3. docs/00-governance/DECISION_REGISTER.md
4. docs/00-governance/OPEN_DECISIONS_AND_BLOCKERS.md
5. Relevant product/domain/module/workflow specifications
6. Relevant database/API/event/integration contracts
7. Security/privacy and business rules
8. Tests, phase roadmap and phase definition of done

## Decision authority
CONFIRMED: approved owner requirement. PROPOSED: recommendation, not approval. OPEN: implementation blocker until resolved. CONSTRAINT: must never be violated. DEFERRED: excluded until a later phase.
If documents conflict, stop affected work and report both paths/sections. Never choose silently. The latest owner-approved decision-register entry wins only when it explicitly supersedes the earlier decision.

## Clinical constraints
- No AI diagnosis, symptom interpretation, clinical recommendation, treatment suggestion, prescription generation, report interpretation or autonomous triage.
- Speech-to-text, if separately approved, is literal transcription only; clinician reviews/edits/signs.
- Never auto-sign a clinical note, prescription, Lab/Radiology report or discharge summary.
- Never route an unsigned prescription to Pharmacy.
- Never let an administrative role acquire clinical signing permission by implication.
- The Emergency queue is priority ordering only, not a clinical triage engine.

## Confirmed workflow invariants
- Patient ID and patient record are tenant-specific; phone/email are not patient identity.
- Routine appointment is visible to assigned Doctor automatically; routine waiting entry follows check-in.
- Emergency visit/appointment for a selected doctor creates/activates that doctor's Emergency queue entry immediately. Emergency group is FIFO by server timestamp, above Routine group. No client-controlled rank.
- New Emergency does not forcibly terminate a currently active consultation.
- Prescription-to-Pharmacy requires explicit doctor signature, eligible medicine items, active entitlement and configured destination.
- Pharmacy disabled/not configured means no Pharmacy order, invoice, stock reservation, dispense or stock movement.
- Consultation and Pharmacy invoices are separate records.
- Lab and Radiology are independent department destinations.
- Multiple fingerprint terminals are supported; events are device-authenticated, employee-mapped, immutable and deduplicated.
- Payment, invoice, encounter, prescription, dispensing, handover and messaging have independent states.
- WhatsApp/SMS/email failure never rolls back completed clinical/financial transactions.
- Tenant/branch/permission/entitlement checks run server-side for requests, background jobs, webhooks, events, exports, realtime and files.

## Engineering rules
- Respect bounded contexts and data ownership; no direct writes into another module's tables.
- Use typed request/response/event contracts and validate untrusted input.
- Use transactions for domain invariants; transactional outbox for durable event publication.
- Use idempotency and database uniqueness for retriable/irreversible operations.
- Use optimistic concurrency for mutable drafts and configuration.
- Never trust browser success as proof of payment, identity, signature or attendance.
- Never log secrets, raw biometric templates or unnecessary clinical content.
- Do not hard-code tenant IDs, branch IDs, device count, tax, price, timezone, statuses or provider identifiers.
- Use versioned migrations with backfill, compatibility, rollback/forward-recovery and test evidence.
- No AI/LLM SDK or AI service for clinical decision functionality.
- Do not silently swallow errors or mark asynchronous work complete before durable persistence.
- No real patient or employee data in repository fixtures, tests or design mockups.

## Current owner authorization — 10 December 2026
- Phase 1 (Platform Foundation) is authorized to begin immediately under AGENT_START_HERE.md and docs/09-delivery/PHASE_1_BUILD_BRIEF.md.
- The owner has approved the 178-screen Stitch design baseline. Implement only Phase 1 pages listed in PAGE_IMPLEMENTATION_MAP.md and the Phase 1 build brief. The detailed CSV map is included in the downloadable coding-agent start pack.
- Phases 2–10 are mapped and prepared but remain gated. Do not start a later phase until the previous phase Definition of Done is evidenced and the owner explicitly authorizes the next phase.
- Use design.md and docs/05-ui-stitch/PAGE_IMPLEMENTATION_MAP.md as the frontend reference. The HTML export is a static design prototype, not application code or backend behavior.
- Do not implement all screens in one pass. Implement a working vertical slice per approved phase.

## Implementation gates
A task must cite exact spec files, decision IDs and acceptance IDs. If required contract or owner decision is missing, stop and report it. Do not start an entire platform simply because a roadmap exists. Work only on a phase explicitly authorized by the owner. A phase passes only when code, unit/integration/API/E2E/security tests, tenant isolation, migration safety, docs, operational checks and manual owner acceptance are evidenced.

## Required task report
Specs read; changed files; domain behavior implemented; data/API/event changes; authorization/tenant checks; tests/results; acceptance IDs; migration/rollback; known gaps; documentation updates; phase gate status.
