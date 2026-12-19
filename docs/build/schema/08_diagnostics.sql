-- Phase 8: lab and radiology
CREATE TABLE test_catalogue (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, service_id uuid NOT NULL, department text NOT NULL CHECK (department IN ('lab','radiology')),
  code text NOT NULL, name text NOT NULL, specimen text, modality text, parameters jsonb NOT NULL DEFAULT '[]', version int NOT NULL DEFAULT 1,
  UNIQUE (organization_id, id), UNIQUE (organization_id, code), FOREIGN KEY (organization_id, service_id) REFERENCES service_item (organization_id, id));
CREATE TABLE diagnostic_order (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, branch_id uuid NOT NULL, patient_id uuid NOT NULL, encounter_id uuid, test_id uuid NOT NULL,
  department text NOT NULL, order_number text NOT NULL, ordered_by uuid NOT NULL, clinical_note text,
  status text NOT NULL CHECK (status IN ('ordered','pending_collection','collected','received','processing','scheduled','arrived','in_progress','study_available','reporting','awaiting_authorization','authorized','report_released','rejected','recollection_required','cancelled')),
  sample_code text, collected_by uuid, collected_at timestamptz, scheduled_at timestamptz, modality_location_id uuid, study_ref text, version int NOT NULL DEFAULT 1,
  UNIQUE (organization_id, id), UNIQUE (organization_id, order_number), UNIQUE (organization_id, sample_code),
  FOREIGN KEY (organization_id, branch_id) REFERENCES branch (organization_id, id), FOREIGN KEY (organization_id, patient_id) REFERENCES patient (organization_id, id),
  FOREIGN KEY (organization_id, encounter_id) REFERENCES encounter (organization_id, id), FOREIGN KEY (organization_id, test_id) REFERENCES test_catalogue (organization_id, id));
CREATE INDEX ON diagnostic_order (organization_id, branch_id, department, status);
CREATE TABLE diagnostic_report (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, order_id uuid NOT NULL, version_no int NOT NULL, results jsonb, narrative text, attachment_ids uuid[] NOT NULL DEFAULT '{}',
  status text NOT NULL DEFAULT 'draft' CHECK (status IN ('draft','signed','superseded')), entered_by uuid NOT NULL, signed_by uuid, signed_at timestamptz, amend_reason text, version int NOT NULL DEFAULT 1,
  UNIQUE (order_id, version_no), CHECK (status = 'draft' OR (signed_by IS NOT NULL AND signed_at IS NOT NULL)), FOREIGN KEY (organization_id, order_id) REFERENCES diagnostic_order (organization_id, id));
CREATE TRIGGER immutable BEFORE UPDATE OR DELETE ON diagnostic_report FOR EACH ROW EXECUTE FUNCTION forbid_signed_change();
CREATE TABLE reagent_movement (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, location_id uuid NOT NULL, item_name text NOT NULL, batch_no text, expiry date,
  qty_delta numeric(12,3) NOT NULL, reason text NOT NULL, actor uuid NOT NULL, at timestamptz NOT NULL DEFAULT now(), FOREIGN KEY (organization_id, location_id) REFERENCES stock_location (organization_id, id));
