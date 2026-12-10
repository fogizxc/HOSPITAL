# Attendance Punch to Payroll Input Workflow

## Workflow
1. HR creates employee and active employment dates.
2. HR assigns branch, department and effective-dated shift/roster.
3. Attendance Admin registers fingerprint terminal and maps the device-specific employee code to the Lumora employee.
4. Employee enrolls fingerprint using approved device/vendor process. Central storage of raw templates is not the default.
5. Employee punches at any permitted registered terminal.
6. Device or site gateway sends event; adapter authenticates, validates, deduplicates and persists raw punch.
7. Unknown employee code is quarantined; do not guess the employee.
8. Attendance processor calculates daily record using the effective shift, local timezone, grace, break, overnight and holiday policy.
9. HR reviews missing/late/clock-skew/duplicate exceptions.
10. Employee/manager may request regularization; authorized approver adds correction record, preserving source punch.
11. HR closes an attendance period according to policy and exports approved data to Payroll.
12. Payroll consumes totals; it does not rewrite raw punch data.

## Multiple terminals
An employee may punch on any device mapped to them. All events feed the same daily attendance timeline. Deduplication is device-scoped; different terminal events are not duplicates merely because timestamps are close. Clock offsets and late/offline synchronization are handled explicitly.

## Reconciliation
Compare device event counts/cursor with ingested records; report missing ranges, duplicates, unmapped codes and delayed events. Cursor advances only after durable persistence.

## Payroll controls
Attendance corrections after period close require elevated approval and create a revised export/version. Salary and statutory deductions are outside punch calculation and need separate payroll specification.
