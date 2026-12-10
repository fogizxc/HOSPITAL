# Medical Records Department (MRD) Module

## Scope
Manage medical record indexing, document classification, release and authorized retrieval. MRD does not gain unrestricted clinical editing permissions.

## Capabilities
Document intake; classification; patient/encounter linking; duplicate/version detection; scanning/upload; release request; access/export approval; record completeness tracking; retention/legal hold; authorized correction workflow; audit reporting.

## Controls
Clinical signed documents are immutable. MRD may manage metadata and approved document release, not alter clinical content. Access requests are logged and scoped.

## Dependencies
Patient, Documents, Clinical, Identity/Authorization, Audit and retention policy.
