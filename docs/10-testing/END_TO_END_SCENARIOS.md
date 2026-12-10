# End-to-End Acceptance Scenarios

All scenarios use synthetic data. Test IDs are stable references for automation and release evidence.

## Core outpatient — no Pharmacy
- E2E-OP-001: Register a new patient; server generates tenant-specific patient ID.
- E2E-OP-002: Search same phone shared by family; records remain distinct.
- E2E-OP-003: Create scheduled appointment; it appears in assigned Doctor workspace.
- E2E-OP-004: Patient checks in; one Routine queue entry appears.
- E2E-OP-005: Doctor opens encounter, authors note, signs prescription.
- E2E-OP-006: Pharmacy disabled; no Pharmacy order/invoice/stock event exists.
- E2E-OP-007: Doctor/Front Desk generates appointment slip, prescription, consultation invoice/receipt and records physical handover.

## Core outpatient — integrated Pharmacy
- E2E-PH-001: Pharmacy active/configured at branch.
- E2E-PH-002: Doctor signs prescription with medicine items.
- E2E-PH-003: One Pharmacy work item appears automatically.
- E2E-PH-004: Pharmacist acknowledges, reviews stock and records partial/full dispense.
- E2E-PH-005: Only actual quantity dispensed is deducted from batch stock.
- E2E-PH-006: Pharmacy invoice is separate from consultation invoice.
- E2E-PH-007: Payment state and dispense state follow approved policy.
- E2E-PH-008: Patient receives appropriate document package and handover is recorded.

## Emergency queue
- E2E-EM-001: Emergency A created for Doctor X enters queue at #1.
- E2E-EM-002: Emergency B created later for Doctor X appears at #2.
- E2E-EM-003: Routine patients remain below Emergency entries.
- E2E-EM-004: Emergency for Doctor Y does not appear in Doctor X queue.
- E2E-EM-005: Routine patient checked in earlier remains below emergency group.
- E2E-EM-006: New Emergency does not terminate active consultation.
- E2E-EM-007: Unauthorized Emergency designation is denied.
- E2E-EM-008: Reassignment moves queue entry with audit.
- E2E-EM-009: Cancelled/no-show/completed entries leave active waiting rank.
- E2E-EM-010: Queue rebuild yields same FIFO order.

## Finance
- E2E-FIN-001: Appointment fee invoice and payment initiation are separate.
- E2E-FIN-002: Browser success without provider verification does not mark paid.
- E2E-FIN-003: Duplicate webhook produces one payment.
- E2E-FIN-004: Payment allocates to correct invoice/tenant.
- E2E-FIN-005: Refund references original payment and preserves history.
- E2E-FIN-006: Settlement mismatch appears in reconciliation.

## Attendance
- E2E-BIO-001: Register multiple terminals in one branch.
- E2E-BIO-002: Map employee-specific vendor code on each device.
- E2E-BIO-003: Same employee punches different devices; timeline combines events.
- E2E-BIO-004: Replayed same device event has one effect.
- E2E-BIO-005: Device offline, local backlog replays after reconnection.
- E2E-BIO-006: Unknown employee code quarantined.
- E2E-BIO-007: Late event with clock skew preserves source/receive times.
- E2E-BIO-008: Attendance correction appends audit and preserves raw punch.
- E2E-BIO-009: Approved period export is traceable to calculation version.

## Tenant/security
- E2E-SEC-001: Tenant A cannot retrieve Tenant B patient, appointment, file, invoice or queue.
- E2E-SEC-002: User cannot access unassigned branch.
- E2E-SEC-003: Disabled module API call is rejected.
- E2E-SEC-004: Support role cannot browse clinical data by default.
- E2E-SEC-005: Revoked membership invalidates access.

## Document and messaging
- E2E-DOC-001: Long prescription paginates correctly.
- E2E-DOC-002: Long invoice repeats table headers and avoids overlap.
- E2E-DOC-003: Preview matches print on supported printer matrix.
- E2E-MSG-001: WhatsApp failure does not change consultation/payment/dispense.
- E2E-MSG-002: Retry does not duplicate message or expose document to wrong recipient.

## Execution evidence
Record environment, build, test dataset version, test ID, expected/actual, logs/correlation ID, pass/fail, defect link and owner sign-off.
