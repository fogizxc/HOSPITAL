# PH-02 — Incoming Pharmacy Queue

## Metadata
Module: Pharmacy. Status: READY_FOR_STITCH. Roles: Pharmacist and authorized Pharmacy staff. Entities: PharmacyOrder, PrescriptionVersion, Patient, Branch.

## Purpose
Show only signed prescriptions routed to the active branch Pharmacy.

## Layout
Queue filters (new, acknowledged, processing, partially fulfilled, awaiting patient, completed); order rows; detail drawer/panel; sync/routing alerts.

## Row fields
Order number; received time; patient display name/ID; prescribing doctor; encounter/appointment reference; item count; priority/status labels where approved; waiting duration. Avoid exposing unnecessary clinical history.

## Actions
Open order; acknowledge receipt; assign pharmacist; view signed prescription; start review; report missing/incorrect routing to administrator. Pharmacist cannot edit doctor-authored content.

## Rules
No unsigned prescription appears. Duplicate routing event yields one order. Tenant/branch/destination validated. If module entitlement is suspended, historical queue/orders remain auditable but new work follows approved suspension policy.

## States
No incoming orders; new orders; pending sync; routing failure; offline; branch mismatch; permission denied; order already claimed/processed.

## Acceptance
Only authorized branch pharmacists see orders; only signed eligible prescriptions arrive; idempotent creation; audit acknowledgement and assignment; no editable doctor fields.
