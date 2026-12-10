# Queue and Realtime Architecture

## Separate scheduling from waiting queue
Appointment is the booking/visit record. QueueEntry is a time-bounded waiting episode. Doctor dashboard is a projection of eligible QueueEntries. Do not model queue position as a mutable field manually edited by frontend.

## Queue ownership
Queue domain owns ordering rules and queue lifecycle. Appointment domain owns booking status/assignment. Queue projection can be rebuilt from source events and audit records.

## Emergency ordering
Emergency entries appear above Routine waiting entries for the assigned doctor and branch. Emergency FIFO uses server-created emergency_entered_at/queue_entered_at ascending, plus stable unique tie-breaker. Emergency A remains #1 and later Emergency B #2. Routine entries follow the configured routine comparator. The system does not clinically assess severity.

## Queue status transitions
waiting → called → in_consultation → completed, with alternate transitions for paused, transferred, cancelled, no_show or removed_with_reason. Only eligible waiting records receive a waiting rank. Re-entry creates a new QueueEntry episode; preserve previous episode history.

## Realtime delivery
Possible transport: authenticated WebSocket, server-sent events or bounded polling. Choice is deployment-specific. Events are tenant/branch/doctor scoped. Clients must fetch an authoritative snapshot on initial load/reconnect and reconcile sequence/version gaps.

## Realtime payload
Minimal fields: queue entry ID, doctor/branch, status, position, category (Emergency/Routine), changed-at and queue version. Patient details are fetched under normal authorization; do not broadcast clinical content.

## Operational metrics
Queue projection lag, oldest pending update, subscription count, reconnect rate, queue snapshot latency, event drops and rebuild duration.

## Failure/recovery
If realtime transport fails, show last-updated/stale status and refresh by API. A queue rebuild must derive the same order deterministically. Never let a stale browser push a prior rank back to server.
