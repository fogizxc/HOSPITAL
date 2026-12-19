# Security features the schema does not have yet
`docs/build/schema/` already covers RLS, append-only grants, signed-content hashes, hashed session tokens and idempotency. These controls need new migrations (new migration file + update this schema folder, per CLAUDE.md). Each is assigned to a phase; the phase "Done when" includes it.

| Need | Control | Phase | What to add |
|---|---|---|---|
| Audit hash chain | SEC-51 | 1 | `prev_hash` and `row_hash` on `audit_event`, computed in the same transaction (per-organisation chain); nightly verify job |
| Break-glass access | SEC-05 | 1 | `break_glass_grant` table (platform user, organisation, reason, starts, expires, approved_by_owner flag); only readable path to tenant data for platform staff |
| Confidential patient flag | SEC-21 | 2 | `patient.confidential` boolean plus reason-required read rule; access alert |
| Clinical access purpose | SEC-20 | 3 | `reason` and `relationship` columns on the clinical-read audit record |
| MFA assurance level on session | SEC-14 | 1 | store `amr`/auth time on `session` for step-up checks |
| Legal hold and retention | DATA_PROTECTION | 11 | `retention_policy` per organisation; `legal_hold` flag on patient; expiry-review job table |
| Consent versions | DATA_PROTECTION | 2 | consent rows store notice version id; withdrawal timestamp |
| Field-level encrypted ID numbers | DATA_PROTECTION | 2 | ciphertext + key id columns only if ID numbers are collected |
| Device nonce/sequence | SEC-33 | 7 | last accepted sequence per device (replay protection) |
| Per-tenant quotas | SEC-16 | 1 | quota columns on entitlement (users, storage, devices) |

Files the agent must create and keep current: `docs/build/RAW_SQL.md`, `docs/build/SUBPROCESSORS.md`, `docs/build/DATA_MAP.md`, `docs/build/security/ASVS_STATUS.md`.
