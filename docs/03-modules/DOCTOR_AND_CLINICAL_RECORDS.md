# Doctor and Clinical Records Domain Specification

## Ownership
Clinical domain owns encounter, clinician-authored notes, observations/vitals, clinician-entered diagnosis entries, clinical attachments and signature/amendment history. Prescription is a linked but separately versioned domain. Scheduling owns appointment; billing owns invoices.

## Encounter relationships
An encounter links patient, organization, branch, clinician and optionally appointment/visit. Follow-ups may create new encounters; do not overwrite prior encounter. Rules for multiple encounters per appointment must be defined.

## Clinical content
Configurable sections may include chief complaint, history, examination, vitals, diagnosis entered by clinician, assessment text, treatment/advice entered by clinician, follow-up and referral. Mandatory fields are specialty/organization-specific and require clinician governance approval.

## Authoring lifecycle
draft → reviewed → signed/closed → amended/superseded as applicable. Draft autosave is allowed only with version/concurrency handling. Signed record is immutable. Corrections append a version/amendment with author, time and reason.

## Clinical safety boundary
No AI interpretation, diagnosis, recommendation, prescription creation or triage. No automatic inference from vitals or reports. Speech-to-text is optional literal transcription only and needs clinician review before signature.

## Access rules
Assigned clinician and authorized care team access; administrative roles do not automatically get clinical-note access. Record reads and changes may be audited. Break-glass is a separate approved workflow.

## Encounter completion
Encounter completion does not imply all diagnostic orders, Pharmacy dispensing, invoice payment or document delivery are complete. Each lifecycle is separate.

## Acceptance
Author/signer traceability; immutable signatures; amendments; concurrent draft edit detection; tenant isolation; no AI behavior; note and appointment states independent.
