# Notifications and Messaging Domain Specification

## Ownership
Notifications domain owns communication preferences, consent references, message jobs, provider submissions, callbacks, retries and delivery state. It does not own the patient record or source document.

## Channels
WhatsApp Business/API, SMS, email and in-application notification may be supported through adapters. Provider selection and contract review are separate deployment decisions.

## Message triggers
Appointment confirmation/reminder/cancellation; document ready; signed prescription; lab/radiology report released; Pharmacy invoice/receipt; payment receipt; operational alerts. Each trigger must define recipient, event eligibility, consent, template and failure behavior.

## State model
queued → submitting → accepted/sent → delivered/read (only if provider reports) or failed/expired/cancelled. Provider acceptance is not proof that patient read or understood a message.

## Consent and recipients
Respect channel and purpose-specific consent/preferences. Validate recipient association. Shared family phones and changed numbers require explicit recipient confirmation when sensitive documents are sent. Guardian authority is separate from sharing a phone number.

## Idempotency and retry
Use message idempotency key based on business event, document version, recipient and template/purpose. Retry transient failures; do not retry permanent opt-out/template rejection. Expose failure and manual fallback.

## Independence
Message failure never rolls back appointment, consultation, payment, invoice, dispensing or document generation. Do not send unsigned clinical documents. Use short-lived authorized document delivery links.

## Privacy
Minimize payload in provider API; do not log clinical text; provider contracts, retention, region and applicable telecom/messaging rules require review.
