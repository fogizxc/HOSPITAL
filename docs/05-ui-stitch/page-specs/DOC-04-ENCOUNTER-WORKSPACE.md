# DOC-04 — Encounter Workspace

## Metadata
Module: Doctor. Status: DRAFT. Roles: assigned Doctor and explicitly delegated clinician. Entities: Patient, Appointment, Encounter, ClinicalNote, Vitals, Prescription.

## Purpose
Provide one encounter workspace for a doctor to document the consultation while preserving clinical authorship and version history.

## Layout
Patient identity banner; appointment context; permitted history side panel; encounter sections; independent prescription and diagnostic order panels; save/sign/close actions.

## Sections
- Identity and patient ID confirmation.
- Relevant past encounters and permitted history.
- Allergies/current medication only if recorded.
- Vitals with value, unit, measured-at and source.
- Chief complaint and history.
- Examination.
- Doctor-entered diagnosis.
- Clinical notes.
- Medicine prescription section.
- Independent Lab and Radiology order sections.
- Advice, follow-up and referral.
- Attachments/reports.

## Actions
Save draft; open prescription editor; create diagnostic order; review encounter; sign/close according to separate approved commands. No AI clinical suggestion or auto-populated diagnosis.

## Data and concurrency
Save version/ETag to prevent lost updates. Record author and update times. Draft may be editable under policy. Signed notes are immutable and amended through traceable versions.

## States
New encounter; existing draft; concurrent edit conflict; missing required field; saved; signed; encounter close blocked by unresolved required fields; unauthorized patient; network failure.

## Acceptance
Only permitted doctor can access; clinical fields are versioned; no AI fields or behavior; signed records cannot be silently overwritten; encounter and payment states independent.
