# Doctor Consultation and Prescription

## Entry and context
Doctor opens a patient from the assigned queue or permitted follow-up. Server validates tenant, branch, doctor assignment, appointment state and record permission. Display identity, appointment context and permitted clinical history.

## Workspace sections
Patient identity; history and prior encounters; allergies/current medicines if recorded; vitals with units/time; complaint and history; examination; doctor-entered diagnosis; notes; prescription; separate Lab orders; separate Radiology orders; advice/follow-up/referral; authorized attachments.

## Prescription lifecycle
Draft → awaiting_signature → signed → amended/superseded or cancelled with reason. A prescription has immutable versioned content and one or more items. Item fields may include medicine, formulation, strength, dosage instructions, route, frequency, duration, quantity and notes. Doctor enters values. System never invents missing dose/duration or interprets abbreviations.

## Signature
Before signing, validate organization-required fields, show preview and signer identity, require explicit confirmation, and record signer/time/version/method. After signing, freeze version. Correction creates amendment/new version with reason and retains original. Only a signed eligible version is routed to Pharmacy.

## Pharmacy intent
A prescription with no medicine items creates no Pharmacy order. Order is routed only for a configured in-house destination and explicit/approved destination intent. External pharmacy intent is an OPEN feature.

## Encounter completion
Encounter completion is distinct from signing, billing, payment and diagnostic order closure. OPEN: whether encounter may close while Lab/Radiology work remains pending. Concurrency/version checks must prevent lost updates.

## Speech input
If approved, speech-to-text is literal transcription only. Show raw transcript for doctor review/edit; never add diagnoses, medication decisions or inferred content. Doctor explicitly signs final text.
