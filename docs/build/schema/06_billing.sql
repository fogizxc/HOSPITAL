-- Billing core. Create in Phase 5 (first user is the pharmacy invoice); Phase 6 builds the rest of the features.
CREATE TABLE invoice (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, branch_id uuid NOT NULL, patient_id uuid NOT NULL,
  stream text NOT NULL CHECK (stream IN ('consultation','pharmacy','lab','radiology','ipd','other')), source_type text NOT NULL, source_id uuid NOT NULL,
  invoice_number text CHECK (char_length(invoice_number) <= 16), currency char(3) NOT NULL DEFAULT 'INR',
  subtotal_minor bigint NOT NULL DEFAULT 0, discount_minor bigint NOT NULL DEFAULT 0, tax_minor bigint NOT NULL DEFAULT 0, total_minor bigint NOT NULL DEFAULT 0,
  paid_minor bigint NOT NULL DEFAULT 0, credited_minor bigint NOT NULL DEFAULT 0, refunded_minor bigint NOT NULL DEFAULT 0,
  status text NOT NULL DEFAULT 'draft' CHECK (status IN ('draft','issued','partially_paid','paid','void')), due_at timestamptz, issued_at timestamptz,
  version int NOT NULL DEFAULT 1, created_by uuid NOT NULL,
  CHECK (paid_minor >= 0 AND paid_minor + credited_minor - refunded_minor <= total_minor), CHECK (refunded_minor <= paid_minor),
  CHECK (status = 'draft' OR invoice_number IS NOT NULL), UNIQUE (organization_id, id), UNIQUE (organization_id, invoice_number), UNIQUE (organization_id, source_type, source_id),
  FOREIGN KEY (organization_id, branch_id) REFERENCES branch (organization_id, id), FOREIGN KEY (organization_id, patient_id) REFERENCES patient (organization_id, id));
CREATE INDEX ON invoice (organization_id, branch_id, status, issued_at);
CREATE TABLE invoice_line (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, invoice_id uuid NOT NULL, description text NOT NULL, service_id uuid,
  quantity numeric(12,3) NOT NULL CHECK (quantity > 0), unit_price_minor bigint NOT NULL, discount_minor bigint NOT NULL DEFAULT 0, tax_rate_bp int NOT NULL, tax_minor bigint NOT NULL,
  total_minor bigint NOT NULL, hsn_sac text, FOREIGN KEY (organization_id, invoice_id) REFERENCES invoice (organization_id, id));
CREATE TABLE gateway_account (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL REFERENCES organization, provider text NOT NULL CHECK (provider IN ('razorpay','cashfree')),
  mode text NOT NULL CHECK (mode IN ('test','live')), key_id text NOT NULL, secret_enc bytea NOT NULL, webhook_secret_enc bytea, enabled boolean NOT NULL DEFAULT false,
  is_default boolean NOT NULL DEFAULT false, UNIQUE (organization_id, id), UNIQUE (organization_id, provider, mode));
CREATE TABLE cash_session (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, branch_id uuid NOT NULL, cashier_id uuid NOT NULL,
  opening_minor bigint NOT NULL, counted_minor bigint, variance_reason text, opened_at timestamptz NOT NULL DEFAULT now(), closed_at timestamptz,
  UNIQUE (organization_id, id), FOREIGN KEY (organization_id, branch_id) REFERENCES branch (organization_id, id));
CREATE UNIQUE INDEX one_open_cash_session ON cash_session (organization_id, branch_id, cashier_id) WHERE closed_at IS NULL;
CREATE TABLE payment_attempt (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, gateway_account_id uuid NOT NULL,
  provider_order_id text, amount_minor bigint NOT NULL CHECK (amount_minor > 0), currency char(3) NOT NULL, allocations jsonb NOT NULL,
  status text NOT NULL DEFAULT 'created' CHECK (status IN ('created','pending','succeeded','failed','expired')), created_by uuid, created_at timestamptz NOT NULL DEFAULT now(),
  UNIQUE (organization_id, id), UNIQUE (gateway_account_id, provider_order_id), FOREIGN KEY (organization_id, gateway_account_id) REFERENCES gateway_account (organization_id, id));
CREATE TABLE payment (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, method text NOT NULL CHECK (method IN ('cash','card_terminal','upi_manual','bank','gateway')),
  amount_minor bigint NOT NULL CHECK (amount_minor > 0), attempt_id uuid, gateway_account_id uuid, provider_payment_id text, reference text, cash_session_id uuid,
  collected_by uuid, at timestamptz NOT NULL DEFAULT now(), UNIQUE (organization_id, id), UNIQUE (gateway_account_id, provider_payment_id),
  CHECK (method <> 'cash' OR cash_session_id IS NOT NULL), CHECK (method <> 'gateway' OR provider_payment_id IS NOT NULL),
  FOREIGN KEY (organization_id, attempt_id) REFERENCES payment_attempt (organization_id, id), FOREIGN KEY (organization_id, cash_session_id) REFERENCES cash_session (organization_id, id));
