# LUMORA HEALTHCARE — DESIGN SYSTEM & FRONTEND HANDOFF

**Document status:** Owner-facing design baseline; implementation handoff reference  
**Reviewed:** 10 December 2026  
**Project:** Lumora Healthcare — Multi-tenant Hospital Management System  
**Screen source:** Stitch export supplied for this review  
**Authority:** `docs/build/DECISIONS.md` takes precedence. This file is the visual reference; screen behaviour comes from `docs/build/`.

## 1. Purpose and boundaries

This document translates the supplied Stitch screens and the Lumora Healthcare engineering baseline into a single frontend design reference. It defines the visual system, application shell, screen inventory, reusable components, interaction expectations, accessibility and responsive rules, workflow boundaries, and engineering handoff requirements.

The Stitch export is a static HTML prototype. A visible button, form, queue badge, payment status or navigation link is not evidence that the corresponding domain operation, authorization, persistence or integration exists. The HTML files must be implemented against approved backend contracts.

This document does not approve clinical workflows, financial policies, providers, hardware models, legal interpretations or unresolved product decisions. The engineering specifications remain authoritative.

## 2. Verified screen scope

The supplied source archive contains 178 HTML files: 167 generated Page-ID screens and 11 retained named core screens.

| Screen group | Count | IDs |
|---|---:|---|
| Existing core screens | 11 | Named core screens |
| Global & Platform | 12 | AUTH, GLOBAL, SA |
| Organization Administration | 14 | ORG |
| Patient & Front Desk | 16 | FD |
| Doctor Workspace | 14 | DOC |
| Pharmacy | 15 | PH |
| Finance | 10 | FIN |
| HR & Biometric Attendance | 15 | HR |
| Laboratory | 10 | LAB |
| Radiology | 10 | RAD |
| IPD | 10 | IPD |
| Nursing | 7 | NUR |
| Emergency & ICU | 7 | ER, ICU |
| Operating Theatre | 6 | OT |
| Inventory & Procurement | 10 | INV |
| Insurance & TPA | 6 | INS |
| Patient Portal | 5 | PAT-PORTAL |
| **Total** | **178** | **167 IDs + 11 core screens** |

The retained core screens are Hospital Overview Dashboard, Patient Records, Appointments, Doctor Schedules, Ward & Bed Manager, Pharmacy, Laboratory, Radiology, Billing, Analytics and Administration.

The packaged export contains SCREEN_MANIFEST.csv. Preserve every exact Page ID when creating a route, page component, test case or implementation ticket. Do not merge or remove screens merely because their layouts are similar. A screen can be marked DEFERRED for a release only through an explicit scope decision.

## 3. Visual design system

### 3.1 Design principles

The product should feel premium, calm, clinically precise, trustworthy and efficient under operational pressure. Favor clear hierarchy, readable dense data, consistent spacing, restrained borders and purposeful interaction over decoration.

Do not use generic dashboards as a substitute for task-specific information architecture. Use tables for records, queues for waiting lists, timelines for chronology, calendars for scheduling, detail views for review and forms for data entry. Use charts only where the metric and decision it supports are clear.

### 3.2 Color tokens

| Token | Hex | Intended use |
|---|---|---|
| Healing Teal | #0D9488 | Brand, primary action, active navigation |
| Trust Blue | #0284C7 | Informational and secondary emphasis |
| Calm Mint | #10B981 | Success, completion, positive state |
| Warm Coral | #F43F5E | Emergency, critical and destructive states only |
| Soft Cloud | #F8FAFC | Application canvas |
| White | #FFFFFF | Cards, forms and data surfaces |
| Main text | #0F172A | Primary content |
| Secondary text | #475569 | Supporting content |
| Muted text | #64748B | Metadata |
| Border | #E2E8F0 | Dividers and outlines |
| Subtle surface | #F1F5F9 | Muted panels |

Color is never the only status signal. Pair color with a text label and meaningful icon. Coral is not a generic accent.

### 3.3 Typography

- Plus Jakarta Sans: page titles, major headings and display metrics.
- Inter: body copy, navigation, labels, tables, form controls and dense operational text.
- Use tabular numerals for money, counts, tokens, bed identifiers and timestamps.
- Avoid reducing font size to force content into a fixed card. Allow content to wrap and layouts to grow.

### 3.4 Surface and layout rules

- Use a Soft Cloud application canvas with white content surfaces.
- Use consistent page gutters, section spacing, table density and form rhythm.
- Prefer subtle borders over heavy shadows.
- Use radius consistently; do not place every piece of information inside a separate card.
- Keep the primary action visually clear and place secondary/destructive actions according to risk.
- Preserve adequate whitespace without wasting space in operational screens.

