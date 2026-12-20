Talentra Database and Security
==============================

Talentra uses PostgreSQL/Supabase for recruitment data, RBAC, and row-level security.
The database is not recreated or restored by these scripts.

Repository Layout
-----------------

- `database/talentra_db1.sql.sql` - existing schema dump
- `database/security/rbac_permissions.sql` - additive permission catalogue and role mappings
- `database/security/rls_policies.sql` - additive RLS policies
- `database/security/security_tests.sql` - psql account/context security checks
- `docs/RBAC_Matrix.md` - role and permission matrix
- `docs/Database_Security.md` - deployment and verification guide

Prerequisites
-------------

- PostgreSQL/psql with access to the existing Talentra database
- The `talentra_app` database role
- Existing roles and active organisation memberships
- A database URL in your shell environment

Do not place database credentials in this repository or in source files.

Deployment
----------

Run the scripts against the existing database:

```bash
psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -f database/security/rbac_permissions.sql
psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -f database/security/rls_policies.sql
```

Both scripts run in transactions. They do not recreate tables, remove mappings, delete data,
or disable RLS.

Security Tests
--------------

Replace the example IDs with IDs from real test accounts and memberships:

```bash
psql "$DATABASE_URL" \
  -v candidate_user_id=101 \
  -v candidate_id=501 \
  -v recruiter_user_id=201 \
  -v recruiter_org_id=301 \
  -v employer_user_id=202 \
  -v employer_org_id=301 \
  -v foreign_candidate_id=502 \
  -v published_job_id=601 \
  -f database/security/security_tests.sql
```

The test script rolls back its transaction. Review `docs/Database_Security.md` before running
against a production database.