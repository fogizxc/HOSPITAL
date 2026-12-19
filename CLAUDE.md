# Lumora HMS — instructions for the coding agent

Multi-tenant hospital management SaaS. You build it one phase at a time.

## Start of every session (read only this much)
1. `docs/build/STATUS.md` — current phase and next slice.
2. `docs/build/phases/phase-NN.md` for that phase — it lists every other file you need.
Do not read the whole repository. Never open `design/stitch/**/code.html` unless the phase file or a layout question requires that one screen; `docs/build/screens/phase-NN.md` already holds its content.

## Security (binding)
Read `docs/build/security/README.md`, then only `CONTROLS.md` and `TENANT_ISOLATION.md` each slice. In every PR list the `SEC-xx` controls the slice touches and the tests proving them. If a control cannot be met, stop and report it.

## Order of authority
1. `docs/build/DECISIONS.md`
2. `docs/build/security/` and `docs/build/` (architecture, conventions, RBAC, billing, schema, phase files)
3. Domain and workflow specs in `docs/03-*`, `docs/04-*`, `docs/09-business-rules/`
4. Screens (layout and wording only; they are mockups, not behaviour)
Where an older spec says OPEN or PROPOSED, `DECISIONS.md` settles it. If two sources still conflict, stop that slice and report both paths.

## Work rules
- One vertical slice per branch/PR: migration → contract → service → tests → UI. Finish it before starting the next.
- Contract first: update `docs/build/openapi/openapi.yaml`, then generate types. Never hand-write duplicate API types.
- Schema comes from `docs/build/schema/`. Change it only by a new migration plus an update to that folder.
- Write the isolation and permission tests with the endpoint, not after.
- Run `pnpm verify` (lint, typecheck, test, build) before reporting done. Report real output.
- Do not add libraries, services or features that the phase file does not need.
- Update `STATUS.md` at the end: done, next, known gaps. Keep it under 60 lines.

## Never
- Trust `organizationId`, `branchId`, role, price, rank or payment status from the browser.
- Bypass row-level security, or connect the app as a table owner or superuser.
- UPDATE or DELETE signed clinical versions, finalized invoices, ledgers, punches or audit events.
- Log tokens, secrets, passwords, clinical text or full request bodies.
- Add any AI diagnosis, triage, recommendation or report interpretation.
- Use real patient data. Use synthetic fixtures only.
- Start the next phase without the owner's approval.
