# Lumora Healthcare

Documentation-first specification repository for the Lumora Healthcare platform.

> **Purpose:** Define the product, workflows, system architecture, data contracts, page inventory, Stitch design hand-off, quality gates and phased delivery plan before production implementation begins.

## Current status

- **Stage:** Requirements and architecture specification.
- **Production code:** Not started in this repository.
- **UI designs:** To be created in Stitch after the page inventory and page specifications are approved.
- **Implementation:** Must not begin until the relevant phase has an approved specification and design.

## Start here

1. Agent operating contract — AGENTS.md
2. Product charter — docs/00-governance/PRODUCT_CHARTER.md
3. Decision register — docs/00-governance/DECISION_REGISTER.md
4. Requirements traceability — docs/00-governance/REQUIREMENTS_TRACEABILITY.md
5. System architecture — docs/02-architecture/SYSTEM_ARCHITECTURE.md
6. Outpatient master workflow — docs/03-workflows/OUTPATIENT_MASTER_WORKFLOW.md
7. Emergency queue priority — docs/03-workflows/APPOINTMENT_QUEUE_AND_EMERGENCY_PRIORITY.md
8. Page inventory — docs/05-ui-stitch/PAGE_INVENTORY.md
9. Stitch workflow — docs/05-ui-stitch/STITCH_WORKFLOW_AND_HANDOFF.md
10. Phase roadmap and release gates — docs/09-delivery/PHASE_ROADMAP.md

## Core confirmed requirements

- One configurable, multi-tenant platform for clinics, polyclinics, diagnostic centres and hospitals.
- Each organization maintains its own patient record and unique patient ID. Phone number is a searchable contact field, not the patient identity.
- No AI clinical interpretation, diagnosis, recommendations or automated clinical decisions.
- Doctor appointments appear in the assigned doctor's queue automatically.
- Emergency appointments are pinned above routine waiting patients. Multiple emergency patients are ordered FIFO by emergency-queue entry time unless an authorized human explicitly changes priority; all overrides are audited.
- Doctor must review and sign a prescription before it can be routed to an integrated Pharmacy.
- If Pharmacy is enabled and configured for the branch, the signed medicine order is automatically handed to Pharmacy. Otherwise, Doctor/Front Desk can hand over the signed prescription and applicable consultation documents.
- Consultation charges and Pharmacy charges are separate financial concepts. Payment timing and combined-vs-separate checkout remain explicit decision items.
- Multiple fingerprint attendance terminals can be registered per organization/branch; raw biometric templates should remain on compatible devices where feasible.
- Professional documents must paginate, wrap and print correctly. No overlap or forced tiny text.
- All tenant isolation, role permissions and module entitlements are enforced server-side.
- Every implementation phase has acceptance tests and an approval gate.

## Repository structure

- docs/00-governance/ — product governance, decisions and traceability.
- docs/01-product/ — scope, organizations, roles and module catalog.
- docs/02-architecture/ — architecture, tenancy, domain model, events, security.
- docs/03-workflows/ — end-to-end workflows, queues, prescriptions, Pharmacy, billing and exceptions.
- docs/04-integrations/ — fingerprint devices, payments and messaging.
- docs/05-ui-stitch/ — design system, full page inventory, templates and Stitch hand-off.
- docs/06-data/ — logical data model and data lifecycle.
- docs/07-api/ — API and event contracts.
- docs/08-quality/ — test strategy, acceptance criteria and release gates.
- docs/09-delivery/ — phase roadmap and operating model.

## How decisions are represented

Each requirement is marked as one of:
- **CONFIRMED** — explicitly requested or accepted by the product owner.
- **PROPOSED** — a recommended design that still needs approval.
- **OPEN** — must be decided before the affected phase is implemented.
- **CONSTRAINT** — a non-negotiable safety, security or integrity rule.

Do not convert OPEN or PROPOSED items into assumed product behavior.

## Contribution rule

Read AGENTS.md and the relevant specifications before changing anything. Update documentation first when requirements or architecture change. Never silently alter a CONFIRMED requirement.
