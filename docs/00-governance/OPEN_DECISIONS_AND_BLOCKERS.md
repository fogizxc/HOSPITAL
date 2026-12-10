# Open Decisions and Blockers

This is the working decision backlog. The Decision Register is authoritative. Emergency queue insertion at Emergency appointment creation is treated as CONFIRMED in DEC-008. Phase-specific coding defaults and explicit deferrals are recorded in docs/01-product/FIRST_RELEASE_SCOPE_AND_EXECUTION_DEFAULTS.md. Those defaults authorize safe work only within the stated phase; they do not certify legal, clinical, financial, provider or hardware decisions for production.

| ID | Decision | Why it matters | Must be resolved before |
|---|---|---|---|
| OPEN-001 | Consultation fee collected at booking, check-in or after consultation | Determines appointment, invoice and refund behavior | Billing UI/API |
| OPEN-002 | Pharmacy separate payment or combined checkout against separate invoices | Determines checkout and allocation | Pharmacy billing |
| OPEN-003 | Dispensing allowed before payment or only after verified payment | Clinical operations and financial risk | Pharmacy go-live |
| OPEN-004 | Which role may mark an appointment Emergency | Safety and queue integrity | Emergency implementation |
| OPEN-005 | Emergency FIFO override policy and approver | Changes ordering behavior | Emergency implementation |
| OPEN-006 | Doctor alert/acknowledgement when Emergency arrives | Notification and escalation workflow | Emergency UI |
| OPEN-007 | What should happen operationally if Emergency arrives during an active consultation | Must not assume automatic interruption | Emergency go-live |
| OPEN-008 | Routine queue order and late-arrival rules | Deterministic scheduling/queue | Queue implementation |
| OPEN-009 | Walk-in behavior versus scheduled appointment behavior | Queue and billing | Front Desk |
| OPEN-010 | Encounter closing while Lab/Radiology orders remain pending | Workflow status and handover | Doctor/diagnostics |
| OPEN-011 | Pharmacy model per branch vs central Pharmacy serving multiple branches | Destination routing and stock | Pharmacy architecture |
| OPEN-012 | Prescription intent: in-house Pharmacy vs outside Pharmacy | Prevents unintended internal routing | Prescription UI |
| OPEN-013 | Fingerprint device vendors/models and API/SDK licenses | Determines adapter implementation | Attendance adapter |
| OPEN-014 | Device connectivity: push, polling, local gateway or vendor cloud | Network and deployment design | Attendance adapter |
| OPEN-015 | Shift policies: grace, breaks, overnight, overtime, holidays and rounding | Attendance calculations | Attendance |
| OPEN-016 | Attendance correction approvers and period lock | Payroll integrity | HR attendance |
| OPEN-017 | Payment gateway and methods | Integration contract | Payment integration |
| OPEN-018 | Tax, invoice numbering, discount and credit note policy | Financial correctness | Billing go-live |
| OPEN-019 | WhatsApp provider, templates, consent and recipient confirmation | Delivery and legal review | Messaging |
| OPEN-020 | Organization/branch module entitlement scope | Module enforcement | Subscription service |
| OPEN-021 | Plans, limits, grace period and read-only rules | Access lifecycle | Platform billing |
| OPEN-022 | First-release organization profiles and module scope | Controls page and test count | Page design freeze |
| OPEN-023 | Supported languages, timezone and currency rules | Data and UI formatting | Platform foundation |
| OPEN-024 | Hosting region/provider, database and object storage | Architecture and compliance | Deployment |
| OPEN-025 | Availability, RPO, RTO and latency targets | Infrastructure cost and design | Production architecture |
| OPEN-026 | Patient communication consent and guardian handling | Privacy and messaging | Patient module |
| OPEN-027 | Clinical retention and amendment policy | Legal and clinical integrity | Clinical go-live |
| OPEN-028 | Patient portal scope/authentication | Product boundary | Patient portal design |
| OPEN-029 | Medical staff credential verification and recovery | Access safety | Organization setup |
| OPEN-030 | Commercial pricing including proposed 0.5% model | Contract and billing | Commercial launch |

## Resolution format
Record owner answer, date, rationale, permitted exceptions, impacted workflows/pages/entities/APIs/events/tests and migration/rollout effects. An AI-generated assumption is not a resolution.
