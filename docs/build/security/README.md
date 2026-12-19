# Security pack (read order)
Hospital data is sensitive personal health data in a multi-tenant cloud system. A single cross-tenant leak ends the product. These files are binding for the coding agent, at the same authority level as `docs/build/`.

| File | Read when |
|---|---|
| `THREAT_MODEL.md` | Phase 1 start; before any new module with a new data flow |
| `CONTROLS.md` | Every slice. Each control has an ID (`SEC-xx`) that tests and PRs cite |
| `TENANT_ISOLATION.md` | Any endpoint, query, job, file, cache, log or event |
| `DATA_PROTECTION.md` | Anything storing, exporting, retaining or deleting personal data (India DPDP Act 2023) |
| `CLOUD_AND_SECRETS.md` | Infrastructure, CI/CD, secrets, backups, environments |
| `SECURITY_TESTS.md` | Writing tests; end of every phase; before go-live |
| `INCIDENT_RESPONSE.md` | Phase 11 and operations |
| `SCHEMA_ADDITIONS.md` | Phase planning: security features that need new migrations |

Rule for the agent: if a slice cannot satisfy a control, stop and report which `SEC-xx` and why. Do not weaken a control to finish a slice.
