# Database Design Standard

## Status
Technology-specific physical schema is not approved yet. This standard governs its future design and review.

## Naming and types
Use consistent singular/plural conventions, snake_case column names and explicit UTC timestamps. Use UUID/ULID or another approved collision-resistant technical ID. Human-readable numbers are separate tenant-scoped sequences. Money uses integer minor units or fixed decimal plus ISO currency code. Quantities use precision appropriate to unit. Never use floating point for money.

## Common columns
Tenant-owned tables: id, organization_id, created_at, created_by, updated_at, updated_by, version where mutable. Branch-owned records add branch_id. Not all columns apply to immutable event/ledger rows; avoid meaningless updates on append-only tables.

## Constraints
Use foreign keys, composite tenant-aware keys, unique constraints, check constraints and NOT NULL constraints to encode invariants where possible. Application validation supplements database constraints; it does not replace them.

## Audit and immutability
Signed clinical versions, finalized financial entries, stock ledger events and raw attendance punches are append-only/immutable by design. Store correction/amendment relationships. Do not use generic soft-delete to hide finalized records.

## Relationships
Avoid polymorphic foreign keys unless referential integrity is enforced. Define cardinality and cascade behavior for every relationship. Default to RESTRICT/controlled archival for clinical and financial history.

## Indexing
Design indexes from access patterns: tenant/branch + status + date, patient identifiers, doctor queue order, appointment schedule collision, invoice due/status, device/event dedupe and document source references. Confirm with query plans and representative data.

## Multi-tenancy
Tenant scope is required in every query path. Composite unique constraints should prevent cross-tenant collisions and invalid parent references. Test tenant scope in joins and nested children.

## Schema review deliverable
ERD, field dictionary, DDL/migrations, constraints, indexes, sample queries, retention, backfill plan, rollback/forward-fix and integrity tests. No implementation starts from a conceptual entity list alone.
