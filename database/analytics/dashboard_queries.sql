-- React dashboard JSON queries
-- All values are derived from live database rows, not constants.
-- Run under talentra_app with app.user_id and app.organisation_id set.

\set ON_ERROR_STOP on

-- One-row JSON object for KPI cards
SELECT jsonb_build_object(
    'total_applications', count(*)::bigint,
    'submitted', count(*) FILTER (WHERE ja.application_status = 'submitted')::bigint,
    'under_review', count(*) FILTER (WHERE ja.application_status = 'under_review')::bigint,
    'shortlisted', count(*) FILTER (WHERE ja.application_status = 'shortlisted')::bigint,
    'selected', count(*) FILTER (WHERE ja.application_status = 'selected')::bigint,
    'rejected', count(*) FILTER (WHERE ja.application_status = 'rejected')::bigint,
    'withdrawn', count(*) FILTER (WHERE ja.application_status = 'withdrawn')::bigint
) AS dashboard
FROM candidate_recruitment.job_applications ja
JOIN candidate_recruitment.job_postings jp ON jp.job_id = ja.job_id
WHERE jp.organisation_id = app_private.current_organisation_id();

-- JSON array for applications by job
SELECT coalesce(
    jsonb_agg(
        jsonb_build_object(
            'job_id', jp.job_id,
            'job_title', jp.job_title,
            'total_applications', count(ja.application_id)::bigint,
            'submitted', count(*) FILTER (WHERE ja.application_status = 'submitted')::bigint,
            'under_review', count(*) FILTER (WHERE ja.application_status = 'under_review')::bigint,
            'shortlisted', count(*) FILTER (WHERE ja.application_status = 'shortlisted')::bigint,
            'selected', count(*) FILTER (WHERE ja.application_status = 'selected')::bigint,
            'rejected', count(*) FILTER (WHERE ja.application_status = 'rejected')::bigint
        )
        ORDER BY count(ja.application_id) DESC, jp.job_title
    ),
    '[]'::jsonb
) AS applications_by_job
FROM candidate_recruitment.job_postings jp
LEFT JOIN candidate_recruitment.job_applications ja ON ja.job_id = jp.job_id
WHERE jp.organisation_id = app_private.current_organisation_id()
GROUP BY jp.job_id, jp.job_title;

-- JSON array for interview performance
SELECT coalesce(
    jsonb_agg(
        jsonb_build_object(
            'interview_status', i.interview_status,
            'total_interviews', count(*)::bigint,
            'rated_interviews', count(*) FILTER (WHERE i.rating IS NOT NULL)::bigint,
            'average_rating', round(avg(i.rating), 2),
            'average_duration_minutes', round(avg(i.duration_minutes), 2)
        )
        ORDER BY i.interview_status
    ),
    '[]'::jsonb
) AS interview_performance
FROM candidate_recruitment.interviews i
JOIN candidate_recruitment.job_applications ja
  ON ja.application_id = i.application_id
JOIN candidate_recruitment.job_postings jp
  ON jp.job_id = ja.job_id
WHERE jp.organisation_id = app_private.current_organisation_id();

-- JSON array for recruitment pipeline
SELECT coalesce(
    jsonb_agg(
        jsonb_build_object(
            'stage_id', rs.stage_id,
            'stage_name', rs.stage_name,
            'stage_order', rs.stage_order,
            'total_applications', count(ja.application_id)::bigint,
            'submitted', count(*) FILTER (WHERE ja.application_status = 'submitted')::bigint,
            'under_review', count(*) FILTER (WHERE ja.application_status = 'under_review')::bigint,
            'shortlisted', count(*) FILTER (WHERE ja.application_status = 'shortlisted')::bigint,
            'selected', count(*) FILTER (WHERE ja.application_status = 'selected')::bigint,
            'rejected', count(*) FILTER (WHERE ja.application_status = 'rejected')::bigint
        )
        ORDER BY rs.stage_order
    ),
    '[]'::jsonb
) AS recruitment_pipeline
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
GROUP BY rs.stage_id, rs.stage_name, rs.stage_order;
