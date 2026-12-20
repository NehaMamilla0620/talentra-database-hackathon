# Analytics Test Results

## Test scope

Static audit target:

- `database/talentra_db1.sql.sql`
- Exported tables, constraints, indexes, views, grants, functions, triggers,
  and RLS policies

No live PostgreSQL/Supabase connection was present in the workspace. The SQL
export contains no data `COPY` rows. No `EXPLAIN ANALYZE` or live result count
can therefore be claimed as verified.

## Static checks

| Check | Result | Evidence |
|---|---|---|
| Recruitment status values match SQL | PASS | CHECK constraint defines submitted, under_review, shortlisted, rejected, selected, withdrawn |
| Dashboard uses only real status values | PASS | All dashboard filters use the CHECK-constraint values |
| Organisation scoping included | PASS | KPI and dashboard queries join jobs and require current organisation |
| Analytics views use security invoker | PASS | All exported analytics views declare `security_invoker='true'` |
| `talentra_app` direct analytics fact grants | FAIL | Export has view SELECT grants but no direct fact/dimension SELECT grants |
| Analytics view tenant isolation | FAIL / unverified | Analytics tables have no exported RLS policies or organisation filter |
| Existing recruitment status view correctness | FAIL | `v_job_application_summary` uses invalid `accepted` and `pending` statuses |
| Existing KPI alias correctness | FAIL | `v_kpi_recruitment.accepted_applications` checks `selected` |
| Existing analytics pipeline status correctness | FAIL | `v_recruitment_pipeline` checks invalid `accepted` status |
| Live data verification | NOT RUN | Export contains no data rows |
| Live EXPLAIN ANALYZE | NOT RUN | No live database connection |

## SQL test cases

Run these against a database instance after setting the organisation context:

1. Confirm the KPI summary count equals:
   `count(job_applications)` joined to current organisation jobs.
2. Confirm sum of all status buckets plus withdrawn equals total applications.
3. Confirm applications-by-job sums to the total KPI.
4. Confirm active pipeline stage counts sum to total applications belonging to
   active stages.
5. Confirm interview performance has no cross-organisation interviews.
6. Confirm candidate role context yields no organisation dashboard rows unless
   an organisation context is valid.
7. Confirm a recruiter in organisation A cannot see organisation B job,
   application, or interview rows.
8. Confirm the six application status buckets contain no NULL or invalid values.

## Security test

Use `database/security/security_tests.sql` with real test IDs. Its catalogue
check verifies RLS on:

- `candidate_recruitment.application_status_history`
- `candidate_recruitment.candidate_education`
- `candidate_recruitment.candidate_experience`
- `candidate_recruitment.candidate_profiles`
- `candidate_recruitment.candidate_projects`
- `candidate_recruitment.candidate_resumes`
- `candidate_recruitment.candidate_skills`
- `candidate_recruitment.interviews`
- `candidate_recruitment.job_applications`
- `candidate_recruitment.job_postings`
- `public.organisation_memberships`
- `public.organisations`
- `public.users`

## Performance test

Required live commands:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT
    count(*),
    count(*) FILTER (WHERE ja.application_status = 'submitted')
FROM candidate_recruitment.job_applications ja
JOIN candidate_recruitment.job_postings jp ON jp.job_id = ja.job_id
WHERE jp.organisation_id = app_private.current_organisation_id();
```

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT jp.job_id, jp.job_title, count(ja.application_id)
FROM candidate_recruitment.job_postings jp
LEFT JOIN candidate_recruitment.job_applications ja ON ja.job_id = jp.job_id
WHERE jp.organisation_id = app_private.current_organisation_id()
GROUP BY jp.job_id, jp.job_title;
```

Do not add indexes solely from a static review. Add or change one only if a
realistic live plan shows sequential scans or a costly sort as justified.
