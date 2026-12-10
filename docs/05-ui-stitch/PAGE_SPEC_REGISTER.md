# Page Specification Register

## Status definitions
NOT_STARTED: only listed in PAGE_INVENTORY. DRAFT: page spec exists but behavior/decisions still incomplete. READY_FOR_STITCH: behavior/roles/fields/states are sufficiently specified for an initial Stitch pass. IN_STITCH: design underway. APPROVED: owner approved artifact and version is recorded. DEFERRED: explicitly out of current release. BLOCKED: unresolved decision prevents design/implementation.

## Coverage snapshot
Page inventory: 167 unique screen IDs. Individual page specs: 14. Remaining: 153. This is not a completion claim; this is a work register.

## First page-spec batch
| Page ID | Spec file | Status |
|---|---|---|
| FD-03 | page-specs/FD-03-PATIENT-REGISTRATION.md | READY_FOR_STITCH |
| FD-08 | page-specs/FD-08-CREATE-APPOINTMENT.md | READY_FOR_STITCH |
| FD-10 | page-specs/FD-10-CHECK-IN.md | DRAFT |
| FD-12 | page-specs/FD-12-FRONT-DESK-QUEUE.md | READY_FOR_STITCH |
| DOC-02 | page-specs/DOC-02-DOCTOR-QUEUE.md | READY_FOR_STITCH |
| DOC-04 | page-specs/DOC-04-ENCOUNTER-WORKSPACE.md | DRAFT |
| DOC-08 | page-specs/DOC-08-PRESCRIPTION-EDITOR.md | DRAFT |
| DOC-09 | page-specs/DOC-09-PRESCRIPTION-REVIEW-SIGN.md | READY_FOR_STITCH |
| PH-02 | page-specs/PH-02-INCOMING-PHARMACY-QUEUE.md | READY_FOR_STITCH |
| PH-11 | page-specs/PH-11-DISPENSING.md | DRAFT |
| FD-14 | page-specs/FD-14-DOCUMENT-HANDOVER.md | DRAFT |
| HR-08 | page-specs/HR-08-ATTENDANCE-DEVICE-DIRECTORY.md | READY_FOR_STITCH |
| HR-09 | page-specs/HR-09-DEVICE-DETAIL-SYNC.md | DRAFT |
| HR-10 | page-specs/HR-10-EMPLOYEE-DEVICE-MAPPING.md | DRAFT |

## Remaining pages
Every other page in PAGE_INVENTORY is NOT_STARTED unless listed otherwise. Create one individual page specification per page before its Stitch design and implementation. The page inventory is not a substitute for page specs.

## Completion requirement
Before a release Stitch sprint, every in-scope page must have a spec with decisions resolved enough to design. Before implementation, every page must have a READY_FOR_STITCH spec and an APPROVED Stitch artifact, linked with exact version and tests.
