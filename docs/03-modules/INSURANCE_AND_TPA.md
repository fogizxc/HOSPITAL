# Insurance and TPA Domain Specification

## Scope
Track payer/insurer data, policy/coverage, eligibility evidence, preauthorization, claim package, submission, queries, adjudication and settlement. Provider capabilities vary; no insurer API is assumed.

## Claim data
Patient and encounter/admission references; payer; policy/member identifiers only as necessary; service/invoice references; authorization number/amount/validity; required documents; submission timestamp and channel; claim status; query/response history; settled/rejected amount and reason.

## Workflow
Verify coverage evidence → request preauthorization if required → receive decision → provide service → assemble itemized claim and documents → submit through approved channel → track query → respond → record settlement/rejection → reconcile with receivable.

## Financial boundary
Claim status does not equal payment. Keep patient invoice, payer receivable, adjustment and actual settlement distinct. Patient responsibility/co-pay requires explicit calculation and policy.

## Data handling
Sensitive identity/policy/clinical documents are restricted and encrypted. Exports and payer delivery are audited. Retain source evidence and versions.

## Acceptance
Authorization expiry checks, duplicate submission prevention, claim reconciliation, audit and access rules.
