# DICOM and PACS Integration Specification

## Status
No DICOM/PACS vendor or conformance profile is selected. This document defines discovery and integration requirements; it does not claim compatibility.

## Systems and responsibilities
Radiology worklist/order management may remain in Lumora or vendor RIS. Image acquisition/storage may be PACS/VNA. Define source of truth for patient demographics, order/accession number, study UID, image files and final report before connecting systems.

## Required discovery
Vendor/model/software version; supported DICOM services/profiles; modality worklist support; storage commitment; query/retrieve; DICOMweb support if any; patient/order identifiers; accession number rules; network topology; TLS/certificates; audit; licensing; data retention; sandbox and test modalities.

## Data mapping
Map Lumora tenant/branch, patient ID, order ID and accession number to vendor identifiers. Map Study Instance UID and series/instance references back to the authorized Lumora order. Avoid using patient name alone as match key.

## Workflow
Lumora order created → worklist sent/available → modality acquires study → PACS receives/stores → study metadata reconciled → radiologist reads → report drafted/signed → report/document linked and delivered. Distinguish image arrival from report authorization.

## Reliability
Support duplicate study notifications, delayed storage, partial transfer, retry, offline modality and mismatch queue. Do not lose accession-to-study association. Reconciliation identifies orphan studies and orders without studies.

## Security
Network segmentation; authenticated endpoints; encryption where supported; least privilege; audit image/report access; no public image URL; tenant/branch access checks. Treat imaging files as sensitive health data.

## Acceptance
A vendor-specific conformance test confirms identifiers, modality worklist, study retrieval, report association, duplicate handling, outage recovery and tenant isolation before production.
