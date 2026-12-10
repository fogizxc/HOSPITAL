# HR-08 — Attendance Device Directory

## Metadata
Module: HR/Biometric Attendance. Status: READY_FOR_STITCH. Roles: HR Manager, Attendance Admin. Entities: AttendanceDevice, Branch, DeviceSyncStatus.

## Purpose
Manage many fingerprint terminals across branches and view their operational health.

## Layout
Branch/location filters; device count summary; status filters; device table; add device action; last sync/error summary.

## Table fields
Friendly name; vendor/model; serial; branch/location; connection mode; status; last successful sync; last event received; pending backlog; adapter version; actions. Do not show secret values.

## Actions
Add/register device; open detail; test connection; trigger sync if supported; disable/retire; rotate/revoke credential through secure flow. Every sensitive action requires confirmation and audit.

## Rules
No hard-coded device count. Device belongs to one tenant and assigned branch/location. Shared cross-branch device requires explicit approved model. Disabled device cannot submit new accepted punches, but historic events remain.

## States
No devices; active; offline; needs attention; stale sync; credential expired; permission denied; service unavailable.

## Acceptance
Device registration is tenant scoped; duplicate serial/vendor identity handled; secrets masked; branch permissions enforced; health/last sync visible; no claimed support until adapter certified.
