# Document Generation and Patient Handover

## Documents
Appointment slip/letter; token slip where configured; signed prescription; visit summary; referral/certificate; Lab order/report; Radiology order/report; Pharmacy invoice/receipt; consultation invoice/receipt; discharge summary; refund/credit note.

## Pharmacy-enabled handover
The patient may receive appointment letter, signed prescription, Pharmacy invoice, payment receipt, optional visit summary and medicines actually dispensed. Prescription and Pharmacy invoice are separate documents. The Pharmacy invoice reflects actual billed/dispensed quantities, not merely prescribed quantities.

## No-Pharmacy handover
Appointment letter, signed prescription, consultation invoice, payment receipt and optional visit summary. Do not create Pharmacy invoice or dispense document.

## Handover record
Record document IDs/versions, actor, timestamp, recipient/destination if applicable and physical handover status. Physical paper handover and digital message delivery are different channels. Do not mark physical handover complete because a WhatsApp message was queued.

## PDF quality
A4 and configured thermal formats; dynamic page breaks; long text wraps; variable-height rows; repeating table headers; readable type; no overlap/clipping; signature blocks kept with related content where practical; page numbers/footers; long names/medicine instructions/addresses/many invoice lines; multilingual font and shaping tests; preview matches print. Never force every document onto one page by shrinking type.

## Versioning and templates
Store document type, tenant/branch, related patient/encounter/invoice, template version, content version, generated time, creator and integrity hash. Corrected finalized files create a new version and reason. Tenant may configure branding and allowed fields but not remove legally required content.
