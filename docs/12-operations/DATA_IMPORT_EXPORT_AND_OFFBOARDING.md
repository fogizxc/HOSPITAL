# Data Import, Export and Customer Offboarding

## Import principles
Imports are tenant-scoped, previewed, validated and auditable. Never directly bulk-write into production without staging, mapping, validation and rollback/reconciliation plan.

## Import pipeline
Upload → malware/type scan → parse → map columns → validate references → preview errors/duplicates → authorize import → idempotent batch processing → reconciliation report → approve completion.

## Data domains
Patient demographics, appointments (if valid), employees, service catalogues, medicine catalogues, stock opening balances, schedules and historical records. Clinical/financial historical import requires separate mapping and sign-off; never fabricate signatures or verification evidence.

## Duplicate handling
Patient duplicate candidates are reviewed within tenant. Phone alone cannot auto-merge. Preserve source system IDs and mapping table. Failed rows remain downloadable in a protected report.

## Export
Export only authorized tenant/branch data. Define formats, filters, date ranges, masking, audit, expiry, secure delivery and integrity checks. Large exports are asynchronous.

## Offboarding
Verify owner request and legal hold; revoke users/integrations/device credentials; provide contractually agreed export; document retained records and retention duties; prevent new write operations according to expiry policy; preserve audit and legally required records.

## Migration validation
Count and reconcile records, references, attachments, invoice totals, payment allocation, stock quantities and attendance totals. Obtain owner acceptance before cutover.
