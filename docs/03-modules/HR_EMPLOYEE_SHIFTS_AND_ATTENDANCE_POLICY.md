# HR, Employee, Shift and Attendance Policy

## Responsibilities
HR owns employee record, employment status, department, designation, reporting manager, branch membership, approved schedules, shifts, leave and payroll inputs. Biometric Attendance owns device registration and raw punch events. HR consumes attendance calculations but cannot rewrite raw punches.

## Employee lifecycle
Draft → active → on_leave/suspended → exited/archived. Deactivation disables new device mapping after effective date but retains historical attendance and payroll records as required.

## Shift configuration
Define shift ID/name, branch, timezone, start/end, overnight flag, grace-in/out, break policy, minimum hours, overtime eligibility and applicable days. Rules must be effective-dated so historic attendance is calculated with the policy that applied at the time.

## Punch interpretation
Multiple device punches are facts. Shift policy determines attendance calculation. Missing punch must be flagged, not guessed. An out-of-order or late-sync event may require recalculation of the affected attendance day.

## Correction and approval
Employee/manager requests correction with date, intended correction and reason. Approver reviews source events and context. Correction is appended with approver, time and reason; original punches remain unchanged. Reopened/payroll-locked periods require special permission.

## Leave and holidays
Leave approval and holiday calendar feed attendance calculation. Approved leave must not be inferred solely from missing punch. Half-day, weekly off, public holiday and paid/unpaid leave policies are configurable and must be documented.

## Payroll boundary
Provide approved attendance totals and exceptions to payroll. Salary, deductions, overtime rate and statutory payroll calculations require a dedicated payroll specification and jurisdictional review.

## Open decisions
Attendance policy per employee group, grace period, overnight shift, break calculation, overtime approval, holiday/weekly off, missed-punch correction roles, period lock, payroll integration.
