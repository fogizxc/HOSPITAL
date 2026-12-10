# Non-Functional Requirements (NFR)

## Status
This file defines categories and measurement method. Numerical targets are OPEN until product owner and technical lead approve capacity, budget and risk.

## Performance
Measure:
- appointment create/update latency;
- doctor queue update latency and concurrent subscriptions;
- patient search latency at expected tenant size;
- prescription signing and Pharmacy routing latency;
- payment webhook processing latency;
- biometric event ingestion rate, backlog recovery rate and event-to-dashboard delay;
- PDF render time/page count;
- reports and exports under peak load.

Define p50/p95/p99 targets and test with realistic tenant distributions. Do not invent service-level claims.

## Availability and resilience
Set service availability target, maintenance windows, dependency outage behavior, graceful degradation and status reporting. Queue screen should recover from disconnect by fetching authoritative snapshot. Critical event processing must be durable.

## Recovery
Approve Recovery Point Objective (RPO), Recovery Time Objective (RTO), backup frequency, retention, restore test cadence and disaster-recovery ownership.

## Scalability
Model expected tenants, branches, concurrent users, daily appointments, peak check-ins, prescription orders, device count/event throughput, documents/storage, audit volume and concurrent report generation. Avoid architecture sized only for the first five hospitals.

## Security and privacy
Threat model, tenant-isolation tests, encryption, key management, access reviews, audit, secrets, vulnerability scanning, incident response and data minimization.

## Usability and accessibility
Role-specific workflows, keyboard support, responsive tablet support, accessible labels/focus/contrast, language support, readable density and low-friction queue operations.

## Compatibility
Define supported browsers, workstation OS, tablets, printers, scanners and biometric terminal models after hardware verification.

## Maintainability
Typed contracts, lint/type checks, unit/integration/e2e tests, migration safety, dependency policy, code ownership and documentation traceability.

## Observability
Business metrics and technical telemetry must exclude unnecessary patient details. Correlation IDs connect events without exposing clinical content.

## Release gate
No numeric SLO should be treated as committed until approved. Store each approved NFR with rationale, owner, test method and monitoring evidence.
