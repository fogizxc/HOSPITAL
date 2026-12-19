# Running the build with Claude Opus

## Before you start
Merge this documentation branch into `main`. Read `DECISIONS.md` and change any DEFAULT you disagree with.

## One session per slice
Phase files list numbered slices. Start a **new session** for each slice (or small group) so old context is not re-billed.

First prompt:
> Follow CLAUDE.md. Build Phase 1, slice 1 only. Run `pnpm verify`, update STATUS.md, open a PR.

Every next prompt:
> Follow CLAUDE.md. Build the next slice in STATUS.md.

Fixing a bug: give the failing command, the exact error, and "fix only this". Do not ask it to "check the whole project".

At the end of a phase:
> Check Phase N "Done when" one by one with test evidence. Fix failures only. Do not start the next phase.

Then try the screens yourself before approving the next phase.

## Saving credits
- Keep one slice per session; do not paste specs into chat.
- Ask for Opus on schema, security, billing and concurrency; a cheaper model can do repetitive screens from the templates.
- Stop a session that loops on the same error twice; start fresh with the error text.

## You must get these yourself (code cannot)
| Needed by | Item |
|---|---|
| Phase 6 | Razorpay and Cashfree merchant accounts (sandbox first), GSTIN and accountant review of tax and invoice numbering |
| Phase 6 | WhatsApp Business approval, message templates, SMS DLT registration, email sender domain |
| Phase 7 | Actual fingerprint device model and its SDK |
| Phase 8 | PACS vendor, if images must integrate |
| Phase 11 | Hosting account and domain, legal review of privacy, consent and retention (including India's DPDP rules), independent penetration test, clinical sign-off, pilot with real users |

The build can be complete without these, but it is not production-ready until they are done.
