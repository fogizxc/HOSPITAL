-- Phase 9
CREATE TABLE bed (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, branch_id uuid NOT NULL, ward text NOT NULL, room text NOT NULL, label text NOT NULL,
  kind text NOT NULL DEFAULT 'general' CHECK (kind IN ('general','private','icu','emergency','recovery')), service_id uuid,
  status text NOT NULL DEFAULT 'available' CHECK (status IN ('available','occupied','reserved','cleaning','blocked','maintenance')), version int NOT NULL DEFAULT 1,
  UNIQUE (organization_id, id), UNIQUE (branch_id, ward, room, label), FOREIGN KEY (organization_id, branch_id) REFERENCES branch (organization_id, id));
CREATE TABLE admission (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, branch_id uuid NOT NULL, patient_id uuid NOT NULL, doctor_id uuid NOT NULL, encounter_id uuid NOT NULL,
  status text NOT NULL CHECK (status IN ('requested','approved','admitted','discharge_planned','discharged','cancelled','rejected')), reason text NOT NULL, admitted_at timestamptz, discharged_at timestamptz, version int NOT NULL DEFAULT 1,
  UNIQUE (organization_id, id), FOREIGN KEY (organization_id, branch_id) REFERENCES branch (organization_id, id), FOREIGN KEY (organization_id, patient_id) REFERENCES patient (organization_id, id),
  FOREIGN KEY (organization_id, doctor_id) REFERENCES staff_profile (organization_id, id), FOREIGN KEY (organization_id, encounter_id) REFERENCES encounter (organization_id, id));
CREATE UNIQUE INDEX one_live_admission ON admission (patient_id) WHERE status IN ('admitted','discharge_planned');
CREATE TABLE bed_assignment (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, admission_id uuid NOT NULL, bed_id uuid NOT NULL, from_at timestamptz NOT NULL, to_at timestamptz, handover_note text, by_user uuid NOT NULL,
  FOREIGN KEY (organization_id, admission_id) REFERENCES admission (organization_id, id), FOREIGN KEY (organization_id, bed_id) REFERENCES bed (organization_id, id));
CREATE UNIQUE INDEX one_patient_per_bed ON bed_assignment (bed_id) WHERE to_at IS NULL;
CREATE UNIQUE INDEX one_bed_per_admission ON bed_assignment (admission_id) WHERE to_at IS NULL;
CREATE TABLE care_task (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, admission_id uuid NOT NULL, kind text NOT NULL CHECK (kind IN ('task','care_plan','note','handover','observation')),
  detail jsonb NOT NULL, assigned_to uuid, due_at timestamptz, done_at timestamptz, done_by uuid, author uuid NOT NULL, created_at timestamptz NOT NULL DEFAULT now(),
  FOREIGN KEY (organization_id, admission_id) REFERENCES admission (organization_id, id));
CREATE TABLE medication_administration (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, admission_id uuid NOT NULL, prescription_item_id uuid NOT NULL, scheduled_at timestamptz NOT NULL,
  outcome text NOT NULL CHECK (outcome IN ('given','omitted','withheld')), dose_given text, route text, reason text, nurse_id uuid NOT NULL, at timestamptz NOT NULL DEFAULT now(),
  CHECK (outcome = 'given' OR reason IS NOT NULL), UNIQUE (prescription_item_id, scheduled_at), FOREIGN KEY (organization_id, admission_id) REFERENCES admission (organization_id, id),
  FOREIGN KEY (organization_id, prescription_item_id) REFERENCES prescription_item (organization_id, id));
CREATE TABLE emergency_visit (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, branch_id uuid NOT NULL, patient_id uuid NOT NULL, arrival_mode text NOT NULL, arrived_at timestamptz NOT NULL DEFAULT now(),
  triage_level text, triage_note text, triaged_by uuid, doctor_id uuid, bed_id uuid, disposition text CHECK (disposition IN ('discharged','admitted','transferred','icu')), closed_at timestamptz, version int NOT NULL DEFAULT 1,
  UNIQUE (organization_id, id), FOREIGN KEY (organization_id, branch_id) REFERENCES branch (organization_id, id), FOREIGN KEY (organization_id, patient_id) REFERENCES patient (organization_id, id));
