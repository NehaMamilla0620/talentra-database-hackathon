# Talentra Database Security

## Purpose

This document describes the reviewed Talentra PostgreSQL/Supabase security controls and the safe deployment steps for the RBAC and RLS scripts.

## Pre-change audit

The supplied dump contains the Talentra schemas, tables, constraints, triggers, helper functions, grants, and RLS policies. It is a schema dump rather than a seeded database dump, so catalogue rows and live role mappings could not be audited by data values.

### Existing controls reviewed

- RLS is enabled on the Talentra recruitment tables, public user/organisation tables, and application history.
- Candidate ownership is based on `candidate_profiles.user_id`.
- Organisation access is based on `app.user_id`, `app.organisation_id`, active membership, and role code.
- Application management is constrained to employers, recruiters, administrators, and account administrators in the same organisation.
- Published-job application submission is enforced in both RLS and `validate_application_change()`.
- Candidate withdrawal is constrained to submitted applications owned by the candidate.
- Status transitions are validated for `submitted`, `under_review`, `shortlisted`, `selected`, `rejected`, and `withdrawn`.

### Identified gaps

- No role permissions seed/mapping script was present in the dump.
- Candidate profiles, education, experience, projects, and resumes lacked complete ownership policies for insert/update/delete.
- Candidate resumes had an owner-only SELECT policy and no organisation-scoped read policy.
- Organisation membership INSERT/UPDATE did not have explicit RLS policies.
- The custom context helpers rely on transaction settings. The trusted backend must set those values from server-side identity, never from untrusted request input.

## Security scripts

### `database/security/rbac_permissions.sql`

Creates missing permission catalogue rows and missing role-permission mappings with `ON CONFLICT DO NOTHING`. It does not delete, update, or replace existing mappings.

### `database/security/rls_policies.sql`

Adds missing policies only when named policies do not already exist. It does not drop policies, disable RLS, or recreate tables/functions.

Added controls include:

- Candidate-owned profile insertion
- Organisation-scoped resume reads
- Candidate-owned update/delete controls for education, experience, projects, and resumes
- Admin/account-admin membership insert/update controls

## Backend context requirements

Use a transaction-local, server-verified context:

```sql
SET LOCAL app.user_id = '<server-resolved user_id>';
SET LOCAL app.organisation_id = '<server-selected organisation_id>';
SET LOCAL ROLE talentra_app;
```

Do not accept `app.user_id` or `app.organisation_id` directly from frontend or anonymous request parameters. Validate the user and organisation on the backend before setting both values.

## Deployment

Run against the existing database only:

```bash
psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -f database/security/rbac_permissions.sql
psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -f database/security/rls_policies.sql
```

Both scripts run in transactions and are idempotent. Review the generated catalogue and policy rows before production use.

## Verification

Run the read-only security test template with explicit test IDs:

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

The script rolls back all transaction state. A passing row does not prove an account has the role membership unless the test setup has real active memberships.

## Verification queries

```sql
-- RLS state
SELECT n.nspname AS schema_name, c.relname AS table_name, c.relrowsecurity, c.relforcerowsecurity
FROM pg_class c
JOIN pg_namespace n ON n.oid = c.relnamespace
WHERE n.nspname IN ('public', 'candidate_recruitment')
ORDER BY n.nspname, c.relname;

-- Policies
SELECT schemaname, tablename, policyname, cmd, roles, qual, with_check
FROM pg_policies
WHERE schemaname IN ('public', 'candidate_recruitment')
ORDER BY schemaname, tablename, policyname;

-- Catalogue and mappings
SELECT r.code AS role_code, p.code AS permission_code
FROM public.roles r
JOIN public.role_permissions rp ON rp.role_id = r.role_id
JOIN public.permissions p ON p.permission_id = rp.permission_id
ORDER BY r.code, p.code;

-- Duplicate mapping check
SELECT role_id, permission_id, count(*)
FROM public.role_permissions
GROUP BY role_id, permission_id
HAVING count(*) > 1;
```
