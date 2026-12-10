# Emergency and Queue Business Rules

## Confirmed rules
- Emergency appointment/visit created or marked for a selected doctor enters that doctor's active Emergency queue immediately.
- Existing Emergency waiting patients keep their order; later Emergency entries join after them.
- All Emergency waiting entries precede all Routine waiting entries.
- Emergency order is FIFO by server-recorded queue-entry timestamp, stable ID tie-break.
- Client cannot set rank or timestamp.
- Emergency priority is not clinical triage and does not infer severity.
- New Emergency does not automatically terminate an active consultation.
- Reassignment closes old queue entry and creates destination queue entry with preserved history.
- Cancelled, completed, no-show and in-consultation items do not count as waiting ranks.

## Permission and audit
Emergency designation requires explicit permission. Record actor, source, time, branch, doctor and reason. Override is not approved by default; if approved later, require a designated clinical role and reason, with old/new rank preserved.

## Routine order
Routine comparator (check-in vs scheduled time vs provider manual call) is currently proposed and must be approved before queue implementation.

## Display
Show Emergency label, rank, time entered and waiting duration. Do not show diagnosis to unauthorized staff. Text/icon accompanies color.
