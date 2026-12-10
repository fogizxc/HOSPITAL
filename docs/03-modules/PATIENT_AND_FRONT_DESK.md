# Patient and Front Desk Module

## Responsibilities
Own patient registration/search, organization-specific identifiers, contact data, appointment creation, check-in, queue-facing reception operations, permitted consultation billing and patient document handover.

## Patient registration
Search current organization before create. Search can use patient ID, name, verified contact and approved demographics. Display match confidence and warning; no automatic merge based only on phone. Create a tenant-scoped Patient ID. Record source, creator and timestamps.

## Appointment creation
Required fields are organization, branch, patient, service/department, doctor or explicitly supported unassigned queue, appointment date/time, appointment type, fee snapshot and creator. Emergency designation is a separate controlled flag with actor, timestamp and audit. Patient confirmation is optional communication and not a substitute for persisted appointment.

## Appointment lifecycle
Proposed states: booked, confirmed, arrived, waiting, in_consultation, completed, cancelled, no_show, rescheduled. Maintain status history and cancellation/reschedule reason. Appointment booking and queue-entry creation are different concepts.

## Doctor assignment
Save assignment to the source appointment. Publish event so the correct Doctor queue updates automatically. Reassignment is audited and updates old/new queue projections.

## Front Desk dashboard
Today's appointments, walk-ins, waiting patients, emergency flags, late arrivals, cancellations, doctor availability, pending invoices, document handover and message delivery. Users only see authorized branches/departments.

## Patient profile
Identity, contacts, demographics, permitted encounter timeline, documents, appointments and consent preferences. Sensitive clinical sections obey separate permissions.

## Handover
When no Pharmacy, Doctor/Front Desk can print/provide signed prescription and appointment/consultation documents. When Pharmacy is active and receives a signed prescription, Front Desk shows routing/dispensing status without impersonating pharmacist actions.

## Edge cases
Shared phone; changed phone; duplicate appointment retry; doctor leave; late arrival; emergency designation; walk-in; patient under guardian; cancellation after payment; reschedule; network outage; wrong branch; document reprint/version.

## Acceptance
Patient IDs unique per org; same phone may exist for multiple family members; doctor assignment updates the correct queue; emergency flag is authorized/audited; no cross-tenant search; no manual duplicate re-entry; disabled Pharmacy path remains valid.
