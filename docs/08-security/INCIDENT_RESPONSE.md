# Security and Operational Incident Response

## Incident classes
Patient-data exposure; clinical record integrity issue; payment fraud/mismatch; biometric/attendance compromise; tenant isolation defect; document leak; integration credential compromise; outage/data loss; malicious dependency or deployment.

## Response lifecycle
Detect → classify severity → assign incident commander → contain → preserve evidence → investigate scope → recover safely → assess notification/legal duties → communicate → post-incident review and corrective action.

## Safety rules
Do not delete evidence. Do not use undocumented database edits to repair signed clinical/financial/attendance history. Use audited compensating events. Restrict access to incident material. Avoid putting PHI or credentials in issue trackers.

## Required incident record
Timeline; systems/tenants affected; data categories; likely cause; containment; integrity checks; restoration; communication decisions; legal review; owner; follow-up actions; test preventing recurrence.

## Preparedness
Define 24/7 escalation contacts, vendor contacts, severity thresholds, on-call roles, backup restore and customer communication templates before production. This document is a framework; environment-specific steps must be added.
