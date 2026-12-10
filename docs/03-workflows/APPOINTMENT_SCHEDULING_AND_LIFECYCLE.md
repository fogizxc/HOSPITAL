# Appointment Scheduling and Lifecycle

## Purpose
Define creation, assignment, arrival, queue placement, reschedule, completion and cancellation. Appointment booking, queue entry, consultation, invoice and payment are separate records.

## Required appointment data
Tenant, branch, patient, service/department, doctor (or explicitly supported shared queue), scheduled start/end where applicable, appointment type, fee snapshot, source, status, creator and timestamps. Emergency designation is separately permission-controlled and audited.

## Scheduling rules
- Display in organization/branch timezone; persist UTC.
- Validate doctor schedule, branch hours, leave/holiday, slot duration and conflicts.
- Prevent conflicting bookings under concurrency using transactional validation/constraints.
- Overbooking only by explicit approved configuration; default is no accidental overbooking.
- Fee snapshot follows approved billing policy; historical appointment fee must not silently change when price list changes.
- Notification does not substitute for persisted appointment.

## Appointment types
Scheduled, follow-up, walk-in and Emergency visit. An Emergency visit is an immediate operational encounter, not a future routine slot unless a separate approved workflow says otherwise.

## Lifecycle
Suggested states: booked, confirmed, arrived, waiting, in_consultation, completed, cancelled, no_show, rescheduled. All transitions are validated and status history retained.

## Queue-entry rules
- Routine scheduled appointment: QueueEntry created when check-in/arrival is recorded, under the approved routine workflow.
- Walk-in: QueueEntry created as part of arrival/registration.
- Emergency appointment/visit: when created or marked Emergency for a doctor, create/activate its Emergency QueueEntry immediately. This is the confirmed owner requirement. Timestamp is server-generated at that moment. The queue places it ahead of Routine entries and after previously waiting Emergency entries (FIFO).
- If staff marks an existing appointment Emergency, it enters the Emergency group at the time of marking; do not backdate it using scheduled time.
- Emergency must be associated with the correct doctor/branch; never insert into every doctor's queue.

## Reschedule
Preserve original schedule and status history. A reschedule is a traceable transition or linked replacement; do not overwrite history. Preserve payments/refunds and notification references. Idempotency prevents duplicate active appointments.

## Cancellation/no-show
Record actor/time/reason. Define cancellation cutoff/refund separately. Close active queue entry while preserving history. An Emergency entry removed before consultation requires a reason.

## Walk-in
Create visit with no prior slot; assign service/doctor; record arrival; create Routine or Emergency queue entry according to selected visit type and permission.

## Acceptance
Concurrent same-slot prevention; doctor leave; timezone; duplicate create; reschedule history; cancelled/no-show removal; walk-in; emergency insertion immediately at creation/marking; emergency FIFO; fee snapshot; tenant/branch isolation.