CREATE TABLE payment_allocation (organization_id uuid NOT NULL, payment_id uuid NOT NULL, invoice_id uuid NOT NULL, amount_minor bigint NOT NULL CHECK (amount_minor > 0),
  PRIMARY KEY (payment_id, invoice_id), FOREIGN KEY (organization_id, payment_id) REFERENCES payment (organization_id, id), FOREIGN KEY (organization_id, invoice_id) REFERENCES invoice (organization_id, id));
CREATE TABLE credit_note (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, invoice_id uuid NOT NULL, number text NOT NULL, amount_minor bigint NOT NULL CHECK (amount_minor > 0),
  reason text NOT NULL, created_by uuid NOT NULL, at timestamptz NOT NULL DEFAULT now(), UNIQUE (organization_id, number), FOREIGN KEY (organization_id, invoice_id) REFERENCES invoice (organization_id, id));
CREATE TABLE refund (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, payment_id uuid NOT NULL, invoice_id uuid NOT NULL, amount_minor bigint NOT NULL CHECK (amount_minor > 0),
  reason text NOT NULL, status text NOT NULL DEFAULT 'requested' CHECK (status IN ('requested','approved','rejected','processing','completed','failed')),
  requested_by uuid NOT NULL, approved_by uuid, provider_refund_id text, cash_session_id uuid, version int NOT NULL DEFAULT 1, CHECK (approved_by IS NULL OR approved_by <> requested_by),
  FOREIGN KEY (organization_id, payment_id) REFERENCES payment (organization_id, id), FOREIGN KEY (organization_id, invoice_id) REFERENCES invoice (organization_id, id));
CREATE TABLE webhook_event (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, gateway_account_id uuid NOT NULL, dedupe_key text NOT NULL,
  event_type text NOT NULL, payload jsonb NOT NULL, received_at timestamptz NOT NULL DEFAULT now(), processed_at timestamptz, error text, UNIQUE (gateway_account_id, dedupe_key));
CREATE FUNCTION gateway_tenant(p_account uuid) RETURNS uuid LANGUAGE sql SECURITY DEFINER SET search_path=public AS $$ SELECT organization_id FROM gateway_account WHERE id = p_account $$;
CREATE TABLE expense (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, branch_id uuid NOT NULL, category text NOT NULL, amount_minor bigint NOT NULL CHECK (amount_minor > 0),
  spent_on date NOT NULL, note text, file_id uuid, created_by uuid NOT NULL, FOREIGN KEY (organization_id, branch_id) REFERENCES branch (organization_id, id));
CREATE TABLE document (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, branch_id uuid NOT NULL, patient_id uuid, type text NOT NULL,
  source_type text NOT NULL, source_id uuid NOT NULL, version_no int NOT NULL, template_version int NOT NULL, file_id uuid,
  status text NOT NULL DEFAULT 'queued' CHECK (status IN ('queued','rendering','generated','failed')), created_by uuid NOT NULL, created_at timestamptz NOT NULL DEFAULT now(),
  UNIQUE (organization_id, id), UNIQUE (organization_id, type, source_id, version_no), FOREIGN KEY (organization_id, file_id) REFERENCES file_object (organization_id, id));
CREATE TABLE document_template (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL REFERENCES organization, type text NOT NULL, version_no int NOT NULL,
  config jsonb NOT NULL, active boolean NOT NULL DEFAULT false, UNIQUE (organization_id, type, version_no));
CREATE TABLE handover (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, patient_id uuid NOT NULL, document_ids uuid[] NOT NULL,
  recipient_name text NOT NULL, by_user uuid NOT NULL, at timestamptz NOT NULL DEFAULT now(), FOREIGN KEY (organization_id, patient_id) REFERENCES patient (organization_id, id));
CREATE TABLE message (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, patient_id uuid NOT NULL, channel text NOT NULL, template_key text NOT NULL, recipient text NOT NULL,
  document_id uuid, dedupe_key text NOT NULL, status text NOT NULL DEFAULT 'queued', provider_message_id text, attempts int NOT NULL DEFAULT 0, last_error text,
  created_at timestamptz NOT NULL DEFAULT now(), UNIQUE (organization_id, dedupe_key), FOREIGN KEY (organization_id, patient_id) REFERENCES patient (organization_id, id));
