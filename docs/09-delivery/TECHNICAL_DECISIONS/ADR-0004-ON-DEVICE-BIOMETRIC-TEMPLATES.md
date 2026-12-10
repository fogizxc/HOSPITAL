# ADR-0004: Prefer On-Device Fingerprint Matching

Status: PROPOSED; hardware and legal review required.

## Decision direction
Fingerprint enrollment/matching and templates should remain inside compatible terminal hardware. Central Lumora receives authenticated attendance events and opaque vendor employee identifiers, not fingerprint images/templates.

## Consequences
Compatibility depends on device protocol; multi-device employee mapping is required; device vendor security and offline replay must be tested. Any central template storage requires a separate approved decision and privacy/security design.
