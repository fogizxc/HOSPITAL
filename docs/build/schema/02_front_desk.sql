-- Phase 2: patients, doctors, services, schedules, appointments, queue
CREATE TABLE staff_profile (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, membership_id uuid NOT NULL, department_id uuid,
  kind text NOT NULL, registration_no text, credential_status text NOT NULL DEFAULT 'unverified' CHECK (credential_status IN ('unverified','verified','expired')),
  verified_by uuid, verified_at timestamptz, UNIQUE (organization_id, id), UNIQUE (organization_id, membership_id),
  FOREIGN KEY (organization_id, membership_id) REFERENCES membership (organization_id, id), FOREIGN KEY (organization_id, department_id) REFERENCES department (organization_id, id));
CREATE TABLE service_item (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL REFERENCES organization, code text NOT NULL, name text NOT NULL,
  category text NOT NULL CHECK (category IN ('consultation','lab','radiology','procedure','bed','other')), price_minor bigint NOT NULL CHECK (price_minor >= 0),
  tax_rate_bp int NOT NULL DEFAULT 0 CHECK (tax_rate_bp BETWEEN 0 AND 10000), hsn_sac text, duration_min int, active boolean NOT NULL DEFAULT true,
  version int NOT NULL DEFAULT 1, UNIQUE (organization_id, id), UNIQUE (organization_id, code));
CREATE TABLE doctor_schedule (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, branch_id uuid NOT NULL, doctor_id uuid NOT NULL,
  weekday int NOT NULL CHECK (weekday BETWEEN 0 AND 6), start_time time NOT NULL, end_time time NOT NULL, slot_min int NOT NULL CHECK (slot_min BETWEEN 5 AND 240),
  valid_from date NOT NULL, valid_to date, CHECK (end_time > start_time),
  FOREIGN KEY (organization_id, branch_id) REFERENCES branch (organization_id, id), FOREIGN KEY (organization_id, doctor_id) REFERENCES staff_profile (organization_id, id));
CREATE TABLE doctor_leave (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, doctor_id uuid NOT NULL, starts_at timestamptz NOT NULL,
  ends_at timestamptz NOT NULL, reason text, CHECK (ends_at > starts_at), FOREIGN KEY (organization_id, doctor_id) REFERENCES staff_profile (organization_id, id));
CREATE TABLE patient (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL REFERENCES organization, registered_branch_id uuid NOT NULL,
  patient_number text NOT NULL, full_name text NOT NULL, date_of_birth date, age_years_estimated int, sex text CHECK (sex IN ('female','male','other','undisclosed')),
  phone text, email text, address text, emergency_contact_name text, emergency_contact_phone text, preferred_language text,
  is_temporary boolean NOT NULL DEFAULT false, status text NOT NULL DEFAULT 'active' CHECK (status IN ('active','inactive','deceased','merged')),
  merged_into_id uuid, version int NOT NULL DEFAULT 1, created_by uuid NOT NULL, created_at timestamptz NOT NULL DEFAULT now(),
  CHECK (is_temporary OR date_of_birth IS NOT NULL OR age_years_estimated IS NOT NULL),
  UNIQUE (organization_id, id), UNIQUE (organization_id, patient_number),
  FOREIGN KEY (organization_id, registered_branch_id) REFERENCES branch (organization_id, id), FOREIGN KEY (organization_id, merged_into_id) REFERENCES patient (organization_id, id));
CREATE INDEX ON patient (organization_id, phone);
CREATE INDEX ON patient (organization_id, lower(full_name) text_pattern_ops);
CREATE TABLE patient_relation (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, patient_id uuid NOT NULL, name text NOT NULL,
  phone text, relationship text NOT NULL, is_guardian boolean NOT NULL DEFAULT false, FOREIGN KEY (organization_id, patient_id) REFERENCES patient (organization_id, id));
CREATE TABLE patient_allergy (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, patient_id uuid NOT NULL, substance text NOT NULL, note text,
  recorded_by uuid NOT NULL, recorded_at timestamptz NOT NULL DEFAULT now(), removed_at timestamptz, FOREIGN KEY (organization_id, patient_id) REFERENCES patient (organization_id, id));
