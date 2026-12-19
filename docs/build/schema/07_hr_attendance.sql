-- Phase 7
CREATE TABLE employee (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, branch_id uuid NOT NULL, membership_id uuid, employee_code text NOT NULL, full_name text NOT NULL,
  phone text, email text, department_id uuid, designation text, manager_id uuid, joined_on date NOT NULL, exited_on date,
  status text NOT NULL DEFAULT 'active' CHECK (status IN ('preboarding','active','on_leave','suspended','exited')), version int NOT NULL DEFAULT 1,
  UNIQUE (organization_id, id), UNIQUE (organization_id, employee_code), FOREIGN KEY (organization_id, branch_id) REFERENCES branch (organization_id, id),
  FOREIGN KEY (organization_id, membership_id) REFERENCES membership (organization_id, id), FOREIGN KEY (organization_id, manager_id) REFERENCES employee (organization_id, id));
CREATE TABLE shift (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL REFERENCES organization, name text NOT NULL, start_time time NOT NULL, end_time time NOT NULL,
  overnight boolean NOT NULL DEFAULT false, grace_in_min int NOT NULL DEFAULT 0, grace_out_min int NOT NULL DEFAULT 0, break_min int NOT NULL DEFAULT 0, UNIQUE (organization_id, id));
CREATE TABLE roster (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, employee_id uuid NOT NULL, shift_date date NOT NULL, shift_id uuid, is_weekly_off boolean NOT NULL DEFAULT false,
  UNIQUE (employee_id, shift_date), FOREIGN KEY (organization_id, employee_id) REFERENCES employee (organization_id, id), FOREIGN KEY (organization_id, shift_id) REFERENCES shift (organization_id, id));
CREATE TABLE holiday (organization_id uuid NOT NULL, branch_id uuid NOT NULL, day date NOT NULL, name text NOT NULL, PRIMARY KEY (branch_id, day),
  FOREIGN KEY (organization_id, branch_id) REFERENCES branch (organization_id, id));
CREATE TABLE leave_request (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, employee_id uuid NOT NULL, type text NOT NULL, from_date date NOT NULL, to_date date NOT NULL,
  half_day boolean NOT NULL DEFAULT false, reason text, status text NOT NULL DEFAULT 'pending' CHECK (status IN ('pending','approved','rejected','cancelled')), decided_by uuid, CHECK (to_date >= from_date),
  FOREIGN KEY (organization_id, employee_id) REFERENCES employee (organization_id, id));
CREATE TABLE device (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, branch_id uuid NOT NULL, name text NOT NULL, vendor text, model text, serial text NOT NULL,
  adapter text NOT NULL, key_hash bytea NOT NULL, status text NOT NULL DEFAULT 'active' CHECK (status IN ('active','offline','needs_attention','disabled','retired')),
  last_seen_at timestamptz, cursor text, UNIQUE (organization_id, id), UNIQUE (organization_id, serial), FOREIGN KEY (organization_id, branch_id) REFERENCES branch (organization_id, id));
CREATE FUNCTION device_tenant(p_device uuid) RETURNS uuid LANGUAGE sql SECURITY DEFINER SET search_path=public AS $$ SELECT organization_id FROM device WHERE id = p_device AND status <> 'retired' $$;
CREATE TABLE device_mapping (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, device_id uuid NOT NULL, employee_id uuid NOT NULL, device_code text NOT NULL,
  valid_from timestamptz NOT NULL, valid_to timestamptz, FOREIGN KEY (organization_id, device_id) REFERENCES device (organization_id, id),
  FOREIGN KEY (organization_id, employee_id) REFERENCES employee (organization_id, id),
  EXCLUDE USING gist (device_id WITH =, device_code WITH =, tstzrange(valid_from, valid_to) WITH &&));
CREATE TABLE punch_event (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, device_id uuid NOT NULL, vendor_event_id text NOT NULL, device_code text NOT NULL, employee_id uuid,
  occurred_at timestamptz NOT NULL, received_at timestamptz NOT NULL DEFAULT now(), direction text, state text NOT NULL CHECK (state IN ('processed','quarantined','rejected')),
  UNIQUE (device_id, vendor_event_id), FOREIGN KEY (organization_id, device_id) REFERENCES device (organization_id, id));
CREATE TABLE attendance_day (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, employee_id uuid NOT NULL, shift_date date NOT NULL, first_in timestamptz, last_out timestamptz,
  worked_min int, late_min int, early_min int, status text NOT NULL, calc_version int NOT NULL, locked boolean NOT NULL DEFAULT false,
  UNIQUE (organization_id, id), UNIQUE (employee_id, shift_date), FOREIGN KEY (organization_id, employee_id) REFERENCES employee (organization_id, id));
CREATE TABLE attendance_correction (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, attendance_day_id uuid NOT NULL, new_first_in timestamptz, new_last_out timestamptz,
  reason text NOT NULL, status text NOT NULL DEFAULT 'pending' CHECK (status IN ('pending','approved','rejected')), requested_by uuid NOT NULL, decided_by uuid,
  CHECK (decided_by IS NULL OR decided_by <> requested_by), FOREIGN KEY (organization_id, attendance_day_id) REFERENCES attendance_day (organization_id, id));
