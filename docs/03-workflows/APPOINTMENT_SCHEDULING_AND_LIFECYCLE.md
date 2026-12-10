# Appointment Scheduling and Lifecycle

## Purpose
Define how an appointment is created, assigned, rescheduled, checked in, queued, completed or cancelled. Appointment booking is not the same as queue entry, consultation, invoice or payment.

## Required appointment data
Tenant, branch, patient, service/department, doctor or explicitly configured unassigned pool, scheduled start/end, appointment type, source (desk/walk-in/portal/integration), fee snapshot, status, created-by and timestamps. Emergency designation is separately permission controlled and audited.

## Scheduling rules
- Use organization/branch timezone for display; persist UTC timestamps.
- Validate doctor schedule, branch availability, leave/holiday, slot duration and conflicting appointments.
- Prevent conflicting booking under concurrency using transactional validation and database constraints/locking.
- Allow approved overbooking only as an explicit configuration with audit; default should be no accidental overbooking.
- Fee is snapshotted at booking or invoice time according to owner-approved billing policy; do not silently rewrite historical appointments when price list changes.
- Appointment confirmation message is independent of appointment persistence.

## Lifecycle
Suggested: draft (internal form only), booked, confirmed, arrived, waiting, in_consultation, completed, cancelled, no_show, rescheduled. Exact state transitions require validation; no arbitrary status patch.

## Queue entry
Appointment exists after booking. A QueueEntry is created when the configured queue-entry condition occurs (typically check-in, or immediate Emergency entry if the owner confirms emergency appointments can enter before arrival). **OPEN:** whether Emergency appointment enters doctor waiting queue at booking or only when patient is physically checked in. The current user requirement says Emergency appointments must rise to top; the exact trigger must be confirmed before implementation.

## Reschedule
Keep original appointment and status history. Create linked replacement or explicit reschedule version; do not erase old scheduled time. Preserve payment/refund references and communication history. Prevent duplicate active bookings from repeated requests.

## Cancellation/no-show
Record actor, timestamp and reason. Define cancellation cutoff, refund eligibility and no-show policy separately. Remove eligible queue entry while preserving historical record.

## Walk-in
Walk-in is an appointment/visit source with no prior scheduled slot. Assign doctor and service, record arrival and add to the appropriate queue according to approved priority.

## Acceptance cases
Concurrent same-slot booking; schedule unavailable; doctor leave; timezone/DST where applicable; duplicate create retry; reschedule audit; cancelled queue removal; no-show; walk-in; Emergency entry trigger; fee snapshot; branch isolation.
