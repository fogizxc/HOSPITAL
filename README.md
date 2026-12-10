# Lumora Healthcare — Specification Repository

This repository is the authoritative product and engineering specification for Lumora Healthcare. It is intentionally documentation-first. It does not contain production application code or approved Stitch designs yet.

## Current readiness
- Requirements/architecture foundation: created, then audited and expanded.
- Core outpatient flow: specified at workflow level.
- Emergency queue: specified at workflow level with FIFO.
- Fingerprint attendance: specified at module and device-integration level.
- Page inventory: created; **individual page specifications are not yet complete**.
- Stitch designs: **not yet created/approved**.
- Physical database schema and migrations: **not yet approved**.
- Detailed versioned API contracts: **not yet complete**.
- Production readiness: **NOT READY**.

Do not use this repository as permission to start building every module. Follow AGENTS.md and phase gates.

## Required reading order
1. AGENTS.md
2. docs/00-governance/PRODUCT_CHARTER.md
3. docs/00-governance/DECISION_REGISTER.md
4. docs/00-governance/DOCUMENTATION_COMPLETENESS_AUDIT.md
5. docs/00-governance/OPEN_DECISIONS_AND_BLOCKERS.md
6. Relevant workflow and module spec
7. Relevant page specification and approved Stitch reference
8. Relevant architecture, data and API contracts
9. Phase-specific tests and release gate

## Confirmed rules
- One configurable multi-tenant platform.
- Patient ID and record are organization-specific; phone is not identity.
- No AI clinical interpretation, diagnosis, recommendation, prescription authoring or autonomous triage.
- An assigned appointment appears automatically in the correct doctor's queue.
- Emergency waiting appointments appear above routine waiting appointments. Multiple emergencies are FIFO by server-recorded emergency queue-entry time: first remains #1, next becomes #2.
- A new emergency does not automatically interrupt a consultation already in progress.
- Only a doctor-signed eligible prescription may auto-route to an active, configured in-house Pharmacy.
- Without integrated Pharmacy, Doctor/Front Desk hand over signed prescription and consultation documents; no Pharmacy order, bill or stock movement is created.
- Consultation and Pharmacy invoices are separate records.
- Multiple fingerprint terminals per org/branch are supported.
- Documents must wrap and paginate without overlap or illegible shrinking.
- Tenant, branch, user permission and module entitlement are validated server-side.

## Directory map
- docs/00-governance — charter, decisions, traceability, completeness and blockers.
- docs/01-product — organization profiles, modules, roles, subscriptions.
- docs/02-architecture — system, tenancy/security, domain model, events, NFR, deployment, threat model, observability.
- docs/03-workflows — outpatient, appointment, emergency queue, clinical, Pharmacy, billing, documents and exceptions.
- docs/03-modules — Front Desk, diagnostics, attendance and hospital module scopes.
- docs/04-integrations — biometric devices, payments, WhatsApp.
- docs/05-ui-stitch — design system, page inventory, page specifications and Stitch hand-off.
- docs/06-data — conceptual model and migration/schema requirements.
- docs/07-api — API standards and concrete contracts.
- docs/08-quality — tests, security matrix, release gates and operations runbooks.
- docs/09-delivery — phase roadmap and definition of done.

## Status labels
CONFIRMED = owner-stated/approved. PROPOSED = recommendation not yet approved. OPEN = decision required. CONSTRAINT = must not be violated. DEFERRED = intentionally out of current release.