CREATE TABLE consent (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, patient_id uuid NOT NULL,
  channel text NOT NULL CHECK (channel IN ('whatsapp','sms','email')), purpose text NOT NULL, granted boolean NOT NULL, source text NOT NULL,
  recorded_by uuid NOT NULL, recorded_at timestamptz NOT NULL DEFAULT now(), FOREIGN KEY (organization_id, patient_id) REFERENCES patient (organization_id, id));
CREATE TABLE appointment (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, branch_id uuid NOT NULL, patient_id uuid NOT NULL,
  doctor_id uuid NOT NULL, department_id uuid, service_id uuid NOT NULL, appointment_number text NOT NULL,
  type text NOT NULL CHECK (type IN ('new','follow_up')), source text NOT NULL CHECK (source IN ('desk','walk_in','portal')),
  starts_at timestamptz, ends_at timestamptz, fee_minor bigint NOT NULL, tax_rate_bp int NOT NULL DEFAULT 0, note text,
  status text NOT NULL DEFAULT 'booked' CHECK (status IN ('requested','booked','waiting','in_consultation','completed','cancelled','no_show','rescheduled')),
  is_emergency boolean NOT NULL DEFAULT false, emergency_reason text, emergency_marked_by uuid, emergency_marked_at timestamptz,
  overbooked boolean NOT NULL DEFAULT false, rescheduled_from_id uuid, cancel_reason text, version int NOT NULL DEFAULT 1, created_by uuid NOT NULL, created_at timestamptz NOT NULL DEFAULT now(),
  CHECK (ends_at IS NULL OR ends_at > starts_at), CHECK (NOT is_emergency OR (emergency_reason IS NOT NULL AND emergency_marked_at IS NOT NULL)),
  UNIQUE (organization_id, id), UNIQUE (organization_id, appointment_number),
  FOREIGN KEY (organization_id, branch_id) REFERENCES branch (organization_id, id), FOREIGN KEY (organization_id, patient_id) REFERENCES patient (organization_id, id),
  FOREIGN KEY (organization_id, doctor_id) REFERENCES staff_profile (organization_id, id), FOREIGN KEY (organization_id, service_id) REFERENCES service_item (organization_id, id),
  FOREIGN KEY (organization_id, department_id) REFERENCES department (organization_id, id), FOREIGN KEY (organization_id, rescheduled_from_id) REFERENCES appointment (organization_id, id),
  -- double booking is impossible at database level
  CONSTRAINT no_double_booking EXCLUDE USING gist (doctor_id WITH =, tstzrange(starts_at, ends_at) WITH &&)
    WHERE (starts_at IS NOT NULL AND NOT overbooked AND status NOT IN ('requested','cancelled','no_show','rescheduled')));
CREATE INDEX ON appointment (organization_id, branch_id, starts_at);
CREATE TABLE appointment_history (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, appointment_id uuid NOT NULL, from_status text, to_status text NOT NULL,
  actor uuid NOT NULL, reason text, at timestamptz NOT NULL DEFAULT now(), FOREIGN KEY (organization_id, appointment_id) REFERENCES appointment (organization_id, id));
CREATE TABLE queue_entry (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, branch_id uuid NOT NULL, doctor_id uuid NOT NULL, appointment_id uuid NOT NULL,
  is_emergency boolean NOT NULL DEFAULT false, token text NOT NULL, entered_at timestamptz NOT NULL DEFAULT clock_timestamp(),
  state text NOT NULL DEFAULT 'waiting' CHECK (state IN ('waiting','called','in_consultation','completed','cancelled','no_show','transferred','removed')),
  version int NOT NULL DEFAULT 1, UNIQUE (organization_id, id),
  FOREIGN KEY (organization_id, branch_id) REFERENCES branch (organization_id, id), FOREIGN KEY (organization_id, doctor_id) REFERENCES staff_profile (organization_id, id),
  FOREIGN KEY (organization_id, appointment_id) REFERENCES appointment (organization_id, id));
CREATE UNIQUE INDEX one_active_queue_entry ON queue_entry (appointment_id) WHERE state IN ('waiting','called','in_consultation');
-- Order of the waiting list: ORDER BY is_emergency DESC, entered_at, id
CREATE INDEX queue_order ON queue_entry (doctor_id, branch_id, is_emergency DESC, entered_at, id) WHERE state = 'waiting';
