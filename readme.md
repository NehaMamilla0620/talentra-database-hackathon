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

React Frontend
--------------

The React/Vite application is in `frontend/`. It defaults to clearly identified,
browser-local demo data so the candidate and recruiter workflows can be presented
before the data-backed FastAPI routes are ready. The demo login accepts any valid
email and a non-empty password; it does not create an account or authenticate a
real user.

### Setup and run

```powershell
Set-Location frontend
npm.cmd install
Copy-Item .env.example .env
npm.cmd run dev
```

Use `npm.cmd run build` to create the production bundle in `frontend/dist`.

Set `VITE_USE_MOCK_DATA=false` when the FastAPI endpoints are ready. Set
`VITE_API_BASE_URL` to the API prefix (for example
`http://127.0.0.1:8000/api`). API mode signs in through Supabase Auth using
`VITE_SUPABASE_URL` and the public `VITE_SUPABASE_ANON_KEY`; the resulting
access token is sent as a bearer token to FastAPI. Never put a database
credential or Supabase service-role key in the frontend environment.
Set the backend `CORS_ORIGINS` to the exact frontend origin (Vite defaults to
`http://localhost:5173`) and configure Supabase JWT verification on FastAPI.

The API scaffold currently returns HTTP 501 for data-backed routes. The frontend
does not hide those errors by falling back to demo data. Before enabling API
mode, coordinate and implement the final response schemas with the backend
developer. The current adapter accepts a raw JSON array or a named array
(`{ "jobs": [...] }` / `{ "applications": [...] }`) for list endpoints. Jobs
use the existing schema names `job_id`, `job_title`, `job_description`,
`employment_type`, `work_mode`, `posted_at`, and `closing_date`. Applications
use `application_id`, `job_id`, `application_status`, `applied_at`, and flat
candidate `first_name`, `last_name`, and `email` fields.

The create request is `{ "job_id": <id> }`; the API must return the created
application with `application_id`. Status updates send
`{ "application_status": "<status>" }`; a successful response may be an
updated application object or HTTP 204. Status transitions in the UI match the
existing database trigger: submitted → under review → shortlisted → selected,
with rejection permitted from under review or shortlisted.

The analytics API must return an object. It can return KPI counts at top level
or under `dashboard`; `applications_by_job` entries may use either
`applications` or the SQL query's `total_applications` field. Optional
`recruitment_trend` entries use `month` and `applications`. Candidate profile
GET returns a profile object (or `{ "profile": {...} }`); profile updates send
the existing candidate columns `first_name`, `last_name`, `phone`,
`professional_summary`, `linkedin_url`, and `github_url`.

API mode derives the visible role from the signed-in user's `app_metadata.role`
claim (`recruiter` or candidate by default); this is only for UI routing. The
backend must continue to verify the JWT and authorize every request. A 401
response clears the local session and returns the user to sign-in. Candidate
profile read/update use the candidate profile page. The access token stays in
`sessionStorage`; an expired token is not refreshed and requires signing in
again.