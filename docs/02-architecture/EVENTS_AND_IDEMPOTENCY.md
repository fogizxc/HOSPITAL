# Events, Transactions and Idempotency

## Event envelope
Every internal event contains event_id, event_type, schema_version, occurred_at, recorded_at, organization_id, branch_id, aggregate_type/id, actor type/id where available, correlation_id, causation_id and minimal payload. Timestamps are UTC; no secrets, biometric templates or unnecessary clinical text.

## Candidate events
patient.registered; appointment.created; appointment.assigned; appointment.checked_in; appointment.marked_emergency; queue.entry_created; queue.priority_overridden; encounter.opened; prescription.signed; pharmacy.order_created; pharmacy.order_acknowledged; pharmacy.dispense_completed; invoice.finalized; payment.verified; payment.failed; refund.completed; document.generated; document.delivery_requested; attendance.punch_received; attendance.device_sync_completed.

## Transactional outbox
1. Validate actor, tenant, branch, permission and current state.
2. Commit authoritative source update plus outbox row in one transaction.
3. Publisher sends event.
4. Consumer checks event ID and business idempotency key.
5. Consumer state and processed-event marker commit atomically.
6. Retry bounded transient failures; dead-letter unresolved items for operator review.

## Idempotency requirements
- Appointment creation: client key prevents duplicate booking on retry.
- Emergency flag: repeated command cannot create duplicate active queue entries.
- Prescription sign: immutable version per sign operation.
- Pharmacy routing: unique prescription_version + destination + purpose.
- Payment callback: provider transaction/event reference uniqueness.
- Dispensing: one stock decrement per dispense item.
- Fingerprint punch: device namespace + vendor event ID; documented fallback when absent.
- Message send: document version + recipient + purpose + template key.

## Ordering and retry
Queue order uses server-recorded queue-entry timestamps, never client time. Retry with bounded exponential backoff. Do not advance device sync cursors before events are persisted. Dead-letter queues and operator dashboards are mandatory for critical integrations.
