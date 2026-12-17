# Screens for phase 5 (16)
Generated from the mockups; content after the header is visible text, in order. `[input]`/`[select]` = control, `{x}` = button, `¦x` = table column. Sample values are illustrative, not rules. Open the source HTML only if layout is unclear. `SCREEN_CHANGES` in the phase file overrides this text.

## pharmacy · Pharmacy
`/pharmacy` · pharmacy.read · detail · `design/stitch/pharmacy/`
Lumora North / Core Operations / Pharmacy Pharmacy Operations Recorded inpatient dispensing queue, ward stock replenishment, and inventory thresholds. { Request Stock Order } Orders Queued 34 Dispensed Today 218 Low Stock Alerts 7 Avg Fill Time 18m Dispensing Queue 34 active orders ¦ Order Ref ¦ Patient / Ward ¦ Ordered By ¦ Status ¦ Action RX-8841 PT-4108 · ED Bay 4 Dr. K. Nair STAT Priority {Verify & Fill} RX-8840  …

## PH-01 · Dashboard
`/pharmacy/dashboard` · pharmacy.read · dashboard · `design/stitch/ph_01_dashboard/`
Lumora North / Pharmacy / PH-01 PH-01 Pharmacist Dashboard Hospital Overview (policy-banner) New Incoming Rx 12 Signed doctor orders Under Review 8 Awaiting verification Ready to Dispense 14 Packed & labeled Low Stock / Expiring 7 Within 30 days ¦ Order ID ¦ Patient Ref ¦ Prescriber ¦ Queue State ¦ Action RX-8841 PT-4108 · ED Bay 4 Dr. K. Nair New incoming prescription Acknowledge RX-8840 PT-4092 · Cardiology Dr. R.  …

## PH-02 · Incoming Prescription Queue
`/pharmacy/incoming-prescription-queue` · pharmacy.read · queue · `design/stitch/ph_02_incoming_prescription_queue/`
Lumora North / Pharmacy / PH-02 PH-02 Pharmacist Incoming prescription queue Hospital Overview (policy-banner) Incoming Signed Prescriptions (All 8 Fulfilment States) Only explicitly signed, immutable doctor prescriptions route here when Pharmacy is enabled. Consultation and Pharmacy invoices remain separate. Open Dispensing ¦ Signed Rx ¦Patient ¦Prescriber ¦Fulfilment State ¦Action RX-8845 PT-4110 · North Campus Dr. …

## PH-03 · Order Detail Review
`/pharmacy/order-detail-review` · pharmacy.read · editor · `design/stitch/ph_03_order_detail_review/`
Lumora North / Pharmacy / PH-03 PH-03 Pharmacist Order detail/review Hospital Overview (patient-header) (policy-banner) Signed Prescription RX-8840 · Pharmacist Review Signed prescriptions are immutable — pharmacists cannot edit prescribed lines. Record actual dispensed quantity separately. Signed & Immutable ¦ Prescribed Medicine ¦Dosage ¦Prescribed Qty ¦Batch & Expiry ¦Dispensed Qty (Separate) Atorvastatin 20mg Tab …

## PH-04 · Medicine Catalogue
`/pharmacy/medicine-catalogue` · pharmacy.read · list · `design/stitch/ph_04_medicine_catalogue/`
Lumora North / Pharmacy / PH-04 PH-04 Pharmacist Medicine catalogue Hospital Overview [input] {All Status} {Add Medicine} ¦ SKU ¦ Generic / Brand Name ¦ Formulation ¦ Unit ¦ Controlled ¦ Status ¦ Action MED-101 Atorvastatin 20mg Tablet Strip of 10 No Active {Open} MED-204 Cefazolin 1g IV Vial Vial No Active {Open} MED-310 Morphine Sulfate 10mg/mL Ampoule Box of 5 Controlled Log Active {Open} Showing 1–3 of 3 records  …

## PH-05 · Medicine Formulation Detail
`/pharmacy/medicine-formulation-detail` · pharmacy.read · detail · `design/stitch/ph_05_medicine_formulation_detail/`
Lumora North / Pharmacy / PH-05 PH-05 Pharmacist Medicine/formulation detail Hospital Overview MED-101 · Atorvastatin Calcium 20mg Tablet Active Record Dosage Form Film-coated Tablet Total Stock (North) 1,420 Tablets Reorder Par Level 500 Tablets Storage Condition 15–25°C Dry Linked to signed doctor prescriptions without permitting pharmacist alteration of signed orders.

## PH-06 · Stock By Location
`/pharmacy/stock-by-location` · pharmacy.stock · list · `design/stitch/ph_06_stock_by_location/`
Lumora North / Pharmacy / PH-06 PH-06 Pharmacist Stock by location Hospital Overview (policy-banner) [input] {All Status} {Transfer Stock} ¦ Location ¦ Medicine ¦ Available Qty ¦ Reserved ¦ Par Level ¦ Status ¦ Action Main Pharmacy Vault Atorvastatin 20mg 1,100 40 500 Healthy {Open} ED Satellite Cabinet IV Saline 0.9% 42 0 200 Low Stock {Open} ICU Pyxis Unit Heparin 5000U 88 12 120 Adequate {Open} Showing 1–3 of 3 re …

