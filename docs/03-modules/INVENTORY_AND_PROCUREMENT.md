# Inventory and Procurement Domain Specification

## Ownership
Inventory/Procurement owns vendor catalogue, requisitions, purchase orders, goods receipts, non-Pharmacy stock locations, transfers, adjustments, asset register and maintenance. Pharmacy may own its own medicine stock ledger or integrate through explicit contracts; do not create two authoritative quantity stores.

## Procurement lifecycle
requisition draft → submitted → approved → purchase_order issued → partially_received/received → closed/cancelled. Approval thresholds and separation of duties are tenant-configured after policy approval.

## Goods receipt
Record supplier, purchase order, item, quantity, unit, batch/serial where relevant, expiry, unit cost, tax, receiving location and receiver. Validate over-receipt policy and duplicate supplier document.

## Stock ledger
Every movement is append-only: receipt, issue, transfer-out/in, adjustment, return, expiry, write-off, consumption. A transaction records source, destination, item, quantity, unit, reason, actor and timestamp. Current stock is derived or maintained transactionally from ledger.

## Transfers
Use paired transfer-out and transfer-in states; in-transit stock is distinct. Do not show destination available before receipt if shipment workflow is used.

## Stock count/adjustment
Compare physical count with system quantity; require reason and approval for material variances. Never edit quantity directly without ledger entry.

## Assets
Asset ID, serial, vendor, location, warranty, maintenance schedule, status, service record and disposal history.

## Acceptance
No negative/unintended stock, duplicate receiving blocked, movement reconciliation, branch isolation, batch/serial trace and auditable adjustments.
