# Lumora Healthcare — Master Engineering Specification Repository

This repository is the product, architecture, domain, workflow, database, API, integration, security, business-rule, testing, infrastructure and operations specification for Lumora Healthcare.

**This commit is a documentation-only engineering foundation. No production application code is being authorized by the presence of these files. Frontend page-by-page specifications, Stitch designs and visual exports are a separate later workstream.**

## Repository status
- A broad engineering-documentation set has been created and organized by domain.
- Core outpatient, Emergency FIFO, Prescription-to-Pharmacy, no-Pharmacy handover, multi-device fingerprint attendance, finance, diagnostics and hospital specialty scopes are documented.
- Database, API, integration, security, testing, deployment and operations standards are present.
- Some documents are architecture/contract baselines, not final vendor or technology implementations.
- Product-owner decisions remain in OPEN_DECISIONS_AND_BLOCKERS.md.
- Physical DB DDL, executable OpenAPI schemas, device-specific adapter contracts and numeric NFRs must be finalized before their corresponding implementation phases.
- No documentation can guarantee zero defects; use the required test, review and approval gates.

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
- Emergency ordering is not clinical triage; new Emergency does not automatically terminate a consultation in progress.
- Only a doctor-signed eligible prescription may auto-route to an active, configured in-house Pharmacy.
- Without Pharmacy, no Pharmacy order, invoice, inventory reservation, dispense or stock movement is created; Doctor/Front Desk can hand over signed prescription and applicable consultation documents.
- Consultation and Pharmacy invoices remain separate financial records.
- Multiple fingerprint terminals can be registered across branches/locations; no hard-coded technical device count.
- Prefer fingerprint matching/templates on the terminal; central Lumora stores authenticated punches and opaque employee-device mappings.
- Lab and Radiology are independent department workflows, not mandatory Pharmacy steps.
- Payment, invoice, clinical encounter, dispense, document handover and messaging are separate state machines.
- All tenant, branch, role and module entitlement checks are enforced server-side.
- Signed clinical and finalized financial records are versioned/traceable, not silently overwritten.
- Documents must wrap and paginate without overlap, clipping or unreadable shrinking.

## Main documentation map
- docs/00-governance — charter, glossary, decisions, change management, traceability, audits and blockers.
- docs/01-product — organization profiles, module catalogue, roles, subscriptions, commercial model and multi-branch operations.
- docs/02-architecture — system design, module boundaries, tenancy, auth, transactions, queues, time, reporting, security architecture and NFR.
- docs/03-modules — domain specifications for all core and optional hospital modules.
- docs/03-workflows — outpatient, appointment, Emergency, clinical, Pharmacy, billing, document and exception workflows.
- docs/04-workflows — cross-domain hand-offs such as Emergency, Prescription-to-Pharmacy, attendance-to-payroll, subscription and document delivery.
- docs/04-integrations and docs/07-integrations — provider/device integration specifications; see master index for ownership.
- docs/05-database — database design, dictionary, ERD, constraints and migration policy.
- docs/06-data — logical data model and data retention foundations.
- docs/06-api and docs/07-api — endpoint/event catalogues and API contract rules.
- docs/08-security — security, privacy, data classification, access review and incident response.
- docs/08-quality and docs/10-testing — quality strategy, E2E, fixtures, performance, CI and release gates.
- docs/09-business-rules — state machines, finance, Emergency, Pharmacy, attendance and entitlement rules.
- docs/09-delivery — phase roadmap, implementation workflow and technical decision records.
- docs/11-infrastructure — backup, environments, secrets and device edge network.
- docs/12-operations — production readiness, support, reconciliation, import/export and offboarding.
- docs/05-ui-stitch — selected theme and earlier page-planning artifacts; **frontend design/implementation is intentionally deferred to a later phase**.

## How to treat document status
CONFIRMED = owner-stated/approved requirement. PROPOSED = architecture recommendation awaiting approval. OPEN = decision required. CONSTRAINT = non-negotiable safety/security/integrity rule. DEFERRED = intentionally later. A file's presence does not mean every implementation detail inside it is finalized.

## No-guessing rule
When a field, workflow, legal interpretation, threshold, provider, hardware model or technology choice is absent or OPEN, the agent must stop the affected implementation slice, identify the gap and request a decision. It must not invent a value to make the code compile.
