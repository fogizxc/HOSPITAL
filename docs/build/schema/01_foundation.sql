-- Phase 1. Reference schema: turn into Prisma models plus SQL migrations.
-- Run as lumora_migrator. Shorthand used everywhere: T = tenant table (RLS applied by apply_tenant_rls()).
CREATE EXTENSION IF NOT EXISTS btree_gist;

CREATE TABLE user_identity (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), issuer text NOT NULL, subject text NOT NULL,
  email text NOT NULL, display_name text NOT NULL, phone text, is_platform_admin boolean NOT NULL DEFAULT false,
  status text NOT NULL DEFAULT 'active' CHECK (status IN ('active','disabled')), created_at timestamptz NOT NULL DEFAULT now(),
  UNIQUE (issuer, subject));
CREATE TABLE session (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), user_id uuid NOT NULL REFERENCES user_identity, token_hash bytea NOT NULL UNIQUE,
  csrf_hash bytea NOT NULL, active_organization_id uuid, active_branch_id uuid, ip inet, user_agent text,
  created_at timestamptz NOT NULL DEFAULT now(), last_seen_at timestamptz NOT NULL DEFAULT now(), expires_at timestamptz NOT NULL, revoked_at timestamptz);
CREATE TABLE permission (key text PRIMARY KEY, description text NOT NULL);
CREATE TABLE module (key text PRIMARY KEY, name text NOT NULL);

CREATE TABLE organization (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), code text NOT NULL UNIQUE CHECK (code ~ '^[A-Z0-9_-]{2,32}$'),
  name text NOT NULL, legal_name text, registration_no text, contact_email text, contact_phone text, gstin text, logo_file_id uuid,
  organization_type text NOT NULL CHECK (organization_type IN ('clinic','polyclinic','hospital_opd')),
  status text NOT NULL DEFAULT 'setup' CHECK (status IN ('setup','active','suspended','archived')),
  locale text NOT NULL DEFAULT 'en-IN', timezone text NOT NULL DEFAULT 'Asia/Kolkata', currency char(3) NOT NULL DEFAULT 'INR',
  version int NOT NULL DEFAULT 1, created_at timestamptz NOT NULL DEFAULT now());
CREATE TABLE organization_setting (organization_id uuid NOT NULL REFERENCES organization, key text NOT NULL, value jsonb NOT NULL,
  version int NOT NULL DEFAULT 1, PRIMARY KEY (organization_id, key));
CREATE TABLE branch (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL REFERENCES organization, code text NOT NULL, name text NOT NULL,
  address text, phone text, timezone text, opening_hours jsonb, emergency_hours text,
  status text NOT NULL DEFAULT 'active' CHECK (status IN ('active','inactive','archived')), version int NOT NULL DEFAULT 1,
  UNIQUE (organization_id, id), UNIQUE (organization_id, code));
CREATE TABLE department (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, branch_id uuid NOT NULL, code text NOT NULL, name text NOT NULL,
  status text NOT NULL DEFAULT 'active' CHECK (status IN ('active','inactive')), version int NOT NULL DEFAULT 1,
  UNIQUE (organization_id, id), UNIQUE (branch_id, code), FOREIGN KEY (organization_id, branch_id) REFERENCES branch (organization_id, id));
CREATE TABLE location (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, department_id uuid NOT NULL,
  kind text NOT NULL CHECK (kind IN ('room','counter','bay')), name text NOT NULL, status text NOT NULL DEFAULT 'active',
  UNIQUE (organization_id, id), UNIQUE (department_id, name), FOREIGN KEY (organization_id, department_id) REFERENCES department (organization_id, id));

CREATE TABLE membership (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL REFERENCES organization, user_id uuid NOT NULL REFERENCES user_identity,
  status text NOT NULL DEFAULT 'active' CHECK (status IN ('active','suspended','revoked')), created_at timestamptz NOT NULL DEFAULT now(),
  UNIQUE (organization_id, id), UNIQUE (organization_id, user_id));
CREATE TABLE role (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL REFERENCES organization, key text NOT NULL, name text NOT NULL,
  is_system boolean NOT NULL DEFAULT false, active boolean NOT NULL DEFAULT true, version int NOT NULL DEFAULT 1,
  UNIQUE (organization_id, id), UNIQUE (organization_id, key));
CREATE TABLE role_permission (organization_id uuid NOT NULL, role_id uuid NOT NULL, permission_key text NOT NULL REFERENCES permission,
  PRIMARY KEY (role_id, permission_key), FOREIGN KEY (organization_id, role_id) REFERENCES role (organization_id, id));
