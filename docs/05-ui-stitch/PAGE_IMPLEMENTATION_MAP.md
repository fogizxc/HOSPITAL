# Page Implementation Map — 178 Screens

The full 178-row CSV mapping (exact ID/title, source HTML, role, route, phase, module entitlement and API domain) is included in the downloadable coding-agent start pack. The Stitch export's SCREEN_MANIFEST.csv remains the source-of-truth for exact file names. Preserve every ID and title. Do not merge or delete screens.

| Phase | Scope | Screen count |
|---|---|---:|
| 1 | AUTH-01–04; GLOBAL-01–03; SA-01–05; ORG-01–05; ORG-07–10; ORG-12–14; core Administration | 25 |
| 2 | FD-01–11; FD-16; core Patient Records, Appointments, Doctor Schedules and Hospital Overview | 16 |
| 3 | DOC-01–09; DOC-12–14 | 12 |
| 4 | FD-12; ER-01, ER-02, ER-04 | 4 |
| 5 | PH-01–15; core Pharmacy | 16 |
| 6 | ORG-06, ORG-11; FD-13–15; FIN-01–10; core Billing | 16 |
| 7 | HR-01–15 | 15 |
| 8 | DOC-10–11; LAB-01–10; RAD-01–10; core Laboratory and Radiology | 24 |
| 9 | IPD-01–10; NUR-01–07; ER-03; ICU-01–03; OT-01–06; INV-01–10; INS-01–06; core Ward & Bed Manager | 44 |
| 10 | PAT-PORTAL-01–05; core Operational Analytics | 6 |
| **Total** | **167 Page IDs + 11 core screens** | **178** |

**Only Phase 1 is currently authorized.** Phases 2–10 are mapped and gated by the Definition of Done plus explicit owner authorization.

Every screen must map to: Page ID/title, route/component, primary role, permissions, module entitlement, organization/branch scope, data/API contracts, validation, loading/empty/error/restricted states, audit events, accessibility, responsive behavior and acceptance tests.

Special constraints: server-owned Emergency FIFO; tenant-specific patient identity; immutable signed clinical versions; Pharmacy entitlement and signed-prescription routing; separate financial state machines; no AI clinical decisions; Patient Portal deferred; client-only authorization is never sufficient.