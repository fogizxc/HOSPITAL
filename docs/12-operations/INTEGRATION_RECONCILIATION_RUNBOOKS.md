# Integration Reconciliation Runbooks

## Prescription-to-Pharmacy backlog
Find signed prescription version and outbox event; verify destination/entitlement; inspect consumer attempts; check whether PharmacyOrder exists; retry idempotently; confirm exactly one order; preserve clinical version; record operator action.

## Payment mismatch
Match internal payment attempt, provider transaction, webhook, invoice allocation and settlement. Verify provider status/amount/currency; do not manually set paid without evidence. Use compensating allocation/refund event after approval.

## Fingerprint sync gap
Identify device and last durable cursor; compare vendor event count/time range; inspect authentication/network/adapter; replay from last confirmed cursor; dedupe; quarantine unknown mappings; reconcile event counts. Never guess employee mapping.

## DICOM/PACS mismatch
Match accession/order/study UID; examine worklist and storage events; prevent duplicate study; link only after identity check; preserve orphan queue for review.

## WhatsApp delivery failure
Inspect consent/recipient/template/provider status; retry transient errors using same idempotency key; avoid repeated sends for permanent failure; use manual handover route; do not change source document/payment state.

## PDF rendering failure
Inspect template version, source snapshot, font availability and renderer logs; retry from same immutable inputs; validate checksum and preview; do not modify invoice/clinical source data to fix layout.
