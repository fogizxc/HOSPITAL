# Performance and Capacity Testing

## Status
Numeric performance and availability targets are OPEN. Do not invent an SLA or claim capacity until measurements and owner approval exist.

## Workload models
Estimate and test:
- organizations, branches, doctors, staff and concurrent active users;
- appointments per day, peak booking burst and check-in burst;
- queue updates per doctor and number of active subscriptions;
- encounters, notes, prescriptions and downstream order events;
- Pharmacy catalog size, stock ledger writes and concurrent checkout;
- payment webhook burst and reconciliation batch;
- attendance devices, events/device/day, offline backlog and replay burst;
- document count, average/max size, pages and concurrent rendering;
- Lab/Radiology image/report metadata and large object transfer;
- analytics/export workload.

## Metrics
p50/p95/p99 latency; throughput; error rate; queue projection lag; outbox age; webhook processing delay; device ingestion delay; backlog recovery time; PDF generation time; DB CPU/IO/locks; storage growth; worker saturation.

## Test types
Load, stress, spike, soak, failover, recovery, burst replay and query-plan tests. Use representative multi-tenant distribution and hot-tenant scenarios.

## Capacity process
1. Owner approves target usage and growth.
2. Define SLO/NFR per critical workflow.
3. Build repeatable workload scripts with synthetic data.
4. Measure baseline.
5. Find and document bottlenecks.
6. Tune and rerun.
7. Record tested limit and safety margin.
8. Add production monitoring and threshold alerts.

## Critical workflows
Appointment creation, Emergency queue update, prescription-to-Pharmacy handoff, payment verification, attendance sync and PDF generation must be included.
