-- Talentra recruitment KPI queries
-- Authoritative source: candidate_recruitment.job_applications and job_postings.
-- Run with a talentra_app role/session context containing app.user_id and
-- app.organisation_id. The explicit organisation filter prevents cross-tenant reads.

\set ON_ERROR_STOP on

-- 1-6. Dashboard KPI summary
SELECT
    count(*)::bigint AS total_applications,
    count(*) FILTER (WHERE ja.application_status = 'submitted')::bigint AS submitted,
    count(*) FILTER (WHERE ja.application_status = 'under_review')::bigint AS under_review,
    count(*) FILTER (WHERE ja.application_status = 'shortlisted')::bigint AS shortlisted,
    count(*) FILTER (WHERE ja.application_status = 'selected')::bigint AS selected,
    count(*) FILTER (WHERE ja.application_status = 'rejected')::bigint AS rejected,
    count(*) FILTER (WHERE ja.application_status = 'withdrawn')::bigint AS withdrawn
FROM candidate_recruitment.job_applications ja
JOIN candidate_recruitment.job_postings jp ON jp.job_id = ja.job_id
WHERE jp.organisation_id = app_private.current_organisation_id();

-- 7. Applications grouped by job
SELECT
    jp.job_id,
    jp.job_title,
    count(ja.application_id)::bigint AS total_applications,
    count(*) FILTER (WHERE ja.application_status = 'submitted')::bigint AS submitted,
    count(*) FILTER (WHERE ja.application_status = 'under_review')::bigint AS under_review,
    count(*) FILTER (WHERE ja.application_status = 'shortlisted')::bigint AS shortlisted,
    count(*) FILTER (WHERE ja.application_status = 'selected')::bigint AS selected,
    count(*) FILTER (WHERE ja.application_status = 'rejected')::bigint AS rejected,
    count(*) FILTER (WHERE ja.application_status = 'withdrawn')::bigint AS withdrawn
FROM candidate_recruitment.job_postings jp
LEFT JOIN candidate_recruitment.job_applications ja ON ja.job_id = jp.job_id
WHERE jp.organisation_id = app_private.current_organisation_id()
GROUP BY jp.job_id, jp.job_title
ORDER BY total_applications DESC, jp.job_title;

-- 8. Applications grouped by organisation
-- This result is intentionally limited to the current organisation context.
SELECT
    o.organisation_id,
    o.name AS organisation_name,
    count(ja.application_id)::bigint AS total_applications,
    count(*) FILTER (WHERE ja.application_status = 'submitted')::bigint AS submitted,
    count(*) FILTER (WHERE ja.application_status = 'under_review')::bigint AS under_review,
    count(*) FILTER (WHERE ja.application_status = 'shortlisted')::bigint AS shortlisted,
    count(*) FILTER (WHERE ja.application_status = 'selected')::bigint AS selected,
    count(*) FILTER (WHERE ja.application_status = 'rejected')::bigint AS rejected,
    count(*) FILTER (WHERE ja.application_status = 'withdrawn')::bigint AS withdrawn
FROM public.organisations o
JOIN candidate_recruitment.job_postings jp
  ON jp.organisation_id = o.organisation_id
LEFT JOIN candidate_recruitment.job_applications ja
  ON ja.job_id = jp.job_id
WHERE o.organisation_id = app_private.current_organisation_id()
GROUP BY o.organisation_id, o.name
ORDER BY o.name;

-- 9. Interview performance
SELECT
    i.interview_status,
    count(*)::bigint AS total_interviews,
    count(*) FILTER (WHERE i.rating IS NOT NULL)::bigint AS rated_interviews,
    round(avg(i.rating), 2) AS average_rating,
    round(avg(i.duration_minutes), 2) AS average_duration_minutes
FROM candidate_recruitment.interviews i
JOIN candidate_recruitment.job_applications ja
  ON ja.application_id = i.application_id
JOIN candidate_recruitment.job_postings jp
  ON jp.job_id = ja.job_id
WHERE jp.organisation_id = app_private.current_organisation_id()
GROUP BY i.interview_status
ORDER BY i.interview_status;

-- 10. Recruitment pipeline
SELECT
    rs.stage_id,
    rs.stage_name,
    rs.stage_order,
    count(ja.application_id)::bigint AS total_applications,
    count(*) FILTER (WHERE ja.application_status = 'selected')::bigint AS selected_applications,
    count(*) FILTER (WHERE ja.application_status = 'rejected')::bigint AS rejected_applications,
    count(*) FILTER (WHERE ja.application_status = 'shortlisted')::bigint AS shortlisted_applications,
    count(*) FILTER (WHERE ja.application_status = 'under_review')::bigint AS under_review_applications,
    count(*) FILTER (WHERE ja.application_status = 'submitted')::bigint AS submitted_applications
FROM candidate_recruitment.recruitment_stages rs
LEFT JOIN candidate_recruitment.job_applications ja
  ON ja.stage_id = rs.stage_id
 AND EXISTS (
     SELECT 1
     FROM candidate_recruitment.job_postings jp
     WHERE jp.job_id = ja.job_id
       AND jp.organisation_id = app_private.current_organisation_id()
 )
WHERE rs.is_active = true
GROUP BY rs.stage_id, rs.stage_name, rs.stage_order
ORDER BY rs.stage_order;

-- Important query EXPLAIN templates
-- EXPLAIN (ANALYZE, BUFFERS, WAL, SETTINGS)
-- SELECT ... the KPI summary query above;
--
-- EXPLAIN (ANALYZE, BUFFERS)
-- SELECT ... the applications-by-job query above;
