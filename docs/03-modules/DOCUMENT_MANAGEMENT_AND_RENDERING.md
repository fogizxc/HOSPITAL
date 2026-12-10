# Document Management and Rendering Domain

## Ownership
Documents domain owns generated files, templates, document versions, rendering jobs, retention metadata and delivery references. Source domains remain authoritative for clinical and financial facts.

## Document classes
Appointment slip; consultation summary; prescription; lab order/report; radiology order/report; pharmacy invoice/receipt; consultation invoice/receipt; admission/discharge documents; certificates/referrals; refund/credit note; attendance/finance exports.

## Generation inputs
Document type, tenant/branch, source record IDs, immutable source snapshot or version references, template version, locale, timezone, currency, generated-by and generation request idempotency key.

## Generation lifecycle
requested → queued → rendering → generated → delivered/downloaded/printed metadata; failure and cancelled states. Rendering failure must be visible and retryable without duplicating invoices or clinical actions.

## Version integrity
Finalized output is immutable and content-hashed. Corrections create new versions; prior outputs remain traceable. Template changes apply to future documents unless a controlled regeneration is explicitly authorized.

## Rendering requirements
Dynamic page size/breaks; long text wrapping; dynamic row heights; repeating headers; page numbers; readable typography; no overlap/clipping; A4 and configured thermal formats; multilingual script tests; font embedding/licensing review; safe HTML/PDF rendering; no remote content injection; secure barcode/QR payloads; print-preview fidelity.

## Storage and access
Store binary documents in controlled object storage with metadata, checksum and retention class. Download uses authorization and short-lived signed links. Never expose permanent public URLs. Audit document views, exports and reprints according to sensitivity.

## Templates
Tenant template customization may change approved branding/layout and allowed fields only. Protect mandatory tax/legal/document fields. Validate template before activation with long-text and multi-page fixtures. Keep template versions and approval history.
