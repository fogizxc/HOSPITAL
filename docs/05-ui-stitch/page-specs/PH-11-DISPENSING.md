# PH-11 — Pharmacy Dispensing

## Metadata
Module: Pharmacy. Status: DRAFT. Roles: Pharmacist. Entities: PharmacyOrder, PharmacyOrderItem, Medicine, StockBatch, DispenseRecord, StockLedgerEntry.

## Purpose
Record what is actually supplied to the patient, by whom, from which batch and in what quantity.

## Layout
Patient/order identity; signed prescription view; per-item requested quantity; availability/batch selector; actual quantity; item status; dispensing summary; confirmation.

## Fields
Prescription item; mapped medicine/formulation; requested quantity; available quantity; batch; expiry; actual dispense quantity; item outcome; pharmacist instruction/notes where permitted. Substitution is not a default editable field.

## Actions
Record full or partial supply; mark unavailable; save pending patient decision; confirm dispense. Confirm action must be explicit and idempotent.

## Stock integrity
Only confirmed dispense creates stock ledger decrement. Reserve-stock behavior is OPEN. Each ledger entry identifies batch, quantity, reason, user and source dispense. Partial quantity only decrements actual quantity. Reverse/return uses new ledger entry.

## Payment dependency
OPEN: must payment be verified before dispense, or can a pharmacist hand over before collection? UI must not assume until owner decision.

## States
Order pending; reviewing; partially available; awaiting patient; ready; dispensing; partially dispensed; dispensed; cancelled; stock conflict; duplicate request; payment pending/verified if policy requires.

## Acceptance
Actual quantity only decremented; batch trace; signed prescription unchanged; repeated click no duplicate decrement; partial fulfillment accurate; unauthorized cashier cannot dispense.
