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
- `database/analytics/recruitment_kpis.sql` - recruitment KPI SQL
- `database/analytics/dashboard_queries.sql` - JSON-compatible dashboard SQL
- `docs/Analytics_Documentation.md` - analytics model and tenant-safety audit
- `docs/KPI_Definitions.md` - recruitment KPI status definitions
- `docs/Analytics_Test_Results.md` - static and required live test results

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

FastAPI Backend
---------------

The backend scaffold is in `backend/`. Data-backed API routes intentionally return HTTP 501
until the existing database schema and live connection settings have been verified. No tables
are created or modified by the backend.

### Setup

Use Python 3.13:

```powershell
py -3.13 -m venv backend\.venv
backend\.venv\Scripts\Activate.ps1
python -m pip install -r backend\requirements.txt
Copy-Item backend\.env.example backend\.env
```

Set `DATABASE_URL` in `backend\.env` to the existing Supabase PostgreSQL connection string.
Keep this file private; it is excluded from Git. Configure `SUPABASE_URL` and either
`SUPABASE_JWKS_URL` or the legacy `SUPABASE_JWT_SECRET` for backend JWT verification.
`DEMO_MODE` defaults to `false`; no demo identity or production auth bypass is provided.

Run the API from the repository root:

```powershell
backend\.venv\Scripts\python.exe -m uvicorn app.main:app --app-dir backend --reload
```

Swagger UI is at `/docs`; health check is at `/api/health`. Import
`backend/postman/Talentra.postman_collection.json` into Postman. While the database-dependent
routes are pending, run scaffold tests with:

```powershell
backend\.venv\Scripts\python.exe -m pytest backend\tests
```

### Recruitment analytics SQL review

The SQL files do not create or modify tables. Run them only against the existing
database with a configured `talentra_app` session context:

```bash
psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -f database/analytics/recruitment_kpis.sql
psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -f database/analytics/dashboard_queries.sql
```

Set `app.user_id` and `app.organisation_id` transaction-locally before running
the analytics queries. Do not run the SQL scripts with a role that bypasses RLS.