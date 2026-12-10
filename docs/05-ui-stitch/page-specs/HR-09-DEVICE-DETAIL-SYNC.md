# HR-09 — Attendance Device Detail and Sync Health

## Metadata
Module: HR/Biometric Attendance. Status: DRAFT. Roles: Attendance Admin, HR Manager read-only where permitted. Entity: AttendanceDevice, DeviceSyncRun, AttendancePunchEvent.

## Sections
Identity/vendor/serial; tenant/branch/location; adapter and firmware; connection/auth status (no secret display); last successful sync; event cursor; backlog; recent sync history; error summary; recent events count.

## Actions
Test connection; sync now; rotate credential; disable/retire. Each operation is permission controlled, audited and idempotent where retried.

## Reliability display
Show sync start/end, fetched/accepted/duplicate/quarantined/failed counts, cursor checkpoint and next retry. Do not report "synced" until events have been durably persisted.

## States
Connected; offline; authentication failed; cursor stalled; backlog; rate limited; adapter unsupported; last sync stale.

## Acceptance
Device errors visible; sync counts reconcile; cursor does not advance before persistence; credentials not readable; retries do not duplicate punches; tenant boundary enforced.
