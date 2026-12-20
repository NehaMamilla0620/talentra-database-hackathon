# Recruitment KPI Definitions

All recruitment definitions below use
`candidate_recruitment.job_applications.application_status`. The status values
are enforced by a CHECK constraint and have exactly these values:

- `submitted`
- `under_review`
- `shortlisted`
- `selected`
- `rejected`
- `withdrawn`

## Definitions

| KPI | Definition | SQL condition |
|---|---|---|
| Total applications | Count of application rows in the current organisation | `count(*)` after joining to the organisation's job postings |
| Submitted | Applications in the initial submitted status | `application_status = 'submitted'` |
| Under review | Applications currently marked for review | `application_status = 'under_review'` |
| Shortlisted | Applications marked shortlisted | `application_status = 'shortlisted'` |
| Selected | Applications selected for hire | `application_status = 'selected'` |
| Rejected | Applications rejected | `application_status = 'rejected'` |
| Withdrawn | Applications withdrawn by a candidate | `application_status = 'withdrawn'` |
| Applications by job | Application count for each job in the current organisation | Left join jobs to applications |
| Applications by organisation | Application count for the current organisation | Explicit `organisation_id = app_private.current_organisation_id()` |
| Interview performance | Interviews grouped by interview status | Count, rated count, average rating, and average duration |
| Recruitment pipeline | Active recruitment stages with application counts | Left join active stages to applications |

## Rating and duration

- Interview ratings use `candidate_recruitment.interviews.rating`, constrained
  between 0 and 10.
- Interview duration uses `candidate_recruitment.interviews.duration_minutes`,
  with a check that positive values are required when supplied.
- `avg(rating)` excludes NULL ratings.
- `avg(duration_minutes)` excludes NULL durations.
- Ratings and durations are rounded to two decimal places.

## Status corrections

The existing view `analytics.v_kpi_recruitment` reports `accepted_applications`
but its filter checks `selected`. It is semantically misleading. The selected
candidate KPI uses `selected` directly.

The existing `analytics.v_job_application_summary` checks `accepted` and
`pending`, neither of which is an allowed application status. The dashboard
queries use the actual status set above.

The existing `analytics.v_recruitment_pipeline` checks `accepted`, which is
not an allowed status. The candidate pipeline view has no status counts but is
useful for stage totals.
