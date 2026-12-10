# Lumora Healthcare — Master Engineering Specification Repository

This repository is the product, architecture, domain, workflow, database, API, integration, security, business-rule, testing, infrastructure and operations specification for Lumora Healthcare.

**Owner authorization (10 December 2026): Phase 1 — Platform Foundation is authorized to begin. This repository still has no production application code. The 178-screen Stitch export is a static design reference; implement only the phase-gated scope in AGENT_START_HERE.md.**

## Original engineering baseline snapshot (historical commit)
- The initial engineering expansion contained 161 Markdown files at commit 0ac221b36397132707accb0bbbc7c115164056bc. Subsequent commits add Stitch handoff, coding-agent instructions, Phase 1 contracts and readiness reports; the historical count is not the current repository file count.
- Core outpatient, Emergency FIFO, Prescription-to-Pharmacy, no-Pharmacy handover, multi-device fingerprint attendance, finance, diagnostics and hospital specialty scopes documented.
- Database, API, integration, security, testing, deployment and operations standards included.
- The previous page inventory and 14 initial page-spec records remain from earlier commits; no new frontend page specifications or Stitch designs were added in the engineering-documentation expansion.
- Some files are architecture/contract baselines, not final vendor or technology implementations.
- Product-owner decisions remain in OPEN_DECISIONS_AND_BLOCKERS.md.
- Physical DB DDL, executable OpenAPI schemas, device-specific adapter contracts and numeric NFRs must be finalized before their implementation phases.
- Documentation cannot guarantee zero defects; test, review and approval gates are mandatory.

## Mandatory reading order
1. AGENTS.md
2. docs/00-governance/MASTER_SPECIFICATION_INDEX.md
3. docs/00-governance/PRODUCT_CHARTER.md
4. docs/00-governance/DECISION_REGISTER.md
5. docs/00-governance/OPEN_DECISIONS_AND_BLOCKERS.md
6. Relevant module and workflow specifications
7. Relevant data, API, event and integration specifications
8. Relevant security/privacy and business rules
9. Relevant tests, release gate and phase definition of done

## Confirmed product invariants
- One configurable multi-tenant platform for clinic, polyclinic, diagnostic centre and hospital organizations.
- Each organization owns its patient record and patient ID; phone is a mutable contact/search field, not identity.
- No AI diagnosis, symptom interpretation, clinical recommendation, prescription generation, report interpretation or autonomous triage.
- A routine appointment appears automatically in the assigned Doctor workspace; routine queue entry is created on check-in.
- An Emergency appointment/visit for a selected doctor enters that doctor's Emergency queue immediately when created or marked Emergency. Emergency entries are FIFO by server-recorded queue-entry time; first stays #1, next is #2, and all Emergency waiting entries remain above Routine.
- Emergency ordering is not clinical triage; a new Emergency does not automatically terminate a consultation in progress.
- Only a doctor-signed eligible prescription may auto-route to an active, configured in-house Pharmacy.
- Without Pharmacy, no Pharmacy order, invoice, inventory reservation, dispense or stock movement is created; Doctor/Front Desk can hand over signed prescription and applicable consultation documents.
- Consultation and Pharmacy invoices are separate financial records.
- Multiple fingerprint terminals can be registered across branches/locations; no hard-coded technical device count.
- Prefer fingerprint matching/templates on the terminal; central Lumora stores authenticated punches and opaque employee-device mappings.
- Lab and Radiology are independent department workflows, not mandatory Pharmacy steps.
- Payment, invoice, clinical encounter, dispense, document handover and messaging are separate state machines.
- All tenant, branch, role and module entitlement checks are enforced server-side.
- Signed clinical and finalized financial records are versioned/traceable, not silently overwritten.
- Documents must wrap and paginate without overlap, clipping or unreadable shrinking.

## Main documentation map
- docs/00-governance — charter, glossary, decisions, change management, traceability, audit and blockers.
- docs/01-product — organization profiles, module catalogue, roles, subscriptions, commercial model and multi-branch operations.
- docs/02-architecture — system design, module boundaries, tenancy, auth, transactions, realtime queues, time, reporting, security architecture and NFR.
- docs/03-modules — domain specifications for core and optional hospital/specialty modules.
- docs/03-workflows and docs/04-workflows — outpatient, appointment, Emergency, clinical, Pharmacy, billing, documents and cross-domain hand-offs.
- docs/04-integrations and docs/07-integrations — fingerprint, payment, WhatsApp, DICOM/PACS, printing, scanner, email and SMS.
- docs/05-database and docs/06-data — database design, field dictionary, ERD, constraints, migrations and logical data model.
- docs/06-api and docs/07-api — endpoint/event catalogues and API contract rules.
- docs/08-security — security, privacy, data classification, access review and incident response.
- docs/08-quality and docs/10-testing — quality strategy, E2E, fixtures, performance, CI and release gates.
- docs/09-business-rules — state machines, finance, Emergency, Pharmacy stock, attendance and entitlement rules.
- docs/09-delivery — phase roadmap, implementation workflow and technical decision records.
- docs/11-infrastructure — backup, environments, secrets and device edge network.
- docs/12-operations — production readiness, support, reconciliation, import/export and offboarding.
- docs/05-ui-stitch — selected theme and earlier page-planning records; further frontend page design/implementation is intentionally deferred.

## Status labels
CONFIRMED = owner-stated/approved requirement. PROPOSED = architecture recommendation awaiting approval. OPEN = decision required. CONSTRAINT = non-negotiable safety/security/integrity rule. DEFERRED = intentionally later. A file's presence does not mean every implementation detail is finalized.

## No-guessing rule
When a field, workflow, legal interpretation, threshold, provider, hardware model or technology choice is absent or OPEN, the agent must stop the affected implementation slice, identify the gap and request a decision. It must not invent a value to make code compile.


## Coding-agent start instructions

Start at [AGENT_START_HERE.md](AGENT_START_HERE.md). Phase 1 is authorized; later phases require acceptance and explicit owner authorization. The selected stack is in [TECH_STACK_DECISION.md](docs/09-delivery/TECH_STACK_DECISION.md), first-release defaults are in [FIRST_RELEASE_SCOPE_AND_EXECUTION_DEFAULTS.md](docs/01-product/FIRST_RELEASE_SCOPE_AND_EXECUTION_DEFAULTS.md), and Phase 1 contracts/tasks are in docs/09-delivery/.

## Frontend design and readiness handoff

The Stitch screen export is a static prototype reference. See:

- [design.md](design.md) — shared visual system, screen scope, component rules, workflow constraints and frontend handoff.
- [Backend and integration readiness audit](docs/12-operations/BACKEND_INTEGRATION_READINESS.md) — repository/export evidence, contract gaps and verification programme.
- [Production readiness audit](docs/12-operations/PRODUCTION_READINESS_AUDIT.md) — current NO-GO assessment and evidence required for release.

The source HTML export is not a production frontend and is not connected to a backend. Store the reviewed Stitch ZIP under the design export location when it is added to the repository; its presence alone does not change backend or production readiness.
