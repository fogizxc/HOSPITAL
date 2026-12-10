# State Machine Catalogue

## Rule
State changes happen through named commands/use cases. Do not allow arbitrary status updates from the frontend. Every transition defines actor permission, precondition, side effects, event, idempotency and failure behavior.

## Appointment
booked → confirmed → arrived → waiting → in_consultation → completed; alternate cancelled, no_show, rescheduled. Emergency designation is a priority attribute and queue-entry trigger, not a replacement appointment status.

## Queue entry
waiting → called → in_consultation → completed; alternate paused, transferred, cancelled, no_show, removed_with_reason. Re-entry creates a new episode.

## Encounter
draft/open → in_progress → signed/closed → amended/superseded where supported. Exact encounter state and whether open with pending diagnostics remains configurable/open.

## Clinical note
draft → review → signed → amended/superseded. Signed version immutable.

## Prescription
draft → awaiting_signature → signed → amended/superseded/cancelled. Pharmacy routing is a separate state (not_eligible/pending/accepted/failed/rejected).

## Pharmacy order
requested → received → acknowledged → reviewing → awaiting_patient/partially_available/ready → partially_dispensed/dispensed/cancelled/rejected. Exact partial/backorder rules require approval.

## Dispense
draft → confirmed → reversed_by_return/adjustment. Actual stock movement occurs only on confirmed dispense.

## Invoice
draft → issued → partially_paid → paid, plus voided, overdue, refunded, partially_refunded. Finalized invoice immutable.

## Payment
initiated → pending → verified/failed/cancelled/expired; verified may be reversed/refunded as separate financial events.

## Lab
ordered → pending_collection → collected → received → processing → awaiting_authorization → authorized → report_released; rejected/recollection/cancelled alternatives.

## Radiology
ordered → scheduled → arrived → in_progress → study_available → reporting → authorized → report_released; cancelled/rescheduled alternatives.

## Attendance
device event received → validated → mapped/processed or quarantined/rejected; AttendanceDay is recalculated/approved/locked as independent derived states.

## Subscription
trial → active → past_due → grace → restricted/suspended → renewed/reactivated/cancelled/expired; timing and restrictions require owner approval.
