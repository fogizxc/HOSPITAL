# DOC-02 — Doctor Assigned Appointment Queue

## Metadata
Module: Doctor workspace. Status: READY_FOR_STITCH. Roles: Doctor, delegated clinical assistant where approved. Entities: Appointment, QueueEntry, Patient, Branch, Encounter.

## Purpose
Show the doctor's own waiting list with Emergency patients above Routine patients and one-click access to the next eligible encounter.

## Layout
Doctor/branch header; current consultation panel (if any); Emergency waiting group; Routine waiting group; patient rows; queue status/elapsed time; notification area.

## Queue row
Position; Emergency badge or Routine label; patient display name; patient ID; appointment/scheduled time; checked-in/queue-entered time; waiting duration; relevant non-sensitive flags; status. Do not display diagnosis to users without clinical permission.

## Ordering
Use server-returned ordering. Emergency group first, queue_entered_at ascending then stable ID. Routine group follows configured routine comparator. The example Emergency A #1, Emergency B #2, all Routine below. Frontend must not re-sort.

## Actions
Open patient pre-consultation view; call patient (if state supported); start consultation; refresh/reconnect. Priority override must not be shown unless the organization has approved the policy and the user has the exact permission.

## Active consultation
Show active encounter separately from waiting list. A new Emergency does not automatically terminate it. Alert behavior remains governed by approved policy.

## States
No queue; loading; offline/stale; Emergency arrival; patient called; in consultation; transferred; failed queue refresh; permission/branch denied.

## Acceptance
EMQ-001..014 from queue spec; role scope; no patient data leakage; ordering matches server projection; reconnect catches up; user cannot arbitrarily drag/drop rank.
