# Document Delivery and Physical Handover Workflow

## Physical handover
1. Identify encounter/visit and confirm patient/authorized representative.
2. Resolve required documents for configured path.
3. Pharmacy-enabled path may include appointment letter, signed prescription, Pharmacy invoice/receipt, consultation invoice/receipt where applicable, visit summary and actual medicines dispensed.
4. No-Pharmacy path may include appointment letter, signed prescription, consultation invoice/receipt and visit summary; no Pharmacy invoice or dispense document.
5. Generate/verify final document versions.
6. Print/prepare package.
7. Staff physically hands over documents and medicines where applicable.
8. Record handover actor, time, document IDs/versions, recipient confirmation where required and partial/missing items.
9. Electronic delivery happens independently.

## Messaging delivery
Consent/recipient check → delivery job → provider submission → status callback → retry/failure/manual fallback. Do not equate sent, delivered, read and physically handed over.

## Corrections
A corrected prescription or invoice results in a new version/document and may require a new patient handover. Preserve original version and record reprint/re-delivery.
