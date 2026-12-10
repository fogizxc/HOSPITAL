# Appointment and Scheduling Domain Specification

## Ownership
Scheduling owns clinician calendars, branch service hours, appointment slots, bookings, assignment, reschedule/cancel history and booking source. Queue owns waiting episodes and rank. Billing owns invoice/payment facts.

## Appointment types
Scheduled, follow-up, walk-in and Emergency visit. Exact labels and fee treatment are configurable. Emergency is an operational priority class, not automated triage.

## Appointment fields
Tenant/branch, patient ID, service/department, clinician ID or approved pool, appointment type, scheduled start/end, timezone context, source, fee snapshot, status/version, Emergency flag and designation audit, created/updated actor/time.

## Scheduling rules
- Validate schedule, leave, holiday, branch hours, service duration, room/resource constraints if configured.
- Prevent concurrent slot collision at persistence layer.
- Define capacity/overbooking explicitly; no accidental overbooking.
- Record appointment status history.
- Reassignment preserves old assignment.
- Reschedule preserves original slot and links new slot/history.
- Appointment notification success is not required for booking success.

## Queue rules
Routine scheduled patients enter waiting queue on check-in. Emergency appointment/visit enters the assigned doctor's Emergency queue immediately when created/marked Emergency, using server time. This decision is in DEC-008. Queue ordering is server-owned and FIFO within Emergency.

## Cancellation/no-show
Capture actor, reason, time and cancellation source. Refund policy is controlled by billing. No-show does not erase booking. Cancellation closes active queue entry, but retains history.

## Race handling
Availability display is advisory. Appointment create must validate atomically. Client retry uses idempotency key. Concurrent updates use optimistic version checks.

## Acceptance
No overlapping slot beyond approved capacity; every appointment appears in correct doctor view; emergency queue entry immediate; routine entry after check-in; history preserved; cross-branch constraints applied.
