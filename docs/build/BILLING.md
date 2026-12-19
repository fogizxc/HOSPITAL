# Billing and payments

## Flow
1. A service event creates a charge; `billing.createInvoice` snapshots price, tax and source. `(source_type, source_id)` is unique so nothing is billed twice.
2. `draft` → `POST /invoices/{id}/issue` assigns the number and freezes lines.
3. Collect: cash/manual, or a gateway attempt.
4. Verified money creates one `payment` with `payment_allocation` rows, updating `paid_minor` under a row lock.

Fee timing setting: `at_booking` issues the invoice with the appointment; `at_check_in` at check-in (check-in still allowed, status shown); `after_consultation` when the encounter closes. An Emergency is never blocked by payment.

## States
| Object | States |
|---|---|
| Invoice | draft → issued → partially_paid → paid; issued → void (no money received). Refunds and credit notes are totals on the invoice (`refunded_minor`), shown as partially_refunded / refunded. Overdue is computed from `due_at` |
| Payment attempt | created → pending → succeeded / failed / expired |
| Payment | captured (immutable; refunds are separate rows) |
| Refund | requested → approved / rejected → processing → completed / failed (retry allowed from failed) |

Balance = total − paid − credited. Allocation can never exceed the balance or the payment's unallocated amount.

## Gateway interface
`PaymentGateway { createOrder, fetchStatus, refund, fetchRefund, verifyWebhook, parseEvent }` with `RazorpayGateway`, `CashfreeGateway` and `FakeGateway` (tests). Billing code never imports a provider SDK directly. Verify current API versions in the provider docs when implementing.

## Credentials
`gateway_account` per organisation: provider, key ID, encrypted secret, encrypted webhook secret, mode `test|live`, enabled. Secrets are write-only in the API.

## Webhooks: `POST /api/v1/payments/webhooks/{provider}/{accountId}`
No session or CSRF. Keep the raw body bytes (do not let a JSON parser touch them first).
| | Razorpay | Cashfree |
|---|---|---|
| Signature header | `X-Razorpay-Signature` | `x-webhook-signature` |
| Computation | hex HMAC-SHA256(raw body, webhook secret) | base64 HMAC-SHA256(`x-webhook-timestamp` + raw body, PG client secret) |
| Dedupe key | `x-razorpay-event-id` | event type + `cf_payment_id` or refund ID + status |

Steps: resolve tenant from `accountId` → verify signature (constant time) → insert `webhook_event` (unique provider, account, dedupe key; duplicate → 200) → check order ID, amount and currency against the attempt → apply in one transaction → 200. Bad signature → 400 and alert. Events may arrive out of order: never move a succeeded attempt back to failed.

## Safety nets
- The return URL only shows "verifying"; it reads status from the API.
- A job polls `fetchStatus` for attempts pending over 5 minutes, then expires them after 30.
- A second success for an already-paid invoice is stored unallocated and listed on FIN-08 for refund.
- Daily reconciliation compares captured payments and refunds with provider reports.

## Cash
Cashier opens a `cash_session` with a float; every cash payment or refund links to it; closing records counted amount and variance with a reason.

## Invoice PDF
Organisation legal name, address, GSTIN if set, number, date, patient, lines, tax split, total in words, paid and balance. Generated from the frozen invoice.

## Required tests
Duplicate webhook; out-of-order webhook; wrong amount; wrong tenant account; two cashiers paying the same invoice; refund above refundable; requester approving own refund; timeout then successful poll.
