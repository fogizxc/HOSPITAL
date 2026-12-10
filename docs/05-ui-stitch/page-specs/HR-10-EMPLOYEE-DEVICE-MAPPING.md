# HR-10 — Employee to Device Mapping

## Metadata
Module: HR/Biometric Attendance. Status: DRAFT. Roles: Attendance Admin. Entities: Employee, AttendanceDevice, AttendanceDeviceEmployeeMapping.

## Purpose
Map each terminal's vendor-specific employee code to one Lumora employee for that tenant/branch and effective period.

## Layout
Select device; search employee; enter/select vendor employee code; current mapping table; effective dates; mapping status; save and deactivate actions.

## Rules
- Mapping is scoped to organization and device.
- Same employee may have different vendor codes on different terminals.
- A vendor code must not map ambiguously to two active employees on the same device/time.
- Preserve historical mapping so delayed offline punches resolve against the mapping valid at source time.
- Unknown codes are quarantined until mapped; do not guess.
- Deactivation closes effective_to; it does not delete prior mappings.

## Actions
Create mapping; edit future-effective mapping; deactivate mapping; resolve quarantined events after authorized mapping. Changes require audit.

## States
No devices; no employees; mapping conflict; duplicate vendor code; expired mapping; unknown code backlog; successful mapping.

## Acceptance
No cross-tenant mapping; uniqueness per device/effective period; historical offline event resolves correctly; unknown event remains quarantined until mapped; every change audited.
