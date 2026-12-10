# Transactional Data and Migration Policy

## Migration process
Every schema change has a unique migration ID, owner, purpose, preconditions, forward change, rollback or forward-recovery path, data backfill, lock/runtime analysis, test fixture, deployment order and compatibility note.

## Expand-and-contract
For live data:
1. Add backward-compatible new schema.
2. Deploy code that writes compatible old/new fields if required.
3. Backfill in bounded batches with progress and verification.
4. Switch reads.
5. Stop old writes.
6. Remove obsolete structure only after release and backup review.

## Destructive changes
Require explicit review, backup/restore proof, affected tenant/data analysis and owner approval. Never drop signed clinical history, invoices, payments, stock ledger, raw attendance punches or audit history as a cleanup shortcut.

## Seed data
Version roles, permission catalogue, module keys, default statuses, document types and system configuration. Seed tenant demo data only with synthetic fixtures. Seeds must be idempotent and environment-safe.

## Data repair
Prefer audited compensating records, not direct SQL edits. Any emergency repair requires incident ID, query/script review, backup, affected-row count, approval and post-repair reconciliation.

## Compatibility
Application version N and N-1 deployment compatibility must be defined for rolling deploys and workers. Event schemas require versioning. Migration and worker rollout order documented.

## Restore
Backup restore must restore DB and object storage references coherently. Run restore drills and integrity reconciliation.
