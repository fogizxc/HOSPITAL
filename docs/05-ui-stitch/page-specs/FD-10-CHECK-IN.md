# FD-10 — Check-in and Token Assignment

## Metadata
Module: Front Desk. Status: DRAFT. Roles: Front Desk, authorized queue staff. Entities: Appointment, CheckIn, QueueEntry.

## Purpose
Record arrival and create/activate the appropriate doctor's waiting queue entry under the approved queue-entry policy.

## Layout
Search appointment/patient; today's bookings; check-in detail panel; doctor/branch; queue classification; token/position display; primary Check-in action.

## Fields
Appointment or walk-in visit; patient identity confirmation; branch; assigned doctor; arrival time (server-generated); queue type (Emergency/Routine based on authorized appointment state); token if enabled; optional arrival note.

## Actions
- Search appointment.
- Confirm patient identity.
- Check in: validates appointment status and branch, records arrival and creates one queue episode.
- Walk-in: starts approved walk-in flow.
- Undo/correct: permission-controlled, reason required and audited.

## Rules
- Do not create duplicate active queue entries on repeated click.
- Emergency priority is based on the approved Emergency flag and server-generated queue entry time.
- Do not allow front-end to directly select position number.
- Token number and priority rank are different concepts.
- Existing active encounter must not be silently reopened.

## States
Appointment found/not found; already checked in; cancelled/no-show; wrong branch; doctor unavailable; duplicate active queue entry; check-in success; network uncertainty; permission denied.

## Acceptance
One check-in creates one active QueueEntry; queue ordering is server authoritative; server time is stored; correct doctor sees patient; cancel/no-show cannot check in without authorized override; all changes audited.
