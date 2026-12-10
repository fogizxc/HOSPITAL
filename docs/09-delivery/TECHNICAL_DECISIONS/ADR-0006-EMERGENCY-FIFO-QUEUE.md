# ADR-0006: Emergency Queue Priority and FIFO

Status: ACCEPTED PRODUCT REQUIREMENT.

## Decision
When an appointment/visit for a selected doctor is created or marked Emergency, its waiting queue entry is activated immediately. All Emergency waiting entries are above Routine waiting entries. Emergency entries are FIFO by server-recorded queue-entry time: first remains #1, next #2.

## Safety boundary
This is ordering only, not clinical triage. New Emergency does not forcibly terminate an active consultation. Human override/alert policy remains separately subject to approval.
