-- Phase 10
CREATE TABLE portal_link (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), organization_id uuid NOT NULL, patient_id uuid NOT NULL, user_id uuid REFERENCES user_identity,
  relation text NOT NULL DEFAULT 'self' CHECK (relation IN ('self','guardian')), token_hash bytea UNIQUE, expires_at timestamptz, linked_at timestamptz, revoked_at timestamptz,
  FOREIGN KEY (organization_id, patient_id) REFERENCES patient (organization_id, id));
CREATE UNIQUE INDEX ON portal_link (patient_id, user_id) WHERE revoked_at IS NULL;
-- The portal user sees only rows for linked patients: enforce in the portal module AND add RLS policies keyed on app.patient_id.
CREATE FUNCTION portal_tenant(p_token_hash bytea) RETURNS uuid LANGUAGE sql SECURITY DEFINER SET search_path=public
  AS $$ SELECT organization_id FROM portal_link WHERE token_hash = p_token_hash AND linked_at IS NULL AND expires_at > now() $$;
