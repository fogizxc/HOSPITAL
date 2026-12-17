#!/usr/bin/env bash
# Loads the reference schema into an empty scratch database and proves tenant isolation and key constraints.
# Usage: PGHOST=... PGUSER=<superuser> ./validate.sh
set -euo pipefail
cd "$(dirname "$0")"
DB=lumora_schema_check
dropdb --if-exists $DB; createdb $DB
psql -q -d postgres -c "DO \$\$ BEGIN IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname='lumora_app') THEN CREATE ROLE lumora_app LOGIN; END IF; END \$\$"
for f in 01_foundation 02_front_desk 03_clinical 05_pharmacy 06_billing 07_hr_attendance 08_diagnostics 09_inpatient_ops 10_portal; do
  psql -q -v ON_ERROR_STOP=1 -d $DB -f $f.sql >/dev/null
  psql -q -v ON_ERROR_STOP=1 -d $DB -c "SELECT apply_tenant_rls(); SELECT apply_grants();" >/dev/null
  echo "ok $f"
done
psql -q -v ON_ERROR_STOP=1 -d $DB -f isolation_test.sql
dropdb $DB