CREATE TABLE procedure_booking (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, admission_id uuid NOT NULL, theatre_location_id uuid NOT NULL, service_id uuid NOT NULL, starts_at timestamptz NOT NULL, ends_at timestamptz NOT NULL,
  team jsonb NOT NULL, checklist jsonb NOT NULL DEFAULT '{}', consent_file_id uuid, records jsonb NOT NULL DEFAULT '{}',
  status text NOT NULL CHECK (status IN ('requested','scheduled','pre_op','ready','in_progress','recovery','completed','postponed','cancelled')), version int NOT NULL DEFAULT 1, CHECK (ends_at > starts_at),
  FOREIGN KEY (organization_id, admission_id) REFERENCES admission (organization_id, id), FOREIGN KEY (organization_id, theatre_location_id) REFERENCES location (organization_id, id),
  EXCLUDE USING gist (theatre_location_id WITH =, tstzrange(starts_at, ends_at) WITH &&) WHERE (status NOT IN ('cancelled','postponed')));
CREATE TABLE inventory_item (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL REFERENCES organization, code text NOT NULL, name text NOT NULL, unit text NOT NULL,
  kind text NOT NULL CHECK (kind IN ('consumable','asset')), active boolean NOT NULL DEFAULT true, UNIQUE (organization_id, id), UNIQUE (organization_id, code));
CREATE TABLE inventory_balance (organization_id uuid NOT NULL, location_id uuid NOT NULL, item_id uuid NOT NULL, batch_no text NOT NULL DEFAULT '', qty numeric(12,3) NOT NULL DEFAULT 0 CHECK (qty >= 0),
  PRIMARY KEY (location_id, item_id, batch_no), FOREIGN KEY (organization_id, location_id) REFERENCES stock_location (organization_id, id), FOREIGN KEY (organization_id, item_id) REFERENCES inventory_item (organization_id, id));
CREATE TABLE inventory_ledger (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, location_id uuid NOT NULL, item_id uuid NOT NULL, batch_no text NOT NULL DEFAULT '', movement text NOT NULL, qty_delta numeric(12,3) NOT NULL,
  source_type text NOT NULL, source_id uuid NOT NULL, reason text, actor uuid NOT NULL, at timestamptz NOT NULL DEFAULT now(), FOREIGN KEY (organization_id, item_id) REFERENCES inventory_item (organization_id, id));
CREATE TABLE procurement (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, location_id uuid NOT NULL, supplier_id uuid, number text NOT NULL,
  kind text NOT NULL CHECK (kind IN ('requisition','purchase_order','transfer','receipt')), status text NOT NULL, lines jsonb NOT NULL, parent_id uuid, requested_by uuid NOT NULL, approved_by uuid, version int NOT NULL DEFAULT 1,
  CHECK (approved_by IS NULL OR approved_by <> requested_by), UNIQUE (organization_id, id), UNIQUE (organization_id, number),
  FOREIGN KEY (organization_id, location_id) REFERENCES stock_location (organization_id, id), FOREIGN KEY (organization_id, supplier_id) REFERENCES supplier (organization_id, id));
CREATE TABLE asset (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, item_id uuid NOT NULL, serial text NOT NULL, location_id uuid, warranty_until date, next_service_on date, status text NOT NULL DEFAULT 'in_use', history jsonb NOT NULL DEFAULT '[]',
  UNIQUE (organization_id, serial), FOREIGN KEY (organization_id, item_id) REFERENCES inventory_item (organization_id, id));
CREATE TABLE payer (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL REFERENCES organization, name text NOT NULL, kind text NOT NULL CHECK (kind IN ('insurer','tpa')), active boolean NOT NULL DEFAULT true, UNIQUE (organization_id, id), UNIQUE (organization_id, name));
CREATE TABLE coverage (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, patient_id uuid NOT NULL, payer_id uuid NOT NULL, policy_no text NOT NULL, member_no text, valid_from date, valid_to date, evidence_file_id uuid,
  UNIQUE (organization_id, id), FOREIGN KEY (organization_id, patient_id) REFERENCES patient (organization_id, id), FOREIGN KEY (organization_id, payer_id) REFERENCES payer (organization_id, id));
CREATE TABLE claim (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, coverage_id uuid NOT NULL, admission_id uuid, kind text NOT NULL CHECK (kind IN ('preauth','claim')), number text NOT NULL,
  status text NOT NULL CHECK (status IN ('draft','submitted','queried','approved','partially_approved','rejected','settled')), requested_minor bigint NOT NULL, approved_minor bigint, settled_minor bigint, valid_until date,
  invoice_ids uuid[] NOT NULL DEFAULT '{}', file_ids uuid[] NOT NULL DEFAULT '{}', history jsonb NOT NULL DEFAULT '[]', version int NOT NULL DEFAULT 1,
  UNIQUE (organization_id, number), FOREIGN KEY (organization_id, coverage_id) REFERENCES coverage (organization_id, id), FOREIGN KEY (organization_id, admission_id) REFERENCES admission (organization_id, id));
