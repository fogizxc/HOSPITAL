# Time, Identifiers, Currency and Localization

## Time
Store event timestamps in UTC. Store organization/branch IANA timezone for display and local business-day calculation. Preserve source timestamp and source timezone/offset from fingerprint devices and external providers.

## Date/time rules
- Appointment time is entered/displayed in branch timezone.
- Server generates authoritative created_at, emergency_entered_at, queue_entered_at and received_at.
- Device event time is separate from server_received_at.
- Overnight shifts use an explicit shift-day boundary.
- Never calculate waiting time using a client clock.
- Define behavior for timezone changes and daylight-saving transitions even if initial India-only deployments do not encounter DST.

## Identifiers
Use non-guessable technical IDs for APIs and separate human-readable sequences for Patient ID, appointment number, queue token, encounter, prescription, invoice and document. Human-readable numbering may reset by tenant/branch/financial year only through explicit configuration. Never use phone, email or government ID as a primary key.

## Currency and money
Store currency code with each financial record. Use integer minor units or fixed-precision decimal; never binary floating point. Format values using locale. Currency conversion, if supported, requires exchange-rate source/time and explicit accounting rules; not implicit.

## Localization
Define supported locale, language, numeral format, date/time format and timezone at organization/branch level. Text templates and documents must support selected scripts/fonts. Clinical text must not be auto-translated without clinician review.

## Historical reproducibility
Store applicable configuration/version (price list, tax policy, template, timezone context) or enough immutable snapshots to reproduce historical invoice/document outputs.
