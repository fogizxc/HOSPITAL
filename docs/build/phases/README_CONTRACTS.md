# API contract status
`docs/build/openapi/openapi.yaml` v2.0.0 holds 259 operations covering phases 1-11, each with `x-permission`, CSRF/Idempotency/If-Match headers and error responses.
Phase 1 schemas are fully typed. Phases 2-10 have typed core entities; places marked `obj` or `Generic` are loose and must be tightened (from `docs/build/schema/*.sql`) in the slice that implements them, before generating types.
