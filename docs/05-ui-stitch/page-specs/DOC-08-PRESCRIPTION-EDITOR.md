# DOC-08 — Prescription Editor

## Metadata
Module: Doctor. Status: DRAFT. Roles: authorized Doctor. Entities: Prescription, PrescriptionVersion, PrescriptionItem, MedicineCatalog (optional).

## Purpose
Allow the doctor to author medicine instructions explicitly. The application must not generate or infer medical values.

## Header
Patient name/ID; encounter; prescribing doctor; branch; draft/signed status; version.

## Item fields
Medicine text/catalog selection; formulation; strength; dosage instruction; route; frequency; duration; quantity; timing/food instruction; additional instruction. Requiredness and validation are determined by approved clinician policy. Do not infer values or silently convert unclear units.

## Actions
Add item; remove draft item; reorder; save draft; preview; proceed to review/sign. Editing a signed version is prohibited; use amendment flow.

## Data rules
Store authored values and display text. Catalog selection is assistive lookup only and does not prescribe. Preserve original item text and chosen catalog mapping. Empty medicine list does not create Pharmacy order.

## States
Empty draft; populated draft; catalog unavailable; validation error; stale concurrent version; save failure; signed/locked; amendment mode; permission denied.

## Acceptance
No AI-generated content; only authorized doctor edits; all fields trace to author; draft never routes Pharmacy; signed version immutable; empty prescription section creates no Pharmacy order.
