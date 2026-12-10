# Event Catalogue

## Envelope
event_id, event_type, schema_version, occurred_at, recorded_at, organization_id, branch_id, aggregate_type, aggregate_id, actor reference where applicable, correlation_id, causation_id and minimal versioned payload.

## Organization/entitlement events
organization.created/activated/suspended; branch.created/updated; membership.invited/activated/revoked; role.assignment_changed; entitlement.activated/changed/suspended/expired.

## Patient/scheduling/queue events
patient.registered/updated/merged; appointment.created/assigned/checked_in/emergency_marked/rescheduled/cancelled/no_showed/completed; queue.entry_created/called/started/transferred/completed/removed; queue.priority_overridden.

## Clinical events
encounter.opened/updated/closed; clinical_note.signed/amended; prescription.created/signed/amended/cancelled. Do not publish full clinical content unless required and authorized; prefer immutable reference/version hash.

## Pharmacy/stock events
pharmacy.order_requested/created/acknowledged/rejected; pharmacy.item_fulfilled/partially_fulfilled; pharmacy.dispense_completed/returned; stock.received/transferred/adjusted/expired.

## Diagnostics events
lab.order_created/sample_collected/result_entered/report_authorized/report_released; radiology.order_created/study_available/report_authorized/report_released.

## Finance events
invoice.issued/finalized/voided; payment.initiated/verified/failed; allocation.created; refund.requested/approved/completed; settlement.reconciled.

## Attendance events
attendance.device_registered/device_offline/device_online; attendance.punch_received/punch_quarantined/punch_processed; attendance.day_calculated/corrected/approved.

## Document/notification events
document.generation_requested/generated/failed; document.handed_over; message.queued/submitted/delivered/failed.

## Event governance
Each event has owner, producer, consumer list, schema, data classification, authorization, idempotency, retry/dead-letter, retention and compatibility. Additive changes may be backward-compatible; breaking changes require new schema version and consumer migration plan.
