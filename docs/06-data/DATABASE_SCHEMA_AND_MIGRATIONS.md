# Database Schema and Migration Plan

## Status
The logical model exists; final physical schema is NOT APPROVED. Do not generate production migrations solely from entity names in DOMAIN_MODEL.md.

## Design deliverables required
- ERD with cardinality and ownership.
- Table definitions with column types, nullability and defaults.
- Tenant/branch scoping and composite foreign keys.
- Unique constraints and indexes.
- Check constraints and state-transition strategy.
- Soft-delete/archive policy by entity.
- Audit/version tables.
- Data retention classes.
- Migration order and seed/reference data.
- Backup/restore and rollback/forward-fix plan.

## Relational design rules
- Tenant-scoped uniqueness for human IDs (e.g. organization_id + patient_number).
- Foreign-key consistency across tenant and branch.
- Separate appointment from queue entry, encounter, invoice, payment and document.
- Separate prescription from signed prescription version and PharmacyOrder.
- Separate raw attendance punch from derived AttendanceDay and correction.
- Use append-only/immutable event or ledger tables for signed clinical versions, finalized financial actions, stock movements and source attendance events.
- Money uses integer minor units or fixed decimal with currency; never binary float.
- Use UTC timestamps and explicit timezone metadata for external devices/organization rendering.
- Store large PDFs/images in object storage with metadata/hash, not arbitrary database blobs unless an approved design requires it.
- Add indexes based on measured query patterns, especially tenant/branch/date/status/doctor queue lookups.
- Avoid polymorphic foreign keys without a validated integrity strategy.

## Migration rules
Each migration has identifier, author, purpose, preconditions, forward operation, rollback or forward-recovery strategy, data backfill, lock/runtime impact, test, and release compatibility note. Destructive changes require backup and owner review. Use expand-and-contract for rolling deployment.

## Seed data
Reference data (roles, permission catalogue, default statuses, module keys) must be versioned and deterministic. Tenant demo data must be synthetic. Never seed real patients or production secrets.

## Data integrity tests
Tenant isolation, uniqueness, foreign keys, concurrency slot conflicts, queue ordering, one Pharmacy order per signed version/destination, payment idempotency, stock ledger reconciliation, attendance event uniqueness, signed record immutability and invoice balance invariants.
