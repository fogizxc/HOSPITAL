# Fingerprint Device Integration Contract

## Supported patterns
Device push/webhook; Lumora polling vendor API/SDK; local site gateway/agent for LAN-only devices; vendor cloud webhook. Each device adapter documents verified support. Do not promise universal hardware compatibility.

## Device identity/authentication
Each device has Lumora device ID, tenant, branch, location, vendor, model, serial, adapter version and credential status. Use per-device authentication supported by vendor (signature, token, mTLS or equivalent), allow credential rotation and revoke disabled devices.

## Normalized punch payload
event_id; organization_id; branch_id; device_id; vendor_event_id; vendor_employee_code; employee_id when resolved; device_occurred_at; server_received_at; timezone/offset evidence; punch direction/type if supported; verification method metadata; payload hash; sync batch/cursor; processing status. Never store biometric template/image in raw vendor payload.

## Pipeline
Authenticate; validate active registration; validate tenant/branch; validate schema; verify signature/replay; deduplicate; resolve mapping; quarantine unknown code; persist immutable punch; publish attendance event; recalculate projection; update cursor only after durable persistence.

## Clock and time
Store device event time and server receipt time separately. Preserve source timezone. Flag clock drift. Use organization timezone and configured shift boundary for attendance-day calculation.

## Reliability
At-least-once delivery is expected. Support pagination, cursor, replay, offline backlog and device reboot. Event consumer is idempotent. Device/event uniqueness is scoped to device. If no vendor event ID exists, use a documented composite fallback and quarantine ambiguous duplicates rather than discarding legitimate punches.

## Adapter conformance checklist
Enrollment; push/poll protocol; authentication; event ID semantics; timezone; offline capacity; cursor behavior; reboot recovery; vendor employee code lifecycle; firmware support; rate limits; API/SDK license; security/privacy; remote administration.

## Operations UI
Device directory/detail; test connection; sync now; disable/retire; credential rotation; sync history; mapping; quarantine review; backlog and last-seen. Destructive actions require confirmation and audit.
