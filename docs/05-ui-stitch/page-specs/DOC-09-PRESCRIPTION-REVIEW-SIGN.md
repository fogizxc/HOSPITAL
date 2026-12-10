# DOC-09 — Prescription Review and Sign

## Metadata
Module: Doctor. Status: READY_FOR_STITCH. Roles: authorized signing Doctor. Entities: Prescription, PrescriptionVersion, ClinicalSignature, Pharmacy routing request.

## Purpose
Provide an explicit final review before creating an immutable signed version and triggering eligible Pharmacy routing.

## Layout
Patient/encounter identity; prescription content preview; doctor identity/credentials; warnings for missing configured fields; checkbox/confirmation step; Sign prescription primary action; Return to edit.

## Preconditions
User has prescription.sign; prescription belongs to active tenant/branch; encounter is authorized; draft version is current; required content validates; user is permitted signer.

## Action
Sign command uses version/optimistic lock. Server records signer ID, timestamp, signature method/reference and immutable version. Repeated request is idempotent.

## Routing
After successful signature, system evaluates branch Pharmacy entitlement/config, destination and order intent. If eligible and contains medicines, create outbox routing event. If not eligible, no Pharmacy work item is created. A routing status (not applicable/pending/accepted/failed) may be displayed separately from signature state.

## States
Review ready; validation blocked; permission denied; stale version; signature success; routing pending; routing failed/retry; no Pharmacy configured; no medicines; already signed.

## Acceptance
Unsigned content never reaches Pharmacy; signature is server-authoritative; signed version cannot change; duplicate sign does not create duplicate version/order; disabled Pharmacy creates no side effect; failure remains visible and recoverable.