## 4. Application shell and context

Every staff page must clearly preserve:
- Current organization.
- Current branch and, where relevant, department/room/counter.
- Signed-in user and active role.
- Page title and breadcrumb.
- Role-scoped navigation.
- Notification and profile/security access.
- Current patient/encounter context when the workflow is patient-specific.

Changing branch must not silently change the patient, appointment or encounter being acted on. Show context explicitly and validate scope server-side.

The patient portal is a separate patient-facing experience and must not inherit staff navigation.

## 5. Reusable component standards

Build shared implementation components rather than copying one-off HTML patterns into each React page.

### Navigation
- Staff application shell, sidebar, mobile/tablet drawer, top bar, breadcrumbs, organization/branch selector, notifications and profile menu.
- Navigation is permission- and entitlement-aware. A hidden menu is not an authorization boundary.

### Data display
- Data table with sorting, filtering, pagination, column visibility where justified, loading, empty and error states.
- Queue list with server-owned order and visible status/time metadata.
- Timeline for immutable chronological events and amendments.
- Calendar and schedule components with timezone context.
- KPI cards and charts only for grounded metrics.
- Patient identity/context header with tenant-safe patient number and encounter reference.

### Forms and actions
- Labeled inputs, selects, date/time controls, validation summary, inline errors and explicit required indicators.
- Save draft, submit, sign, finalize, dispense, refund and delete are distinct actions with role checks and confirmation where risk warrants.
- Do not imply that a form was saved until the backend confirms durable success.
- Prevent duplicate submissions with server-side idempotency for retriable or irreversible operations.

### Feedback
- Loading skeletons, empty states, recoverable errors, permission denied, module unavailable, policy not configured, success confirmation and retry affordances.
- Show a correlation/reference ID for supportable failures where appropriate; do not expose stack traces or patient secrets.
- Separate operational state from delivery state and payment state.

### Clinical and operational components
- Patient identity header, allergy/context alert, appointment status, Emergency queue indicator, encounter state, prescription version/signature state, Lab/Radiology status, bed occupancy, medication administration, batch/expiry, attendance-device health and document handover status.

## 6. Screen-specific behavior and design constraints

### Patient identity
Patient IDs and records are tenant-specific. Phone is a mutable contact/search field, not global identity. Never auto-merge cross-organization patients. Show the organization and patient record context clearly.

### Appointments and queues
Routine appointment visibility and routine queue entry are separate events; routine waiting entry occurs on check-in. Emergency visit/appointment for a selected doctor enters that doctor's Emergency queue immediately at creation or marking Emergency. Emergency entries are FIFO by server-recorded queue-entry timestamp and rank ahead of Routine. The browser must not calculate or submit authoritative rank. Emergency is queue ordering, not clinical triage. A new Emergency must not automatically terminate an active consultation.

### Doctor and clinical records
Clinical notes and prescriptions must distinguish draft, signed and amended versions. Never auto-sign. Clinical signing is a privileged action and must be attributable to an authenticated clinician. No AI diagnosis, symptom interpretation, clinical recommendation, prescription generation, report interpretation or autonomous triage is allowed.

### Prescription and Pharmacy
Only an explicitly signed eligible prescription version may route to an active, configured in-house Pharmacy. Signed prescriptions are immutable. A pharmacist cannot edit the doctor's signed prescription. Prescribed quantity and dispensed quantity are separate. Without Pharmacy entitlement/configuration, do not create or imply Pharmacy order, invoice, reservation, dispense or stock movement; provide the approved prescription/document handover path. Consultation and Pharmacy invoices remain distinct records.

### Lab and Radiology
These are independent department workflows. Preserve order, sample/study, worklist, result/report, authorization and delivery states. Do not require a Pharmacy step.

### Finance and payments
Invoice, payment attempt, verified payment, refund/credit, reconciliation, encounter, dispense and messaging have separate state machines. A browser redirect is not proof of payment. Display payment as successful only after trusted server-side verification. Messaging failure must not reverse completed financial or clinical transactions.

### HR and biometric attendance
Support arbitrary fingerprint terminal counts across locations. Display terminal health, sync status, employee mapping and quarantined unknown punches. Deduplicate vendor events. Do not expose or store raw fingerprint templates in the central application UI.

### Documents
Prescription, report, invoice and discharge outputs must wrap and paginate. Use dynamic row heights and repeating headers where appropriate. Support configured A4 and thermal output. Avoid clipping, overlaps and unreadable font reduction. Physical handover and digital messaging delivery are different records and states.

