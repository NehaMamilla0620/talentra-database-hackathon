# Talentra Analytics Documentation

## Export audited

The audit is based on `database/talentra_db1.sql.sql`, dumped from PostgreSQL
17.12. It contains the complete schema definitions but no `COPY` data rows.
Runtime values and `EXPLAIN ANALYZE` results therefore cannot be verified
without a database instance.

## Analytics schema

The export contains:

- 10 dimension tables:
  `dim_candidate`, `dim_currency`, `dim_date`, `dim_freelancer`, `dim_gig`,
  `dim_job`, `dim_location`, `dim_organisation`, `dim_subscription_plan`,
  `dim_user`
- 10 fact tables:
  `fact_application_status_history`, `fact_applications`,
  `fact_financial_transactions`, `fact_freelancer_payouts`,
  `fact_gig_contracts`, `fact_gig_milestones`, `fact_gig_proposals`,
  `fact_interviews`, `fact_payments`, `fact_subscriptions`
- 21 analytics views, including recruitment and KPI views

## Recruitment facts and dimensions

- `analytics.fact_applications.application_id` is the application grain.
- `candidate_key` joins `analytics.dim_candidate`.
- `job_key` joins `analytics.dim_job`.
- `applied_date_key` joins `analytics.dim_date.date_key`.
- `stage_id` identifies the recruitment stage.
- `analytics.fact_interviews.application_id` links interview facts to applications.
- `analytics.dim_job.organisation_key` links jobs to organisations.

The source-of-truth recruitment tables are in
`candidate_recruitment`: `job_applications`, `job_postings`,
`recruitment_stages`, `application_status_history`, and `interviews`.

## Recruitment view audit

| View | Exported behavior | Assessment |
|---|---|---|
| `analytics.v_kpi_recruitment` | Total, unique candidates, jobs, and selected/rejected filters | Selected status is correct, but `accepted_applications` is a misleading alias |
| `analytics.v_job_application_summary` | Job-level counts | Broken status filters for `accepted` and `pending`; actual statuses are listed in KPI_Definitions |
| `analytics.v_recruitment_pipeline` | Stage totals plus accepted/rejected | `accepted` is not a valid application status |
| `analytics.v_interview_performance` | Interview status, count, rating, duration | Calculation is structurally valid |
| `candidate_recruitment.v_recruitment_pipeline` | Stage totals | Useful and structurally valid |
| `candidate_recruitment.v_application_tracking` | Application, candidate, job, stage, history and interview counts | Valid, but exposes candidate PII and must remain RLS protected |
| `candidate_recruitment.v_interview_schedule` | Interview and candidate/job details | Valid, but sensitive meeting/candidate data; RLS protected |

All 21 exported analytics views declare `WITH (security_invoker='true')`.

## Security and tenant isolation

The export grants `talentra_app`:

- `USAGE` on `analytics`
- `SELECT` on analytics views
- no direct `SELECT` on analytics fact/dimension tables

With `security_invoker=true`, this grants the role access to view metadata but
does not grant access to underlying analytics rows. Do not grant unrestricted
table SELECT to `talentra_app`.

Recruitment source tables have RLS enabled and policies scoped by candidate or
organisation. The dashboard SQL also explicitly adds
`jp.organisation_id = app_private.current_organisation_id()` to prevent cross-
tenant result leakage. FastAPI must set both `app.user_id` and
`app.organisation_id` transaction-local GUC values before analytics queries.

The analytics fact tables and dimension tables do not show RLS policies or
organisation columns in the export. They should not be queried directly by
untrusted application sessions until tenant-safe ETL and analytics access are
designed. The export's existing view grants alone do not prove tenant isolation.

## FastAPI integration

- Execute dashboard and recruitment SQL through a connection running as
  `talentra_app`.
- Set `app.user_id` and `app.organisation_id` transaction-locally.
- Use one transaction for context setup and all dashboard queries.
- Do not expose raw candidate PII columns in recruitment aggregate endpoints.
- Map PostgreSQL `bigint` counts to JSON integer-compatible values.
- Numeric averages are PostgreSQL `numeric`; serialize with FastAPI decimal
  handling or as formatted strings only when explicitly required.

## Index audit

Existing recruitment indexes include:

- `idx_job_applications_candidate`
- `idx_job_applications_job`
- `idx_job_applications_status`
- `idx_job_postings_organisation`
- `idx_application_history_application`
- `idx_interviews_scheduled`
- `idx_interviews_application_id` is present in the analytics fact table

Relevant source indexes include application status and job/organisation keys,
but there is no composite status/job or organisation/status index in the
export. No index change is recommended for the live demo until
`EXPLAIN ANALYZE` shows a justified sequential-scan cost on a realistic row
count.

## Missing runtime information

The export does not contain:

- analytics table rows or candidate/job/application data
- live `EXPLAIN ANALYZE` plans
- live catalog state of an active database
- analytics ETL procedures or refresh scheduling
- RLS policies on analytics fact/dimension tables

These items must be validated against the live Supabase database before
production release.
