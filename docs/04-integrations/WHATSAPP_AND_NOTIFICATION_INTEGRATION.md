# WhatsApp and Notification Integration

## Principle
WhatsApp is a delivery channel, not source of truth. The application stores the document and delivery record independently.

## Possible notifications
Appointment confirmation/reminder/cancellation; signed prescription delivery; lab/radiology report availability; Pharmacy invoice/receipt; consultation receipt; follow-up reminder when configured.

## Workflow
Confirm communication permission/consent and authorized recipient; generate document version; create delivery request with idempotency; send through approved provider/template; store provider message ID and status; process callbacks; retry transient failure; expose failed delivery and manual fallback.

## Rules
- Do not send unsigned clinical documents.
- Verify patient/recipient mapping; family/shared phone scenarios need explicit confirmation.
- Do not expose documents through public permanent URLs.
- Provider outage cannot block clinical completion, invoice finalization or verified payment.
- Retry must not create uncontrolled duplicate messages.
- Template approval, opt-out and applicable Indian messaging/legal rules require review.
- Do not log message body containing sensitive clinical information unless policy explicitly permits it.

## Delivery states
queued, submitted, accepted, sent, delivered, read (if provider reports), failed, expired, cancelled. Provider events are evidence, not the system's sole source of document status.
