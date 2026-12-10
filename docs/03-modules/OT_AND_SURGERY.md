# OT and Surgery Domain Specification

## Scope
Manage theatre resources, procedure schedule and perioperative records. Clinical content is authored and signed by authorized professionals; the platform does not decide surgical suitability or treatment.

## Core capabilities
OT room/resource setup; procedure catalogue; booking; surgeon/anaesthesia/team assignment; pre-operative checklist; consent/document verification; equipment and consumable allocation; intra-operative notes; implant/consumable traceability; post-operative/recovery record; transfer/discharge and charges.

## Lifecycle
requested → scheduled → pre_op → ready → in_progress → recovery → completed, with postponed/cancelled states. Every transition records actor, timestamp and reason.

## Safety controls
Checklist templates require clinical governance. Consent version and signer must be retained. Never treat a checkbox alone as clinical authorization if formal consent/signature is required. Role access for surgeon, anaesthesia, nursing, technician and billing is distinct.

## Inventory and finance
Consumed items create inventory ledger events linked to procedure. Billing uses price/cost snapshots and separate invoices/allocations. Reversal of unused items is auditable.

## Acceptance
Resource conflict prevention, complete team/audit history, consent/document versioning, inventory reconciliation and role-based clinical access.