### Subscription and entitlement
A disabled/unavailable module must not expose active actions. Subscription expiry does not mean historical patient, clinical, prescription, invoice, payment or audit data was deleted. Grace and read-only behavior remain configurable until approved.

## 7. Responsive and accessibility requirements

- Desktop is the primary staff workspace.
- Tablet layouts must support practical navigation and touch interaction.
- Patient Portal pages are mobile-first.
- Tables may scroll horizontally where necessary, but key identifiers/actions must remain discoverable.
- Forms stack cleanly on narrow screens; dialogs and drawers must remain usable.
- Use visible keyboard focus, meaningful labels, accessible group names, adequate contrast and practical touch targets.
- Status always includes text, not just color.
- Support keyboard navigation and screen-reader semantics.
- Respect reduced-motion preferences; animation must not be required to understand status.

## 8. Workflow continuity

The following journeys must be implemented as real persisted state transitions, not merely as Previous/Next mockup links:

1. Patient search/registration → patient profile → appointment → check-in → queue.
2. Doctor queue → patient context → encounter → vitals/notes → prescription draft → review/sign → close/amendment history.
3. Emergency registration/marking → immediate server-owned FIFO queue → doctor workflow.
4. Signed prescription → configured Pharmacy queue → pharmacist review → dispensing → separate Pharmacy invoice.
5. Lab order → sample → worklist → result → authorization → report/delivery.
6. Radiology order → schedule → technician worklist → study → report → review/sign → delivery.
7. IPD admission → bed assignment → nursing tasks/observations → inpatient billing → discharge.
8. Invoice → payment attempt → verified payment → allocation → reconciliation/refund workflow.
9. Employee/device mapping → authenticated punch ingestion → deduplication/quarantine → attendance calculation/correction → export.
10. Organization/branch setup → services/modules → users/roles → integrations → audit.
11. Patient portal authentication → appointments → documents → consent/profile → payment history.

## 9. Unresolved owner decisions

The UI must not decide OPEN-001 through OPEN-030. The open register remains authoritative. These decisions include consultation fee timing; separate or combined checkout; dispense-before-payment policy; Emergency permissions/override/alerts/active-consult handling; routine queue and walk-in rules; pending diagnostics at encounter closure; Pharmacy branch model and prescription intent; fingerprint vendor/connectivity/shift/correction policy; payment provider and tax/invoice rules; WhatsApp provider/templates/consent; entitlement scope/plans/grace; first release scope; locale/currency/timezone; hosting/database/storage; NFR and recovery objectives; guardian/communication consent; retention/amendment; portal scope/authentication; clinician credential verification; and commercial model.

Use neutral configuration/pending states. Do not render internal decision IDs to ordinary staff.

## 10. Static export audit and packaging

The supplied original HTML archive was inspected and a separate handoff copy was prepared.

The original archive had screen-relative anchors that did not resolve against its exported folder structure. The packaged handoff copy rewrites 2,667 internal screen links to actual screen paths and verifies local references. It adds a root index, screen manifest and audit note, and extracts duplicate shared prototype scripts to shared assets.

The HTML is still a static prototype:
- It loads Tailwind from a CDN and Google Fonts/Material Symbols externally.
- The source export has no application API calls, authentication/session handling, durable data persistence or backend integration.
- The 44 forms have no form submission endpoint.
- UI handlers cover prototype navigation/state-preview behaviors; they do not implement domain transactions.
- Real backend persistence, role enforcement, idempotency, clinical signing, payment verification, audit events and integration status must be implemented and tested separately.

For a production frontend, pin and bundle dependencies, define supported browser/device versions, implement CSP/security headers, and provide a controlled offline/error experience where needed.

## 11. Frontend implementation handoff

Every route must map to:
- Exact Page ID and title.
- React page component and shared layout.
- Authorized roles and required permissions.
- Organization/branch/department context.
- Module entitlement conditions.
- API operations and typed request/response schemas.
- Data ownership and loading/empty/error/restricted states.
- Validation and server-side state transitions.
- Audit requirements and idempotency behavior.
- Accessibility and responsive acceptance tests.
- E2E workflow scenario and acceptance evidence.

Do not infer an API schema from a button label. The API catalogue is not a substitute for final OpenAPI contracts. Use the approved domain ownership and no-guess engineering contract in AGENTS.md.

## 12. Design acceptance

A screen is accepted only when its purpose, role, context, content hierarchy, actions, states, responsive behavior, accessibility, workflow edges and API/data dependencies are documented and reviewed. A clean static design-checker result is useful visual evidence, not proof of runtime correctness or production readiness.

**Design baseline verdict:** 178-screen static design export packaged and structurally checked. Frontend implementation and backend integration remain separate engineering work.
