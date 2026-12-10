# Payment Gateway Integration

## Scope
Provider-neutral integration contract. Select payment providers only after commercial, settlement, refund, supported-method and security review.

## Flow
Create internal payment attempt with invoice allocations and idempotency key; request gateway order/session server-side; redirect/open supported checkout; receive provider callback/webhook; verify signature and query provider status where needed; update payment in transaction; allocate to invoice; reconcile settlement.

## Rules
- Never trust client redirect as proof of payment.
- Verify webhook signature and merchant/account context.
- Verify amount, currency, provider order and transaction references.
- Duplicate callback is idempotent.
- A payment for one tenant cannot update another tenant invoice.
- Failure leaves invoice unpaid.
- Refund references original payment and invoice and records approver.
- Settlement reconciliation is distinct from payment verification.
- Store provider references and minimal response metadata; never store card secrets.

## Open decisions
Gateway/provider; UPI/cards/netbanking/cash support; payment timing; partial payment; combined checkout allocation; refund timing; settlement reports; webhook retry and outage runbook.
