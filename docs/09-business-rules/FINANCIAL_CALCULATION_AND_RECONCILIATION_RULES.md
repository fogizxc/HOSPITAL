# Financial Calculation and Reconciliation Rules

## Money
Use exact decimal/minor units with ISO currency. Store original currency and amount. Rounding mode and precision are configured and documented per jurisdiction/service.

## Invoice line
Line gross = quantity × unit price under approved precision. Apply line/global discounts and tax in a documented order. Invoice total = sum of final lines + allowed charges - discounts + tax/adjustments. Store calculation snapshots/rates so history can be reproduced.

## Price snapshots
At invoice creation/finalization, preserve price list/version, unit price, quantity, discount, tax rate/class, rounding and source service. Changing current price list must not rewrite issued invoices.

## Payments
Verified payment is separate from initiation. Allocation maps payment amount to invoice(s). Sum allocations cannot exceed verified amount or balance unless explicit advance/credit design. Unallocated amount is tracked, not lost.

## Refunds
Refundable amount = verified allocated collection less prior completed refunds/credits subject to policy. A refund requires original payment, invoice, reason, approver where required and provider/manual reference. Refund status follows provider evidence.

## Reconciliation
Reconcile internal payment records to gateway transactions and settlement batches. Distinguish payment verified vs settled in bank. Identify missing, duplicate, amount mismatch, currency mismatch, fee mismatch, refund mismatch and unallocated records.

## 0.5% Lumora commercial model
This is an open commercial proposal, not a settled requirement. It must not be implemented until healthcare regulatory counsel reviews the structure and the owner approves the charge base, exclusions, refunds, tax treatment and billing disclosures. Existing example assumptions are not automatically product rules.
