-- Phase 3: encounters, notes, vitals, prescriptions
CREATE TABLE encounter (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, branch_id uuid NOT NULL, patient_id uuid NOT NULL, doctor_id uuid NOT NULL,
  appointment_id uuid, status text NOT NULL DEFAULT 'open' CHECK (status IN ('open','closed')), opened_at timestamptz NOT NULL DEFAULT now(), closed_at timestamptz,
  version int NOT NULL DEFAULT 1, UNIQUE (organization_id, id), UNIQUE (appointment_id),
  FOREIGN KEY (organization_id, branch_id) REFERENCES branch (organization_id, id), FOREIGN KEY (organization_id, patient_id) REFERENCES patient (organization_id, id),
  FOREIGN KEY (organization_id, doctor_id) REFERENCES staff_profile (organization_id, id), FOREIGN KEY (organization_id, appointment_id) REFERENCES appointment (organization_id, id));
CREATE TABLE vital (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, patient_id uuid NOT NULL, encounter_id uuid, type text NOT NULL,
  value numeric(10,2) NOT NULL, unit text NOT NULL, measured_at timestamptz NOT NULL, recorded_by uuid NOT NULL, corrects_id uuid,
  FOREIGN KEY (organization_id, patient_id) REFERENCES patient (organization_id, id), FOREIGN KEY (organization_id, encounter_id) REFERENCES encounter (organization_id, id));
CREATE TABLE clinical_note (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, encounter_id uuid NOT NULL, version_no int NOT NULL,
  kind text NOT NULL DEFAULT 'consultation' CHECK (kind IN ('consultation','certificate','referral','progress','discharge')),
  content jsonb NOT NULL, status text NOT NULL DEFAULT 'draft' CHECK (status IN ('draft','signed')), author_id uuid NOT NULL, signed_by uuid, signed_at timestamptz,
  content_hash bytea, amends_id uuid, amend_reason text, version int NOT NULL DEFAULT 1, UNIQUE (organization_id, id), UNIQUE (encounter_id, kind, version_no),
  CHECK (status = 'draft' OR (signed_by IS NOT NULL AND signed_at IS NOT NULL AND content_hash IS NOT NULL)),
  FOREIGN KEY (organization_id, encounter_id) REFERENCES encounter (organization_id, id));
CREATE TABLE prescription (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, encounter_id uuid NOT NULL, patient_id uuid NOT NULL, doctor_id uuid NOT NULL,
  UNIQUE (organization_id, id), FOREIGN KEY (organization_id, encounter_id) REFERENCES encounter (organization_id, id),
  FOREIGN KEY (organization_id, patient_id) REFERENCES patient (organization_id, id), FOREIGN KEY (organization_id, doctor_id) REFERENCES staff_profile (organization_id, id));
CREATE TABLE prescription_version (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, prescription_id uuid NOT NULL, version_no int NOT NULL,
  status text NOT NULL DEFAULT 'draft' CHECK (status IN ('draft','signed','superseded','cancelled')), intent text NOT NULL DEFAULT 'in_house' CHECK (intent IN ('in_house','external')),
  advice text, signed_by uuid, signed_at timestamptz, content_hash bytea, amend_reason text, version int NOT NULL DEFAULT 1,
  CHECK (status = 'draft' OR status = 'cancelled' OR (signed_at IS NOT NULL AND content_hash IS NOT NULL)),
  UNIQUE (organization_id, id), UNIQUE (prescription_id, version_no), FOREIGN KEY (organization_id, prescription_id) REFERENCES prescription (organization_id, id));
CREATE TABLE prescription_item (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, version_id uuid NOT NULL, line_no int NOT NULL,
  medicine_id uuid, medicine_text text NOT NULL, formulation text, strength text, dose text NOT NULL, route text, frequency text NOT NULL, duration text,
  timing text, quantity numeric(12,3), instructions text, UNIQUE (organization_id, id), UNIQUE (version_id, line_no),
  FOREIGN KEY (organization_id, version_id) REFERENCES prescription_version (organization_id, id));
-- Signed content cannot change (also applies to owner-level mistakes)
CREATE FUNCTION forbid_signed_change() RETURNS trigger LANGUAGE plpgsql AS $$ BEGIN
  IF TG_OP = 'DELETE' AND OLD.status <> 'draft' THEN RAISE EXCEPTION 'signed record is immutable'; END IF;
  IF TG_OP = 'UPDATE' AND OLD.status = 'signed' THEN
    IF (to_jsonb(NEW) - 'status' - 'version') <> (to_jsonb(OLD) - 'status' - 'version') THEN RAISE EXCEPTION 'signed record is immutable'; END IF;
  END IF; RETURN COALESCE(NEW, OLD); END $$;
CREATE TRIGGER immutable BEFORE UPDATE OR DELETE ON clinical_note FOR EACH ROW EXECUTE FUNCTION forbid_signed_change();
CREATE TRIGGER immutable BEFORE UPDATE OR DELETE ON prescription_version FOR EACH ROW EXECUTE FUNCTION forbid_signed_change();
CREATE FUNCTION forbid_signed_item_change() RETURNS trigger LANGUAGE plpgsql AS $$ BEGIN
  IF EXISTS (SELECT 1 FROM prescription_version WHERE id = COALESCE(NEW.version_id, OLD.version_id) AND status <> 'draft')
  THEN RAISE EXCEPTION 'signed prescription is immutable'; END IF; RETURN COALESCE(NEW, OLD); END $$;
CREATE TRIGGER immutable BEFORE INSERT OR UPDATE OR DELETE ON prescription_item FOR EACH ROW EXECUTE FUNCTION forbid_signed_item_change();
