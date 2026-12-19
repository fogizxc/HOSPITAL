# Data protection (India: DPDP Act 2023 and related; confirm with counsel before go-live)
This file turns privacy duties into build rules. It is not legal advice; the owner must get a lawyer to review the notices and contracts.

## Roles
The hospital (organisation) is the **data fiduciary**; Lumora is the **data processor** acting on its instructions. Contract (DPA) needed per customer. The platform owner is fiduciary only for its own business data (staff of Lumora, billing).

## Build rules
- **Consent and notice:** capture consent per purpose and channel (care, billing, SMS/WhatsApp, research off by default) with timestamp, version of notice text and who recorded it. Withdrawal stops the related processing (messages, portal).
- **Purpose limitation:** data collected for care is not used for marketing. No analytics tools that send personal data to third parties.
- **Minimisation:** collect only fields the screens need; optional identity numbers (Aadhaar etc.) are not stored by default. If an ID number is stored, store only the last 4 digits and encrypt the rest at field level; never log it.
- **Children and guardians:** patients under 18 must have a guardian recorded; consent by guardian; no behavioural tracking.
- **Data principal rights:** the organisation can export a patient's data, correct it (as a new version, never silent overwrite), and respond to erasure requests. Clinical records may have a legal retention duty, so erasure of those becomes restriction ("legal hold") rather than deletion; non-clinical personal data (marketing, portal profile) is deleted or anonymised. Every action is audited.
- **Retention:** default clinical records 7 years after last encounter (confirm per state rules and per hospital), minors until age of majority + 3 years, financial records 8 years, audit logs 7 years, attendance 3 years, application logs 90 days, session data 30 days. Configurable per organisation within legal minimums. A scheduled job flags expired items for owner approval; nothing is purged silently.
- **Breach notification:** the platform must detect and record a suspected breach, tell the affected organisations without delay, and give them the facts needed to notify the Data Protection Board and affected people. See `INCIDENT_RESPONSE.md`.
- **Data residency:** production data, backups and logs stay in India regions. Any third-party processor (SMS, WhatsApp, email, error tracking) must be listed in `docs/build/SUBPROCESSORS.md` with what data it sees. Prefer processors with Indian hosting; send the minimum (no clinical text in messages).
- **Encryption:** TLS 1.2+ in transit everywhere including internal links; encryption at rest for database, backups, object storage (provider-managed keys at minimum; customer-managed keys per region); field-level encryption for gateway secrets, device keys and ID numbers.
- **Messages:** WhatsApp/SMS/email contain no diagnosis or results; they carry only a link to the portal or a generic notice.
- **Offboarding a tenant:** export in open formats, then a 30-day grace, then crypto-erase (destroy tenant keys) and delete; backups age out on schedule. Detailed in `docs/12-operations/DATA_IMPORT_EXPORT_AND_OFFBOARDING.md`.
- **Healthcare standards:** keep data models mappable to ABDM/FHIR identifiers (ABHA number optional field) without building integration now.

## Records of processing
Keep `docs/build/DATA_MAP.md` (what personal data, where stored, who sees it, retention, processor). The agent updates it whenever a slice adds a personal-data field.
