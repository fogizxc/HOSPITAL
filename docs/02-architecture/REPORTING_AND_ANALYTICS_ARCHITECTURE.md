# Reporting and Analytics Architecture

## Principle
Operational modules own source records. Reporting consumes authorized read models and aggregates; it does not update operational transactions or create clinical interpretations.

## Report classes
- Operational: today's appointments, waiting queue, patient volume, department workload, pending orders.
- Clinical operational: encounter counts, unsigned notes, pending report authorization; no diagnosis recommendations.
- Finance: invoices, collections, refunds, settlement and outstanding balances.
- Pharmacy/inventory: sales, dispenses, stock, batch expiry and purchase.
- HR: attendance, shift coverage, leave and payroll input summary.
- Hospital: admission, occupancy, transfers, discharge and OT utilization.
- Platform: tenant/module usage, entitlement, integration health and system events.

## Access controls
Apply the same tenant/branch and field-level permissions as source data. Aggregate reports can still disclose sensitive information in small groups; define minimum group sizes or restricted access where appropriate.

## Data freshness
Every dashboard states freshness or last-updated time. Distinguish real-time operational projection from delayed analytical aggregation. Do not present stale metrics as live.

## Financial definitions
Each KPI must define numerator, denominator, included statuses, date basis, tax treatment, refund handling and currency. "Revenue", "collection", "bill value" and "settlement" are not interchangeable.

## Exports
Exports are audited, scoped, time-limited and protected. Large exports execute asynchronously with progress and failure state. Never email public document links.

## Data architecture
Start with transactional read queries/materialized views appropriate to measured scale. A separate warehouse is an architectural choice to evaluate only when needed. Do not duplicate authoritative writes in analytics.
