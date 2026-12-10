# Dental Module Specification

## Scope
Dental clinic workflows extend core Patient, Appointment, Doctor, Clinical, Prescription, Billing and Document domains. This module owns dental-specific charting and procedure records only where approved.

## Capabilities
Dental chart/tooth numbering system selection; tooth-level findings entered by dentist; treatment plan authored by dentist; procedure scheduling; dental imaging references; consent and procedure notes; materials/consumables; estimates and invoices.

## Safety and integrity
Dentist authors all clinical findings and treatment decisions. No AI detection, diagnosis or treatment recommendation. Tooth chart versions and signed treatment plans are retained. Procedure consumption links to inventory ledger.

## Dependencies
Core outpatient, clinical records, documents and billing; optional Radiology/imaging and inventory.

## Open items
Applicable tooth notation, chart vocabulary, specialty templates, procedure codes, consent and imaging integration require dental owner approval.
