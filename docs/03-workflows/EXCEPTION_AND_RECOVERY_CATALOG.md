# Exception and Recovery Catalog

| Failure | Required behavior |
|---|---|
| Possible duplicate patient | Warn; authorized within-tenant review; never auto-merge by phone |
| Doctor unavailable | Reassign/cancel with history; update queue |
| Emergency added | Insert exactly once at top by FIFO group order |
| Duplicate Emergency command | Idempotent |
| Emergency doctor reassignment | Close old queue entry, create destination entry, preserve history |
| Doctor already consulting | Show at top of waiting list; do not terminate active consult |
| Unsigned prescription | Do not route Pharmacy |
| Prescription signed, Pharmacy event delayed | Durable outbox; visible routing-pending state; retry |
| Pharmacy disabled | No Pharmacy order/bill/stock event |
| Stock unavailable | Item-level unavailable/partial flow |
| Duplicate payment callback | Idempotent, no duplicate collection |
| Payment uncertain | Pending/reconcile; never assume paid |
| Refund requested | Permission/approval; preserve original records |
| PDF generation failure | Retry from immutable inputs; visible error |
| WhatsApp failure | Keep document and transaction; retry/manual fallback |
| Device offline | Queue locally if supported; sync later; stale status visible |
| Duplicate punch | Deduplicate by device/event identity |
| Unknown device employee code | Quarantine for mapping review |
| Device clock inaccurate | Preserve source and receive times; flag drift |
| Attendance correction | Append correction and preserve original punch |
| Module disabled | Prevent new module transaction; preserve history |
| Subscription expired | Enforce approved restrictions; do not delete records |
| Cross-tenant access | Deny, log security event and alert according to policy |

## Recovery rules
Use transactions and outbox; retry transient errors only; idempotency on irreversible actions; expose pending/dead-letter items; keep source events and attempts; add runbooks for payment mismatch, fingerprint sync, queue rebuild, Pharmacy routing and PDF failure before production. Never swallow errors silently.