## PH-07 · Batch Expiry
`/pharmacy/batch-expiry` · pharmacy.stock · detail · `design/stitch/ph_07_batch_expiry/`
Lumora North / Pharmacy / PH-07 PH-07 Pharmacist Batch/expiry Hospital Overview [input] {All Status} {Quarantine Expired} ¦ Batch No. ¦ Medicine ¦ Location ¦ Qty Remaining ¦ Expiry Date ¦ FEFO Status ¦ Action B-2026-09A Cefazolin 1g Vial Main Pharmacy 65 2027-01-15 Expiring Soon (<45d) {Open} B-2026-11C Atorvastatin 20mg Main Pharmacy 1,100 2028-06-30 OK {Open} Showing 1–2 of 2 records {Prev} 1 {Next}

## PH-08 · Purchase Orders
`/pharmacy/purchase-orders` · pharmacy.stock · list · `design/stitch/ph_08_purchase_orders/`
Lumora North / Pharmacy / PH-08 PH-08 Pharmacist / Procurement Purchase orders Hospital Overview [input] {All Status} {Create Purchase Order} ¦ PO Number ¦ Supplier ¦ Items ¦ Total Value ¦ Expected Delivery ¦ Status ¦ Action PO-PH-512 MedLine Pharma Supply 14 SKUs $12,480.00 Dec 12, 2026 Approved {Open} PO-PH-511 Apex Sterile Solutions 6 SKUs $4,920.00 Dec 10, 2026 In Transit {Open} Showing 1–2 of 2 records {Prev} 1  …

## PH-09 · Goods Receiving
`/pharmacy/goods-receiving` · pharmacy.stock · form · `design/stitch/ph_09_goods_receiving/`
Lumora North / Pharmacy / PH-09 PH-09 Pharmacist Goods receiving Hospital Overview Reference PO * [input] Batch / Lot Number * [input] Expiry Date * [input] Received Quantity * [input] {Cancel} {Save Record}

## PH-10 · Suppliers
`/pharmacy/suppliers` · pharmacy.stock · detail · `design/stitch/ph_10_suppliers/`
Lumora North / Pharmacy / PH-10 PH-10 Pharmacist Suppliers Hospital Overview [input] {All Status} {Add Supplier} ¦ Supplier ID ¦ Vendor Name ¦ License / GDP ¦ Lead Time ¦ Status ¦ Action SUP-01 MedLine Pharma Supply GDP-99210 2–3 Days Verified {Open} SUP-02 Apex Sterile Solutions GDP-88104 1–2 Days Verified {Open} Showing 1–2 of 2 records {Prev} 1 {Next}

## PH-11 · Dispensing Fulfilment
`/pharmacy/dispensing-fulfilment` · pharmacy.dispense · detail · `design/stitch/ph_11_dispensing_fulfilment/`
Lumora North / Pharmacy / PH-11 PH-11 Pharmacist Dispensing/fulfilment Hospital Overview (patient-header) (policy-banner) Signed Prescription RX-8840 · Pharmacist Review Signed prescriptions are immutable — pharmacists cannot edit prescribed lines. Record actual dispensed quantity separately. Signed & Immutable ¦ Prescribed Medicine ¦Dosage ¦Prescribed Qty ¦Batch & Expiry ¦Dispensed Qty (Separate) Atorvastatin 20mg T …

## PH-12 · Pharmacy Invoice Checkout
`/pharmacy/pharmacy-invoice-checkout` · pharmacy.read · detail · `design/stitch/ph_12_pharmacy_invoice_checkout/`
Lumora North / Pharmacy / PH-12 PH-12 Pharmacist / Cashier Pharmacy invoice/checkout Hospital Overview (patient-header) (policy-banner) INV-PH-9012 · Separate Pharmacy Invoice Active Record Linked Signed Rx RX-8840 (Immutable) Dispensed Items Total $48.50 Consultation Invoice Separate (INV-CON-4411) Combined Checkout Unresolved (Awaiting organization configuration) Pharmacy invoices and Consultation invoices are stri …

## PH-13 · Returns Refunds
`/pharmacy/returns-refunds` · pharmacy.return · detail · `design/stitch/ph_13_returns_refunds/`
Lumora North / Pharmacy / PH-13 PH-13 Pharmacist Returns/refunds Hospital Overview (policy-banner) [input] {All Status} {Log Return} ¦ Return ID ¦ Original Rx / Invoice ¦ Patient Ref ¦ Returned Qty ¦ Refund Amount ¦ Status ¦ Action RET-PH-104 INV-PH-8990 PT-4041 · R. Novak 1 Box $24.00 Approved · Credit Note {Open} Showing 1–1 of 1 records {Prev} 1 {Next}

## PH-14 · Stock Transfer Adjustment
`/pharmacy/stock-transfer-adjustment` · pharmacy.stock · form · `design/stitch/ph_14_stock_transfer_adjustment/`
Lumora North / Pharmacy / PH-14 PH-14 Pharmacist Stock transfer/adjustment Hospital Overview Source Location * [input] Destination Location * [input] Medicine & Batch * [input] Transfer Quantity * [input] {Cancel} {Save Record}

## PH-15 · Reports
`/pharmacy/reports` · pharmacy.read · report · `design/stitch/ph_15_reports/`
Lumora North / Pharmacy / PH-15 PH-15 Pharmacist / Admin Reports Hospital Overview [input] {All Status} {Generate Report} ¦ Report Name ¦ Scope ¦ Period ¦ Last Generated ¦ Action ¦ Action Daily Dispensing Summary North Campus Today 09:00 AM Download CSV {Open} Controlled Substance Log All Enabled Branches Last 30 Days Dec 09, 2026 Download PDF {Open} Expiry & Wastage Audit Main Pharmacy Q4 2026 Dec 01, 2026 Download  …

