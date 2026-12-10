# ADR-0007: Separate Department Invoices

Status: ACCEPTED PRODUCT REQUIREMENT.

## Decision
Consultation and Pharmacy invoices are separate financial records. Lab, Radiology and other departments also retain distinct service attribution. A future combined checkout may allocate one verified payment across multiple invoices, but must not collapse invoice ownership.

## Consequences
Billing supports multiple invoices per visit and explicit payment allocation. Tax, refund and reporting logic preserves department ownership.
