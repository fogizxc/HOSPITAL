# Transaction and Concurrency Design

## Purpose
Define what must be atomic, what may be asynchronous and how simultaneous staff actions avoid lost updates or duplicate side effects.

## Transaction principles
- One database transaction for a single domain invariant.
- Never hold database locks while waiting for a third-party network response.
- Use an outbox when a committed business action must publish an event.
- Consumers use idempotency and their own transaction.
- Cross-module workflows are sagas/process managers only when compensating actions and intermediate states are documented.
- Never use an unbounded distributed transaction across provider APIs.

## Critical atomic operations
- Patient creation + tenant-scoped patient number assignment.
- Appointment slot validation + booking creation.
- Emergency designation + queue-entry activation + priority audit + outbox.
- Prescription signature + immutable version + routing outbox.
- Dispense confirmation + stock ledger decrement + dispense record.
- Invoice finalization + invoice number allocation + audit.
- Verified payment + payment record + invoice allocation.
- Attendance event persist + dedupe key + processing/outbox marker.
- Attendance correction + approval audit.

## Optimistic concurrency
Version important mutable entities (appointments, draft notes, prescriptions, invoices, stock reservation and configuration). Commands must include expected version or ETag. Return a conflict for stale edits rather than overwrite another user's work.

## Slot races
Two users may attempt to book the same clinician slot simultaneously. Use a database constraint/locking strategy that prevents unintended double booking; UI availability check is advisory only.

## Queue races
Emergency entries must sort by server-recorded queue-entry time with a stable tie-breaker. Concurrent inserts receive authoritative sequence/time in the persistence layer. Client sorting is never authoritative. Queue projections are rebuildable.

## Stock races
Prevent overselling through atomic reservation/decrement policy. A stock read followed by a later independent decrement is unsafe. Use version/row lock/conditional update and ledger entry in one transaction.

## Financial invariants
Invoice totals equal line calculations under approved rounding. Payment allocations cannot exceed verified collected amount or invoice outstanding balance unless an explicit credit/overpayment design exists. Duplicate provider events cannot double-post.

## Failure handling
Validation errors are not retried. Transient infrastructure errors may retry with idempotency. Unknown outcome after timeout must be reconciled by querying the source/transaction reference rather than blindly repeating irreversible operations.
