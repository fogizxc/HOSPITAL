# ADR-0003: Transactional Outbox for Critical Events

Status: PROPOSED.

## Context
Appointment queue projection, prescription-to-Pharmacy, payment updates and attendance processing must survive process crashes and duplicate delivery.

## Proposal
Commit source state plus outbox event in one database transaction. Publish asynchronously. Consumers persist processed-event/idempotency state atomically.

## Consequences
Requires outbox cleanup/retention, retry and dead-letter operations, schema versioning and monitoring. At-least-once delivery is assumed; exactly-once effect is achieved through idempotent business handling, not guaranteed network delivery.
