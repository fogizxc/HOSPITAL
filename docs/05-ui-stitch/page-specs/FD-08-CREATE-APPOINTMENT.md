# FD-08 — Create Appointment / Walk-in

## Metadata
Module: Front Desk/Appointments. Status: READY_FOR_STITCH. Roles: Front Desk, Appointment Coordinator. Related: APPOINTMENT_SCHEDULING_AND_LIFECYCLE.md, APPOINTMENT_QUEUE_AND_EMERGENCY_PRIORITY.md. Entities: Patient, Appointment, DoctorSchedule, ServiceCatalogItem, QueueEntry.

## Purpose
Create a scheduled appointment or immediate visit and ensure the assigned Doctor queue updates without manual re-entry.

## Layout
Patient search/select; branch/service/department; doctor; date/time for scheduled visits; visit type; fee summary; Emergency designation; communication preferences; review/confirmation.

## Fields
Patient (required/current tenant); branch; service/department; doctor (required unless approved shared queue); visit type (scheduled/follow-up/walk-in/Emergency); date/time/duration for scheduled; fee snapshot/currency; Emergency reason/source if required; booking source; optional note; notification preference subject to consent.

## Actions
- Check availability: server evaluates schedules, leave, conflicts and capacity.
- Create routine scheduled appointment: persists booking; Doctor queue entry is created on check-in.
- Create walk-in: persists visit and active queue entry.
- Create/mark Emergency: immediately creates/activates Emergency queue entry for selected doctor using server timestamp; it appears after earlier Emergency entries and before all Routine entries.
- Save and print slip: create visit then generate appointment document.
- Cancel: return without mutation.

## Emergency rule
An Emergency visit/appointment means the patient is being registered for immediate attention. Do not treat it as a future routine slot. Permission, actor and reason are audited. The queue position is server-calculated; UI cannot choose position.

## States
Availability loading/no slot; doctor unavailable; slot conflict; created; duplicate-submit; network outcome unknown; permission denied; missing Emergency permission; service disabled; validation error.

## Acceptance
APT-FD08-01 slot conflict prevented; 02 doctor assignment updates queue; 03 Emergency queue entry created immediately; 04 FIFO position correct; 05 authorized role only; 06 fee snapshot preserved; 07 idempotent retry; 08 branch isolation.
