# ADR-0005: No AI Clinical Decisions

Status: ACCEPTED PRODUCT CONSTRAINT.

## Decision
Lumora Healthcare will not implement AI diagnosis, symptom interpretation, treatment recommendations, prescription generation, report interpretation or autonomous triage/clinical decisions.

## Permitted possibility
Ordinary speech-to-text may be considered only as literal transcription. The clinician must review/edit and explicitly sign the final content.

## Consequences
No AI clinical SDK/service is introduced. All clinical decisions remain authored and confirmed by authorized healthcare professionals. Tests and code review must reject accidental AI clinical behavior.
