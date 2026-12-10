# Test Strategy and Acceptance

## Test layers
Unit: domain rules and state transitions. Integration: database/outbox/payment/biometric/document. API: validation/auth/tenant/pagination. E2E: role-based workflow. Visual: Stitch fidelity/responsive. Operational: backup/restore, replay, reconciliation and monitoring.

## Tenant/security
Cross-tenant read/write denied; branch scope; role denial; disabled module denial; IDOR; export isolation; document download authorization; websocket tenant isolation.

## Patient/appointment/queue
Tenant-specific patient IDs; shared family phone does not merge; duplicate booking retries; assigned doctor receives appointment automatically; Emergency at top; multiple Emergency FIFO; Routine order stable; cancellation/no-show removed; reassignment changes correct queue; active consultation not auto-interrupted; unauthorized emergency mark/override denied.

## Clinical
Unsigned prescription never routes; signed version immutable; amendment preserves prior version; pharmacist cannot edit signed prescription; no AI clinical behavior.

## Pharmacy/finance
Disabled Pharmacy creates no order/bill/stock; enabled Pharmacy routes once; partial dispense quantity; batch trace; duplicate callback idempotent; failed payment unpaid; refund history preserved; combined payment allocations tested only if approved.

## Attendance
Multiple devices feed one employee timeline; event replay deduplicated; unknown mapping quarantined; offline backlog resumes; clock drift visible; correction audited; no central biometric templates by default.

## PDF/messaging
Long prescription/invoice paginate; no overlap or clipping; table headers repeat; preview matches print; WhatsApp failure leaves transaction unchanged; retry idempotent; documents sent only to authorized recipient.

## Performance
Define measurable targets before build for appointment throughput, queue latency, concurrent doctor sessions, device event bursts, PDF generation and reconciliation. Do not invent performance claims.

## Evidence
For each phase retain test IDs, synthetic test data, automated output, manual acceptance checklist, defects, risk acceptance, owner approval and linked code/spec/design versions.