CREATE TABLE role_assignment (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, membership_id uuid NOT NULL, role_id uuid NOT NULL,
  branch_id uuid, assigned_at timestamptz NOT NULL DEFAULT now(), revoked_at timestamptz,
  FOREIGN KEY (organization_id, membership_id) REFERENCES membership (organization_id, id),
  FOREIGN KEY (organization_id, role_id) REFERENCES role (organization_id, id),
  FOREIGN KEY (organization_id, branch_id) REFERENCES branch (organization_id, id));
CREATE UNIQUE INDEX role_assignment_live ON role_assignment (membership_id, role_id, COALESCE(branch_id,'00000000-0000-0000-0000-000000000000')) WHERE revoked_at IS NULL;
CREATE TABLE invitation (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, email text NOT NULL, role_id uuid NOT NULL, branch_id uuid,
  token_hash bytea NOT NULL UNIQUE, status text NOT NULL DEFAULT 'pending' CHECK (status IN ('pending','accepted','expired','revoked')),
  invited_by uuid NOT NULL REFERENCES user_identity, expires_at timestamptz NOT NULL, accepted_at timestamptz,
  FOREIGN KEY (organization_id, role_id) REFERENCES role (organization_id, id), FOREIGN KEY (organization_id, branch_id) REFERENCES branch (organization_id, id));
CREATE TABLE entitlement (organization_id uuid NOT NULL REFERENCES organization, module_key text NOT NULL REFERENCES module,
  state text NOT NULL CHECK (state IN ('active','suspended','revoked')), valid_from timestamptz NOT NULL DEFAULT now(), valid_until timestamptz,
  reason text NOT NULL, version int NOT NULL DEFAULT 1, PRIMARY KEY (organization_id, module_key));
CREATE TABLE branch_module (organization_id uuid NOT NULL, branch_id uuid NOT NULL, module_key text NOT NULL, enabled boolean NOT NULL, version int NOT NULL DEFAULT 1,
  PRIMARY KEY (branch_id, module_key), FOREIGN KEY (organization_id, branch_id) REFERENCES branch (organization_id, id),
  FOREIGN KEY (organization_id, module_key) REFERENCES entitlement);

CREATE TABLE audit_event (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid, branch_id uuid, actor_user_id uuid, action text NOT NULL,
  target_type text NOT NULL, target_id text, result text NOT NULL CHECK (result IN ('success','denied','failure')), reason text,
  request_id text NOT NULL, metadata jsonb NOT NULL DEFAULT '{}', occurred_at timestamptz NOT NULL DEFAULT now());
CREATE INDEX ON audit_event (organization_id, occurred_at DESC);
CREATE TABLE outbox_event (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL REFERENCES organization, branch_id uuid, event_type text NOT NULL,
  aggregate_id uuid NOT NULL, payload jsonb NOT NULL, available_at timestamptz NOT NULL DEFAULT now(), attempts int NOT NULL DEFAULT 0,
  published_at timestamptz, dead_at timestamptz, last_error text);
CREATE INDEX ON outbox_event (available_at) WHERE published_at IS NULL AND dead_at IS NULL;
CREATE TABLE processed_event (organization_id uuid NOT NULL, consumer text NOT NULL, event_id uuid NOT NULL, processed_at timestamptz NOT NULL DEFAULT now(),
  PRIMARY KEY (consumer, event_id));
CREATE TABLE idempotency_key (organization_id uuid, user_id uuid NOT NULL, key text NOT NULL, route text NOT NULL, request_hash bytea NOT NULL,
  status_code int, response jsonb, expires_at timestamptz NOT NULL, PRIMARY KEY (user_id, route, key));
CREATE TABLE number_sequence (organization_id uuid NOT NULL REFERENCES organization, key text NOT NULL, next_value bigint NOT NULL DEFAULT 1, PRIMARY KEY (organization_id, key));
CREATE TABLE file_object (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL REFERENCES organization, object_key text NOT NULL UNIQUE,
  filename text NOT NULL, mime text NOT NULL, size_bytes bigint NOT NULL CHECK (size_bytes BETWEEN 1 AND 15728640), sha256 bytea,
  status text NOT NULL DEFAULT 'pending' CHECK (status IN ('pending','clean','rejected')), uploaded_by uuid NOT NULL, created_at timestamptz NOT NULL DEFAULT now(),
  UNIQUE (organization_id, id));
CREATE TABLE notification (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL REFERENCES organization, user_id uuid NOT NULL REFERENCES user_identity,
  kind text NOT NULL, title text NOT NULL, link text, requires_ack boolean NOT NULL DEFAULT false, read_at timestamptz, acknowledged_at timestamptz,
  created_at timestamptz NOT NULL DEFAULT now());

