# Pharmacy Domain Specification

## Ownership
Pharmacy owns local medicine catalogue, Pharmacy orders, pharmacist review, stock batches, stock ledger, dispense records, Pharmacy invoices, returns and Pharmacy-specific reports.

## Configuration
Pharmacy may be disabled, single-branch, branch-local or centrally shared only if configured. Each destination has branch/location, staff, stock location, operating hours, pricing and numbering.

## Prescription intake
Consume only the signed prescription version routed to this destination. Preserve source doctor, patient, encounter and version. Duplicate event must create one order. Display received time and routing status.

## Medicine catalogue
Medicine identity, generic/brand display, formulation, strength, unit, pack size, barcode, tax classification, controlled status where applicable and active/inactive status. Catalogue selection must not alter prescriber's signed item.

## Stock/batches
Track location, batch, expiry, received quantity, available/reserved quantity if reservation is approved, unit cost and supplier. All movements are ledger entries. Expired/quarantined stock is unavailable for sale according to policy.

## Dispensing
Pharmacist confirms actual item, batch and quantity supplied. Partial/none/full fulfilment represented at item and order levels. Stock decrement is atomic with dispense ledger. Payment and dispense state separate; payment-before-handover policy remains OPEN.

## Invoice
Pharmacy invoice reflects actually billed items/quantities, pricing snapshot, discounts/tax/rounding and payment status. It is separate from consultation invoice. Payment can be allocated through approved rules only.

## Substitution
No silent substitution. Any substitution requires a specific clinically/legal approved workflow, actor, original item, replacement item, reason and prescription/doctor authorization as required.

## Returns/refunds
Link return to original dispense, invoice, item, batch and quantity. Stock restoration and financial refund are separately auditable linked events. Do not erase original sale.

## Permissions
Pharmacist review/dispense; inventory manager receives/adjusts stock; cashier collects; refund approval separate where required. No Pharmacist edit of signed prescription.

## Reporting
Sales, dispense, margin if cost data approved, stock on hand, stock movement, expiry, low stock, supplier purchase, return and staff activity. Financial metric definitions must be explicit.
