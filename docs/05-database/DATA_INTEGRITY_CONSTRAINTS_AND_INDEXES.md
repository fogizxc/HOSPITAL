# Data Integrity, Constraints and Index Strategy

## Core uniqueness
- Organization code unique according to platform policy.
- Patient number unique within organization.
- Appointment external/idempotency key unique within tenant/user scope.
- Active booking conflict constrained for doctor/resource/time according to slot capacity.
- One active queue episode per visit/doctor at a time.
- Queue entry tie-breaker stable and unique.
- Prescription version number unique per prescription.
- Pharmacy order unique for eligible signed version + destination + purpose.
- Provider transaction reference unique within provider merchant account.
- Attendance vendor event ID unique within device when provided.
- Vendor employee code mapping unique per device/effective active period.
- Invoice number unique per tenant/branch/financial sequence.
- Document version unique per document.

## State constraints
Only permitted transition commands can update state. Database check constraints should enforce simple invariants; complex transitions use domain service and version check.

## Amount invariants
Invoice total equals subtotal + tax - discounts +/- approved adjustments under documented rounding. Payment allocations cannot exceed verified payment amount. Refund cannot exceed refundable collected amount net of prior refunds.

## Stock invariants
Stock ledger movements reconcile to on-hand. Dispense quantity cannot exceed available/approved reservation. Expired/quarantined stock excluded. Transfer-out/in reconcile; in-transit is separate.

## Queue invariants
Emergency rank computed server-side from priority class and server timestamp; client cannot write position. There is at most one active waiting entry for the same visit/doctor episode.

## Attendance invariants
Raw punch event immutable. A duplicate vendor event has one processing effect. Unknown mappings do not resolve by name or guessed employee. AttendanceDay is rebuildable using source events and calculation policy version.

## Suggested indexes
Tenant + branch + date/status; doctor + queue state + emergency timestamp; appointment doctor/time; patient number/name search strategy; invoice status/date; payment provider reference; stock location/item/batch/expiry; device ID + event cursor/time; employee + shift date; document source and tenant metadata.

## Query-plan process
Capture representative query plans and load data before choosing index combinations. Avoid adding broad indexes without write-cost analysis. Test tenant leading columns and high-volume queues.
