# Appointment Queue and Emergency Priority

## Confirmed requirement
An appointment created for a doctor and marked Emergency must appear at the top of that doctor's waiting list. If Emergency A is already position 1, newly created Emergency B is position 2. Every Emergency waiting patient appears above Routine waiting patients.

## Scope
Queue is per organization, branch and doctor (or explicitly configured shared queue). Do not insert a patient into every doctor's list. Only eligible waiting entries are ranked; cancelled, completed, no-show and in_consultation entries are excluded from waiting order.

## Emergency entry operation
1. Validate the appointment's tenant/branch and doctor assignment.
2. Check appointment.mark_emergency permission.
3. Record emergency flag, actor, timestamp and reason/source.
4. Create or transition exactly one active QueueEntry.
5. Set emergency_entered_at and queue_entered_at using server time.
6. Publish queue event/outbox and update doctor queue.
7. Audit change and notify assigned doctor.

Reassignment closes the old doctor's queue entry and opens one destination queue entry, with destination queue-entry time set when it enters the new queue. Preserve original appointment history.

## v1 deterministic ordering
1. Emergency waiting entries first.
2. Emergency group: queue_entered_at ascending (FIFO), then stable queue_entry_id.
3. Routine waiting entries after all Emergency entries.
4. Routine default proposed order: checked_in_at ascending, scheduled_start_at ascending, queue_entry_id ascending.
5. Current consultation and terminal statuses are not part of the waiting list.

Example:
| Position | Entry | Type | Entered |
|---:|---|---|---|
| 1 | Emergency A | Emergency | 10:01 |
| 2 | Emergency B | Emergency | 10:08 |
| 3 | Routine C | Routine | 09:45 |
| 4 | Routine D | Routine | 10:04 |

A routine patient checked in earlier still remains below Emergency entries. A newly entered Emergency does not move an older Emergency down.

## Safety and override
This is not triage and does not infer severity. No algorithm or AI evaluates symptoms. **PROPOSED:** an authorized clinician may manually override FIFO only with reason; record old/new rank, actor, timestamp, reason and source. Owner/clinical governance must approve this policy before implementation. No hidden acuity levels.

## Active consultation
A new Emergency goes to the top of the waiting list. It does not forcibly terminate a consultation already in progress. Alert/acknowledgement behavior is proposed and requires policy approval.

## Queue states
waiting, called, in_consultation, paused, transferred, completed, cancelled, no_show, removed_with_reason. Re-entry creates a new queue episode and audit history.

## Doctor page requirements
Show rank, patient display name/ID, Emergency badge, appointment/check-in time, wait duration, current status and assigned doctor. Emergency must be clear without exposing protected diagnosis details. Update live or within an approved latency target.

## Acceptance tests
EMQ-001 first Emergency is rank 1; EMQ-002 second is rank 2; EMQ-003 third is rank 3; EMQ-004 all Emergency above all Routine; EMQ-005 FIFO remains deterministic on reload/rebuild; EMQ-006 terminal states excluded; EMQ-007 no duplicate active entries; EMQ-008 tenant isolation; EMQ-009 reassignment correct; EMQ-010 permission required; EMQ-011 override audited; EMQ-012 active consult not forcibly interrupted; EMQ-013 concurrent inserts deterministic; EMQ-014 doctor view updates within target.
