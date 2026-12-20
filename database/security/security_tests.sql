\set ON_ERROR_STOP on

-- Supply IDs through psql -v before running this script.
-- Example:
-- psql "$DATABASE_URL" \
--   -v candidate_user_id=101 -v candidate_id=501 \
--   -v recruiter_user_id=201 -v recruiter_org_id=301 \
--   -v employer_user_id=202 -v employer_org_id=301 \
--   -v foreign_candidate_id=502 -v published_job_id=601 \
--   -f database/security/security_tests.sql

BEGIN;

-- Catalog and RLS structure checks
WITH required_tables(schema_name, table_name) AS (
    VALUES
        ('candidate_recruitment', 'candidate_profiles'),
        ('candidate_recruitment', 'job_applications'),
        ('candidate_recruitment', 'job_postings'),
        ('candidate_recruitment', 'interviews'),
        ('candidate_recruitment', 'application_status_history'),
        ('public', 'organisations'),
        ('public', 'organisation_memberships'),
        ('public', 'users')
)
SELECT
    CASE WHEN count(*) FILTER (
        WHERE c.relrowsecurity
    ) = (SELECT count(*) FROM required_tables)
        THEN 'PASS'
        ELSE 'FAIL'
    END AS result,
    'required RLS tables enabled' AS check_name
FROM required_tables rt
LEFT JOIN pg_namespace n ON n.nspname = rt.schema_name
LEFT JOIN pg_class c
  ON c.relnamespace = n.oid
 AND c.relname = rt.table_name;

-- Candidate context
SET LOCAL ROLE talentra_app;
SET LOCAL "app.user_id" = :'candidate_user_id';
SET LOCAL "app.organisation_id" = '';

SELECT 'PASS' AS result, 'candidate can read own profile' AS check_name
WHERE EXISTS (
    SELECT 1 FROM candidate_recruitment.candidate_profiles
    WHERE candidate_id = :'candidate_id'
      AND user_id = :'candidate_user_id'
);

SELECT 'PASS' AS result, 'candidate cannot read foreign profile' AS check_name
WHERE NOT EXISTS (
    SELECT 1 FROM candidate_recruitment.candidate_profiles
    WHERE candidate_id = :'foreign_candidate_id'
);

SELECT 'PASS' AS result, 'candidate can read published job' AS check_name
WHERE EXISTS (
    SELECT 1 FROM candidate_recruitment.job_postings
    WHERE job_id = :'published_job_id'
      AND job_status = 'published'
);

-- Recruiter context
SET LOCAL "app.user_id" = :'recruiter_user_id';
SET LOCAL "app.organisation_id" = :'recruiter_org_id';

SELECT 'PASS' AS result, 'recruiter can read organisation applications' AS check_name
WHERE EXISTS (
    SELECT 1
    FROM candidate_recruitment.job_applications ja
    JOIN candidate_recruitment.job_postings jp ON jp.job_id = ja.job_id
    WHERE jp.organisation_id = :'recruiter_org_id'
);

SELECT 'PASS' AS result, 'recruiter cannot read cross-organisation applications' AS check_name
WHERE NOT EXISTS (
    SELECT 1
    FROM candidate_recruitment.job_applications ja
    JOIN candidate_recruitment.job_postings jp ON jp.job_id = ja.job_id
    WHERE jp.organisation_id <> :'recruiter_org_id'
);

-- Employer context
SET LOCAL "app.user_id" = :'employer_user_id';
SET LOCAL "app.organisation_id" = :'employer_org_id';

SELECT 'PASS' AS result, 'employer can read organisation applications' AS check_name
WHERE EXISTS (
    SELECT 1
    FROM candidate_recruitment.job_applications ja
    JOIN candidate_recruitment.job_postings jp ON jp.job_id = ja.job_id
    WHERE jp.organisation_id = :'employer_org_id'
);

-- Permission matrix smoke checks
SELECT r.code AS role_code, p.code AS permission_code
FROM public.roles r
JOIN public.role_permissions rp ON rp.role_id = r.role_id
JOIN public.permissions p ON p.permission_id = rp.permission_id
WHERE r.code IN ('super_admin', 'admin', 'account_admin', 'employer', 'recruiter', 'consultant', 'candidate', 'tpo')
ORDER BY r.code, p.code;

ROLLBACK;
