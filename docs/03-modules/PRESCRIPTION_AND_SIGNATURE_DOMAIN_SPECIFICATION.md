# Prescription and Signature Domain Specification

## Ownership
Prescription domain owns prescription record, items, versions, author/signature metadata, amendment history and routing intent. It does not own Pharmacy stock, dispense or Pharmacy invoice.

## Content
Doctor-authored medicine description/catalogue reference, formulation, strength, dose text, route, frequency, duration, quantity and instructions. Exact required fields depend on approved clinical policy. The application must not infer missing values or produce clinical advice.

## Lifecycle
draft → awaiting_signature → signed → amended/superseded/cancelled with reason. Signed version is immutable. A correction generates a new traceable version; never overwrite signed content.

## Signature
Authenticated authorized clinician explicitly confirms the displayed version. Persist signer, role/credential reference, timestamp, signature method/evidence, version hash and encounter relationship. Re-authentication may be required based on policy. A click on frontend alone is not evidence; server verifies identity/permission and creates immutable signature record.

## Pharmacy routing eligibility
Requires signed version; one or more medicine items; active branch Pharmacy entitlement/configuration; valid destination; explicit/approved in-house intent. Outbox emits one routing request. If any condition fails, no Pharmacy work item. Pharmacy disabled means no stock or invoice side effects.

## Outside Pharmacy
External prescription use is a possible future state. Do not route to internal Pharmacy when patient/doctor intent is external. UI and decision rules need owner approval.

## Amendment after routing
A new prescription version may require a new Pharmacy order/amendment/cancel process. The previous order cannot be silently replaced. Pharmacist must see which signed version is current and any superseding instruction. Detailed handling requires clinical/operational approval.

## Acceptance
Immutable signed version; verified signer; idempotent sign; no unsigned route; one order per eligible destination/version; audit on amendment; no silent substitution.
