# Emergency Department and ICU Domain Specification

## Scope
This module handles emergency department registration/visit workflow and optional ICU operations. It records human clinical decisions and observations. It does not infer acuity, triage or treatment using AI.

## Distinguish two concepts
1. Emergency queue flag for outpatient doctor appointment: immediate placement at top of assigned doctor's queue with FIFO among Emergency entries.
2. Emergency Department encounter: a distinct department-level arrival, triage and treatment workflow.
Do not conflate the two without an explicit shared workflow.

## Emergency visit
Register patient identity or temporary emergency identity under approved patient policy; capture arrival/source; assign human triage professional; capture triage record; allocate clinician/room; document interventions, transfer/disposition and discharge/admission.

## Triage
Fields, protocols, colors, acuity scales and reassessment timing require clinical governance and local legal review. Application is a recording/display tool; no automated assessment or triage decision.

## ICU
ICU bed/room allocation, ICU admission, observations/monitoring records, nursing tasks, medication administration records, procedures, clinical notes, transfer and discharge. Medical device integrations need validation and safety assessment.

## Alerts
Clinical alerts and alarm integration are high-risk. Do not invent alert thresholds. Alert rule source, owner, escalation, acknowledgement, false-positive handling and downtime process must be approved.

## Acceptance
Emergency outpatient queue remains separate; ED and ICU lifecycle traceable; no automatic clinical decisions; human author/approver recorded; bed conflicts prevented; sensitive observations permissioned.
