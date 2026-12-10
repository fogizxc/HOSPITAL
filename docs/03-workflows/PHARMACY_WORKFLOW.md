# Pharmacy Workflow

## Activation
Requires active Pharmacy entitlement, configured branch destination, Pharmacy staff permissions and enabled operational settings. Disabled Pharmacy cannot receive orders or create billing/stock side effects.

## Automatic signed-prescription handoff
Trigger only after signed prescription version with medicine items and intent for in-house Pharmacy:
1. Commit signed prescription and routing intent.
2. Publish durable outbox event.
3. Consumer validates entitlement/destination and idempotency.
4. Create one PharmacyOrder linked to patient, encounter, appointment, signed version and branch.
5. Show in incoming Pharmacy queue and record acknowledgement.

## Pharmacist processing
Review doctor's signed instructions; check formulation, strength, stock, batch and expiry; record item-level availability; prepare actual quantity; record pharmacist and batch; confirm dispensing. Pharmacist cannot edit signed prescription. Any substitution must use separately approved legal/clinical process and be traceable; never silently substitute.

## Partial fulfilment
Represent fully fulfilled, partially fulfilled, unavailable, awaiting patient decision and cancelled. Track fulfilled quantity by item/batch. Never mark entire prescription dispensed if only some items supplied.

## Billing
Create Pharmacy invoice from the approved billable/dispensed items according to policy. Keep it separate from consultation invoice. Payment and dispense states remain distinct. OPEN: whether payment is required before dispensing and how partial fulfilment is billed.

## No-Pharmacy branch
No Pharmacy order, inventory reservation/deduction, dispense event or Pharmacy invoice. Signed prescription remains available for Doctor/Front Desk handover.

## Returns
Return references invoice, order, dispense, item, batch, quantity, reason and actor. Stock restoration is a new ledger event; finance reversal is linked but separate. Never delete original dispense.
