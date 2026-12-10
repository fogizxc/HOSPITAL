# Attendance Calculation Rules

## Source facts
Raw device punches are immutable and retain device time and server receive time. AttendanceDay is derived and reproducible from punch events plus a versioned policy.

## Employee/device mapping
Resolve vendor code using effective mapping for event's source time and device. Unknown or ambiguous mapping is quarantined. Never use name similarity to auto-assign.

## Multiple devices
Punches from multiple registered devices contribute to the same employee day when mapping and policy permit. Dedupe same device event ID. Similar timestamps across separate devices are not automatically duplicates. Track clock offset and source device.

## Shift policies
Calculation considers timezone, shift start/end, overnight boundary, grace-in/out, breaks, weekly off, holidays, approved leave, overtime authorization and rounding. Every rule must be effective-dated.

## Missing/ambiguous punches
Do not invent a missing in/out. Mark exception and use correction request/approval. A late offline-synced punch may cause recalculation and must be traceable.

## Corrections and period lock
Correction adds a separate adjustment with requester, approver, reason, old calculation, new calculation and timestamp. Locked payroll period corrections require elevated approval and produce a revised payroll input.

## Open policies
Exact grace, overtime, break, holiday, rounding, shift assignment, manual fallback and payroll integration must be decided by organization and validated legally.
