# Stitch Workflow and Design Handoff

## Objective
Design every in-scope application page in Stitch before implementation. A page is not implementation-ready until its workflow and page specification are approved and a matching Stitch design is accepted.

## Sequence
1. Freeze page ID and page purpose.
2. Complete workflow and page specification.
3. Identify roles, data, actions and edge cases.
4. Define desktop/tablet/mobile layout.
5. Create design in Stitch using shared design tokens.
6. Review visual hierarchy, density, interaction, accessibility and states.
7. Product owner approves.
8. Export/reference artifacts into Git under ui/stitch/<PAGE-ID>/.
9. Link artifact/version in page spec and inventory.
10. Create implementation task referencing exact page ID/spec/design.
11. Compare implementation against approved reference before acceptance.

## Per-page Git artifacts
README.md with page ID, route, role, version, date, Stitch URL/reference and approval status; screenshots/export/source where supported; responsive variants; notes; linked page spec. Use synthetic data; never put real patient data or secrets in design files.

## Design-system-first approach
Approve shared typography, colors, spacing, tables, buttons, forms, dialogs, status, navigation and layout shells before mass page design. Create representative dashboard, list, detail, form and workflow pages first.

## Review gates
A: behavior documented. B: visual review. C: responsive/accessibility review. D: owner approval. E: implementation fidelity.

Never overwrite an approved design without version history and impact analysis.
