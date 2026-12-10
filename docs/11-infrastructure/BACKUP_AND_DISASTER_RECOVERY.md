# Backup and Disaster Recovery

## Status
Backup interval, retention, RPO and RTO must be approved based on legal duties, business needs and cost. This document defines minimum required design.

## Protected assets
Transactional database; object storage documents/images; audit/event/outbox data; configuration; integration metadata; encryption key recovery material; infrastructure configuration and deployment artifacts.

## Backup policy
- Automated encrypted backups.
- Point-in-time recovery where database supports it.
- Object storage versioning/replication as appropriate.
- Separate credentials/account boundary for backups.
- Defined retention and deletion policy.
- Backup completion and failure alerts.
- Backup manifest and integrity validation.
- Do not back up secrets in plaintext.

## Recovery
1. Declare incident and recovery authority.
2. Identify target recovery point.
3. Isolate restore environment.
4. Restore database and object storage consistently.
5. Apply compatible schema/application version.
6. Replay durable outbox/events safely.
7. Reconcile payments, stock, attendance events and document references.
8. Validate tenant counts and critical invariants.
9. Approve return to service and communicate status.

## Restore drills
Run scheduled restore exercises with measured duration and integrity checks. A backup is not considered valid until restore has been tested.

## RPO/RTO
Set per critical service and record approved owner. Emergency queue may rebuild from persisted appointments/events. Signed records/payment/stock/attendance facts require stricter preservation.

## Acceptance
Successful isolated restore; document checksum verification; replay idempotency; payment and stock reconciliation; measured recovery time; incident evidence.
