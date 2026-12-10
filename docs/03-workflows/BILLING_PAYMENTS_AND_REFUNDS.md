# Billing, Payments and Refunds

## Separate financial domains
Consultation invoice; Pharmacy invoice; Lab invoice; Radiology invoice; IPD/service invoice; payment attempt; verified payment; payment allocation; refund/credit note; settlement and reconciliation.

One patient visit may produce multiple invoices. Financial records remain attributable to their department even if one checkout is later approved.

## Open payment decisions
- Consultation fee timing: at booking, check-in or after consultation.
- Pharmacy: separate payment or one checkout allocating payment across separate invoices.
These must be resolved before final billing UX and API behavior are locked.

## Invoice lifecycle
Suggested: draft, issued, partially_paid, paid, voided, refunded, partially_refunded, overdue. Finalized invoices are immutable; correction uses credit note/replacement with audit.

## Payment lifecycle
Suggested: initiated, pending, verified, failed, cancelled, expired, reversed, partially_refunded, refunded. Only server-side gateway verification or approved manual collection marks paid.

## Integrity rules
- Browser redirect is not payment proof.
- Verify webhook signature and payment status server-side.
- Unique provider transaction/event reference and idempotency.
- Failed payment leaves invoice unpaid.
- Duplicate callbacks do not duplicate collection.
- Refund references original payment and invoice.
- Manual/cash collection records collector, time, method and reference.
- Reconcile gateway settlement and expose mismatch.
- WhatsApp delivery does not alter financial state.
- Tax, discount, rounding and currency are configuration reviewed by finance/legal.
- Dispense-before-payment policy remains OPEN.

## 0.5% platform commercial model
A 0.5% appointment-value model was discussed but remains OPEN, subject to Indian healthcare regulatory and financial review. It is not a software requirement until approved; never calculate it from all hospital revenue by assumption.
