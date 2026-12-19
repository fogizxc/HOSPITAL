# Phase 6 — Billing, Razorpay, Cashfree, documents, messaging
**Read:** BILLING.md, schema/06_billing.sql, screens/phase-06.md, docs/03-workflows/DOCUMENT_HANDOVER_AND_PDF.md, docs/04-integrations/WHATSAPP_AND_NOTIFICATION_INTEGRATION.md.
**Behaviour specs:** `docs/05-ui-stitch/page-specs/` for FD-14 (DECISIONS.md and this file override them).
**Screens (15):** FIN-01–10, FD-13–15, ORG-11, billing.

## Slices
1. Consultation invoices by fee-timing setting; issue, numbering, discount (needs `invoice.void`), void, credit note; `/invoices`.
2. Payments: cash sessions, manual methods, allocation across invoices, partial payments by setting.
3. Gateway interface + FakeGateway; `/gateway-accounts` (test and live); `POST /payment-attempts {invoiceIds, gateway?}`; webhooks; polling job.
4. Razorpay adapter, then Cashfree adapter, each verified in provider sandbox.
5. Refunds (request, approve, execute), reconciliation, expenses, reports.
6. Documents: templates, PDF render in worker (appointment slip, prescription, invoice, receipt, credit note), handover record.
7. Messaging adapters and delivery status; consent checked at send time.

## Screen changes
- FIN-04: show only enabled gateways, default preselected; partial amount if allowed. FIN-05: provider and attempt state. FIN-06: request and approval actions, refundable amount.
- ORG-12: gateway connect form (provider, mode, key, secret, webhook secret, copyable webhook URL, test button) and messaging settings.
- FIN-07: open and close session.

## Done when
Every test in BILLING.md passes; sandbox payment and refund succeed on both gateways; Marathi/Hindi names and 3-page invoices render correctly; a failed PDF or message never changes money or clinical data.

Security: apply `docs/build/security/CONTROLS.md`; list the SEC controls and proving tests in the PR.
