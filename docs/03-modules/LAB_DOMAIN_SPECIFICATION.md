# Laboratory Domain Specification

## Ownership
Lab owns test catalogue, Lab orders, samples, processing events, result values, verification/authorization and Lab report versions. Doctor/Clinical owns the clinical request and encounter context. Billing owns Lab invoice/payment.

## Order creation
Authorized clinician creates an order with patient, encounter, requesting clinician, tests/packages, priority if supported, clinical notes only when needed and collection location. Order routes to selected Lab only when module/destination is active.

## Sample lifecycle
ordered → pending_collection → collected → received → processing → awaiting_authorization → authorized → report_released. Alternative states: rejected, recollection_required, cancelled. Sample ID/barcode unique in tenant and appropriate scope.

## Results
Result value, unit, reference range, method/source and timestamp are captured. Reference ranges are versioned by test, lab, age/sex applicability where approved and method. Software does not interpret results or diagnose. Authorized lab professional verifies/releases report.

## Corrections
Released results cannot be silently edited. Correction/amendment has new version, author, approver, time and reason. Prior report remains auditable.

## Equipment and QC
Equipment interface and quality control are future/optional integrations; device compatibility, QC schedule and validation are separate specs.

## Billing
Lab invoice is independent from consultation and Pharmacy invoices. Define collection point, packages, discounts and cancellation/refund rules before enabling billing.

## Acceptance
Order idempotency, sample traceability, unauthorized release blocked, report versioning, tenant safety, delivery independence and no AI interpretation.
