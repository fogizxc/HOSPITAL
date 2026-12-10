# Pharmacy and Stock Business Rules

## Prescription and dispensing
Only signed eligible prescription version is routed to configured in-house Pharmacy. Pharmacy order is created once per version/destination. Pharmacist does not edit signed prescription. Dispense records what was supplied, not merely what was prescribed.

## Stock
Available stock excludes expired, quarantined, recalled and otherwise blocked batches. Maintain batch-level quantity where applicable. Stock decrements atomically with confirmed dispense. Reservation is a distinct optional policy and must not be silently conflated with decrement.

## Partial fill
Each prescription item tracks requested, available, fulfilled and remaining quantities. Order status aggregates item states but does not falsely mark all fulfilled.

## Substitution
No automatic or silent substitution. Requires approved workflow, responsible actor, original/replacement item, reason and any required prescriber authorization.

## Return
Return references dispense, invoice, item and batch. Stock restoration is a new ledger entry; refund is a separate financial event. Validate return quantity against prior supplied quantity and previous returns.

## Expiry/recall
Expired/recalled batches are blocked from dispense. Record quarantine/removal and disposition. Report impacted dispensing history if recall is managed.

## No Pharmacy entitlement
No Pharmacy order, reservation, stock mutation, dispense or Pharmacy invoice is created.
