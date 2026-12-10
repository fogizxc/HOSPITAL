# ADR-0001: Start with a Modular Monolith

Status: PROPOSED.

## Context
The product has multiple domain modules and uncertain early deployment scale. Premature microservices increase deployment, observability, consistency and operational complexity.

## Proposal
Begin with one deployable application organized into strict domain modules and application contracts. Use workers/adapters for asynchronous integrations. Extract services only when measurable scale, isolation or release constraints justify it.

## Consequences
Requires strict ownership and no cross-module table writes. One database can simplify transactions, but boundaries must remain visible. Scaling can begin vertically/horizontally and later extract independent domains.

## Approval
Product/technical owner approval required before stack and deployment decisions are frozen.
