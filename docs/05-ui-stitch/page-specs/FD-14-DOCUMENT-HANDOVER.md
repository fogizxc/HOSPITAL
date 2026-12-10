# FD-14 — Document Handover

## Metadata
Module: Front Desk. Status: DRAFT. Roles: Front Desk, Doctor or cashier only where explicitly permitted. Entities: Document, DocumentVersion, HandoverRecord, Invoice, Prescription, PharmacyOrder.

## Purpose
Prepare and record the correct physical patient document package for the applicable Pharmacy/no-Pharmacy journey.

## Package composition
### Integrated Pharmacy path
Appointment slip/letter; signed prescription; Pharmacy invoice and receipt (when finalized/paid according to policy); consultation invoice/receipt if applicable; optional visit summary; medicines physically dispensed.

### No integrated Pharmacy path
Appointment slip/letter; signed prescription; consultation invoice/receipt; optional visit summary. No Pharmacy invoice or dispensing statement.

## Layout
Patient/visit identity; package checklist; document preview/open/print; version and status; handover recipient/actor; mark handed-over action; reprint action.

## Rules
Only finalized/signed approved document versions may be handed over. Do not mark handover complete because a file was merely generated or WhatsApp queued. Reprint of historical document records reprint event. Do not create missing invoice/receipt implicitly.

## States
Documents being generated; ready; missing required document; print failed; handed over; partially handed over; reprint; delivery separately pending/failed.

## Acceptance
Correct package for Pharmacy/no-Pharmacy; signed prescription only; no Pharmacy bill when module absent; handover records actor/time/document versions; digital delivery and physical handover stay separate.
