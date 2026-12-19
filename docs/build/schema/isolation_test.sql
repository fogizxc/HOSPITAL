DO $$
DECLARE a uuid; b uuid; br uuid; u uuid; doc uuid; m uuid; svc uuid; pat uuid; n int;
BEGIN
  SELECT count(*) INTO n FROM pg_class c JOIN pg_attribute x ON x.attrelid=c.oid AND x.attname='organization_id'
   WHERE c.relkind='r' AND c.relnamespace='public'::regnamespace AND NOT c.relrowsecurity;
  ASSERT n = 0, 'tenant table without RLS';
  INSERT INTO organization(code,name,organization_type) VALUES ('AAA','A','clinic') RETURNING id INTO a;
  INSERT INTO organization(code,name,organization_type) VALUES ('BBB','B','clinic') RETURNING id INTO b;
  INSERT INTO branch(organization_id,code,name) VALUES (a,'M1','Main') RETURNING id INTO br;
  INSERT INTO user_identity(issuer,subject,email,display_name) VALUES ('t','1','d@example.test','Doc') RETURNING id INTO u;
  INSERT INTO membership(organization_id,user_id) VALUES (a,u) RETURNING id INTO m;
  INSERT INTO staff_profile(organization_id,membership_id,kind) VALUES (a,m,'doctor') RETURNING id INTO doc;
  INSERT INTO service_item(organization_id,code,name,category,price_minor) VALUES (a,'C1','Consult','consultation',50000) RETURNING id INTO svc;
  INSERT INTO patient(organization_id,registered_branch_id,patient_number,full_name,age_years_estimated,created_by) VALUES (a,br,'P1','Test',30,u) RETURNING id INTO pat;
  INSERT INTO appointment(organization_id,branch_id,patient_id,doctor_id,service_id,appointment_number,type,source,starts_at,ends_at,fee_minor,created_by)
    VALUES (a,br,pat,doc,svc,'A1','new','desk','2027-01-01 10:00+00','2027-01-01 10:15+00',50000,u);
  BEGIN
    INSERT INTO appointment(organization_id,branch_id,patient_id,doctor_id,service_id,appointment_number,type,source,starts_at,ends_at,fee_minor,created_by)
      VALUES (a,br,pat,doc,svc,'A2','new','desk','2027-01-01 10:05+00','2027-01-01 10:20+00',50000,u);
    RAISE EXCEPTION 'double booking allowed';
  EXCEPTION WHEN exclusion_violation THEN NULL; END;
  SET LOCAL ROLE lumora_app;
  SELECT count(*) INTO n FROM patient; ASSERT n = 0, 'rows visible without tenant';
  PERFORM set_config('app.org_id', b::text, true);
  SELECT count(*) INTO n FROM patient; ASSERT n = 0, 'cross-tenant read';
  PERFORM set_config('app.org_id', a::text, true);
  SELECT count(*) INTO n FROM patient; ASSERT n = 1, 'own rows hidden';
  SELECT count(*) INTO n FROM organization; ASSERT n = 1, 'organization leak';
  PERFORM set_config('app.org_id', '', true); PERFORM set_config('app.user_id', u::text, true);
  SELECT count(*) INTO n FROM membership; ASSERT n = 1, 'own membership not visible';
  SELECT count(*) INTO n FROM organization; ASSERT n = 1, 'member organization not visible';
  ASSERT NOT has_table_privilege('audit_event','UPDATE') AND NOT has_table_privilege('payment','UPDATE'), 'append-only table is updatable';
  INSERT INTO idempotency_key(user_id,key,route,request_hash,expires_at) VALUES (u,'k','r','\x00',now()+interval '1 day');
  RAISE NOTICE 'isolation and booking checks passed';
  RAISE EXCEPTION 'rollback' USING ERRCODE = 'P9999';
EXCEPTION WHEN SQLSTATE 'P9999' THEN NULL;
END $$;
