# Phase 5 — Pharmacy, stock and pharmacy invoice
**Read:** schema/05_pharmacy.sql, schema/06_billing.sql (create now), BILLING.md (flow, states, cash), screens/phase-05.md, docs/03-workflows/PHARMACY_WORKFLOW.md, docs/09-business-rules/PHARMACY_AND_STOCK_RULES.md.
**Behaviour specs:** `docs/05-ui-stitch/page-specs/` for PH-02, PH-11 (DECISIONS.md and this file override them).
**Screens (16):** PH-01–15, pharmacy.

## Slices
1. Medicine catalogue, locations, suppliers, batches; `POST /purchases`, `/purchases/{id}/receive`.
2. Consumer of `prescription.signed` creates one order when module active, destination configured, intent `in_house`; `/pharmacy/orders`, `/acknowledge`, `/availability`.
3. `POST /pharmacy/orders/{id}/invoice`, cash and manual payment with cash session (needed early), `/dispenses {items:[{prescriptionItemId,batchId,quantity}]}`.
4. Returns (`/dispenses/{id}/returns`), transfers, adjustments (second user approves), reports.

## Rules
Dispense locks batch rows (ordered by batch id), checks not expired or blocked, writes ledger and balance together. Earliest expiry is suggested, pharmacist chooses. Cannot exceed prescribed quantity. No substitution. New signed version marks the old order `cancelled` if nothing was dispensed, otherwise flags it for pharmacist review. Setting `pharmacy.require_payment_before_handover`.

## Screen changes
PH-11: batch picker per line, partial and unavailable choices. PH-12: method cash/card/UPI manual now; online appears in phase 6. PH-09: batch, expiry, cost. PH-13: quantity limited to returnable.

## Done when
Two concurrent dispenses never drive stock below zero; redelivered event creates no second order; disabled module creates nothing; ledger sum equals balance.

Security: apply `docs/build/security/CONTROLS.md`; list the SEC controls and proving tests in the PR.
