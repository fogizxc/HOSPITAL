# Test Data and Fixture Policy

## Data rules
Use synthetic data for development, automated tests, screenshots and Stitch. Do not copy production patient, employee, payment, biometric or clinical data into development/test environments unless a formal de-identification and approval process exists.

## Fixture catalogue
Maintain reusable deterministic fixtures for:
- two or more tenants and branches;
- multiple roles and branch scopes;
- family members sharing a contact number;
- routine and multiple Emergency appointments;
- signed/unsigned/amended prescriptions;
- Pharmacy enabled and disabled branch;
- full/partial/unavailable stock batches and expiry;
- payment success/failure/duplicate callbacks/refund;
- multiple attendance devices and mappings;
- unknown employee code, offline replay and clock drift;
- long documents and multilingual text;
- lab/radiology orders and reports;
- subscription active/grace/expired.

## Repeatability
Fixtures are versioned and seeded idempotently. Tests must not depend on wall-clock time; use a controllable clock/time source. IDs and ordering should be deterministic where possible.

## Security tests
Synthetic tenant boundaries must be realistic enough to test IDOR and nested relationships. Never use actual government identifiers, phone numbers or addresses.

## Cleanup
Test cleanup must not run destructive commands against shared/staging/production databases. Use isolated schema/database/tenant and explicit safety guards.
