# Prescription to Pharmacy Hand-off

## Trigger
The doctor explicitly signs a prescription version containing one or more medicine items and the signed prescription indicates an in-house Pharmacy destination configured for the active branch/organization entitlement.

## Atomic source operation
Signing the prescription creates immutable signed version, signature evidence, audit event and durable outbox routing request within a transaction. If any part fails, the system must not report the prescription as signed while silently losing the routing request.

## Consumer operation
Pharmacy receives event; validates tenant/branch/destination/version and entitlement; uses idempotency; creates one PharmacyOrder; links source prescription, patient, encounter, appointment, doctor and destination; acknowledges receipt.

## No Pharmacy
If no active configured Pharmacy or destination intent is external/not internal, do not create PharmacyOrder, reserve stock, create Pharmacy invoice or dispense event. Signed prescription stays available for Doctor/Front Desk document handover.

## Error and recovery
Routing pending, accepted, failed/retry, rejected-invalid-destination states. Outbox and dead-letter queue show unresolved errors. Admin resolution may retry only after validating the destination; never edit signed prescription content to fix routing.

## Amendment after hand-off
A new signed prescription version requires explicit downstream supersession/cancellation process. Pharmacist must see source version and superseding version. Do not erase previously acknowledged or dispensed items. Detailed medical instruction handling is subject to clinician approval.

## Acceptance
One order per version/destination, no unsigned route, no cross-branch leak, no duplicate stock effect, visible delayed hand-off, no Pharmacy side effect if module disabled.