-- Tenant context helpers
CREATE FUNCTION app_org() RETURNS uuid LANGUAGE sql STABLE AS $$ SELECT NULLIF(current_setting('app.org_id', true), '')::uuid $$;
CREATE FUNCTION app_user() RETURNS uuid LANGUAGE sql STABLE AS $$ SELECT NULLIF(current_setting('app.user_id', true), '')::uuid $$;
CREATE FUNCTION app_is_platform() RETURNS boolean LANGUAGE sql STABLE AS $$ SELECT COALESCE(current_setting('app.platform', true) = 'on', false) $$;

-- Run at the end of EVERY migration that adds tables: enables RLS on each table with organization_id that lacks a policy.
CREATE FUNCTION apply_tenant_rls() RETURNS void LANGUAGE plpgsql AS $$
DECLARE t text;
BEGIN
  FOR t IN SELECT c.relname FROM pg_class c JOIN pg_attribute a ON a.attrelid=c.oid AND a.attname='organization_id'
    WHERE c.relkind='r' AND c.relnamespace='public'::regnamespace AND NOT c.relrowsecurity
  LOOP
    EXECUTE format('ALTER TABLE %I ENABLE ROW LEVEL SECURITY', t);
    EXECUTE format('CREATE POLICY tenant ON %I USING (organization_id = app_org()) WITH CHECK (organization_id = app_org())', t);
  END LOOP;
END $$;
SELECT apply_tenant_rls();

-- Extra access (policies are OR-ed)
ALTER TABLE organization ENABLE ROW LEVEL SECURITY;
CREATE POLICY own ON organization USING (id = app_org() OR app_is_platform()) WITH CHECK (id = app_org() OR app_is_platform());
CREATE POLICY mine ON membership FOR SELECT USING (user_id = app_user());
CREATE POLICY member_org ON organization FOR SELECT USING (id IN (SELECT organization_id FROM membership WHERE user_id = app_user()));
DO $$ DECLARE t text; BEGIN
  FOREACH t IN ARRAY ARRAY['membership','entitlement','audit_event','role','role_permission','role_assignment','invitation','branch','number_sequence','outbox_event'] LOOP
    EXECUTE format('CREATE POLICY platform ON %I USING (app_is_platform()) WITH CHECK (app_is_platform())', t);
  END LOOP; END $$;

-- Entry points that have no tenant yet. Return identifiers only.
CREATE FUNCTION invitation_tenant(p_token_hash bytea) RETURNS uuid LANGUAGE sql SECURITY DEFINER SET search_path=public
  AS $$ SELECT organization_id FROM invitation WHERE token_hash = p_token_hash AND status='pending' AND expires_at > now() $$;
CREATE FUNCTION claim_outbox(p_limit int) RETURNS TABLE (id uuid, organization_id uuid) LANGUAGE sql SECURITY DEFINER SET search_path=public
  AS $$ UPDATE outbox_event o SET available_at = now() + interval '60 seconds', attempts = attempts + 1
        WHERE o.id IN (SELECT e.id FROM outbox_event e WHERE e.published_at IS NULL AND e.dead_at IS NULL AND e.available_at <= now()
                       ORDER BY e.available_at LIMIT p_limit FOR UPDATE SKIP LOCKED)
        RETURNING o.id, o.organization_id $$;

-- Platform requests have no tenant yet: a user always sees their own idempotency keys.
CREATE POLICY own_key ON idempotency_key USING (user_id = app_user()) WITH CHECK (user_id = app_user() AND (organization_id IS NULL OR organization_id = app_org()));

-- Grants. Run SELECT apply_grants(); at the end of EVERY migration. It re-applies the append-only revokes.
CREATE FUNCTION apply_grants() RETURNS void LANGUAGE plpgsql AS $$
DECLARE t text;
BEGIN
  GRANT USAGE ON SCHEMA public TO lumora_app;
  GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO lumora_app;
  REVOKE INSERT, UPDATE ON permission, module FROM lumora_app;
  FOREACH t IN ARRAY ARRAY['audit_event','processed_event','stock_ledger','inventory_ledger','reagent_movement','payment','payment_allocation','credit_note','handover','appointment_history'] LOOP
    IF to_regclass(t) IS NOT NULL THEN EXECUTE format('REVOKE UPDATE, DELETE ON %I FROM lumora_app', t); END IF;
  END LOOP;
  FOREACH t IN ARRAY ARRAY['session','idempotency_key','role_permission','prescription_item','invoice_line'] LOOP
    IF to_regclass(t) IS NOT NULL THEN EXECUTE format('GRANT DELETE ON %I TO lumora_app', t); END IF;
  END LOOP;
END $$;
SELECT apply_grants();
