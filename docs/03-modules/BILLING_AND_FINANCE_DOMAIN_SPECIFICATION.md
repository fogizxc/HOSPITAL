# Billing and Finance Domain Specification

## Ownership
Billing owns billable service snapshots, invoices, invoice lines, payment attempts, verified collections, allocations, refunds/credit notes, cash sessions and reconciliation records. It does not own clinical prescriptions, Pharmacy stock or appointment queue state.

## Billable source
A billable event must identify service owner (Consultation, Pharmacy, Lab, Radiology, IPD, OT, etc.), tenant/branch, patient, encounter/appointment/admission if relevant, pricing source/version and authorized actor. Department modules request billing through a contract; Billing validates duplicate charge and price snapshot.

## Invoice lifecycle
draft → issued → partially_paid → paid, with voided, overdue, refunded and partially_refunded variants. Finalized invoices are immutable. Correct via credit note/replacement and audit; never delete a finalized financial record.

## Payment lifecycle
initiated → pending → verified or failed/cancelled/expired; verified payments may later be partially_refunded/refunded/reversed according to evidence. Client redirect is never proof. Verify server-side provider callback/status and bind exact amount/currency/provider order/invoice allocation.

## Payment allocation
A payment can be allocated to one or multiple invoices only under an approved checkout policy. Preserve department invoices even when one checkout is allowed. Allocation sum cannot exceed verified amount or invoice outstanding balance unless explicit credit/advance rules exist.

## Refunds
Refund references original payment, invoice and lines; includes reason, requester, approver, amount, provider reference and status. Refund is a financial event, not a deletion. Pharmacy stock return remains a separate linked inventory event.

## Consultation vs Pharmacy
Separate invoices are confirmed. Consultation fee timing and separate/combined payment checkout remain OPEN. Do not merge consultation and Pharmacy invoice objects.

## Finance controls
Cashier collection, cashier shift opening/closing, discounts, write-offs, credit, refunds, expenses, settlement, reconciliation and accounting export. High-risk actions may require approval. Cash drawer totals must reconcile to recorded movements.

## Reporting
Gross billed, net billed, collected, outstanding, refunded, settled and tax are distinct measures. Definitions and tax/discount basis must be documented. No dashboard may label billed amount as cash received.
