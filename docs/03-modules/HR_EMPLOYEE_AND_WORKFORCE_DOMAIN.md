# HR Employee and Workforce Domain Specification

## Ownership
HR owns employee identity within tenant, employment lifecycle, department/designation, manager, branch membership, credentials/qualification metadata, shifts, rosters, leave and payroll input exports. Attendance owns raw terminal punches and calculated attendance facts.

## Employee record
Employee ID; legal/preferred display name; contact; emergency contact; employment type/status; joining/exit dates; departments/designation; reporting manager; branch access; credentials/registration metadata where applicable; user account link; created/updated audit. Store only information needed for employment and service.

## Lifecycle
invited/preboarding → active → on_leave/suspended → exited/archived. Effective dates control permissions, schedule and device mapping. Exited employee history remains retained under policy.

## Workforce
Shift template, roster assignment, weekly off, holiday calendar, leave request, shift swap/coverage and approval. Changes are effective-dated and audited.

## Credential handling
Professional license/registration verification must be defined by the organization and applicable rules. Store verifier, evidence reference, status and expiry; do not claim verified from self-entry alone.

## Attendance interaction
HR assigns employee to shift; fingerprint attendance resolves terminal punches; daily attendance projection is reviewed; correction appended by authorized approver; approved attendance totals can be exported for payroll.

## Payroll boundary
This domain may provide attendance inputs, employee master data and configured earnings/deductions metadata. Statutory payroll, tax, PF/ESI and labor rules require separate jurisdiction-specific specification before implementation.

## Acceptance
Employee deactivation does not delete records; branch assignment enforced; effective-dated shifts; attendance corrections auditable; role changes revoked; protected credentials masked.
