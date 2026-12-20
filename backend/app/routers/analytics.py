from fastapi import APIRouter, Depends, Header, HTTPException

from app.core.config import Settings, get_settings
from app.core.security import AuthenticatedIdentity, get_current_identity
from app.database.connection import authenticated_connection

router = APIRouter(prefix="/analytics", tags=["Analytics"])


@router.get("/recruitment")
def get_recruitment_analytics(
    identity: AuthenticatedIdentity = Depends(get_current_identity),
    settings: Settings = Depends(get_settings),
    organisation_id: int | None = Header(default=None, alias="X-Organisation-Id"),
) -> dict:
    try:
        with authenticated_connection(settings, identity, organisation_id) as (connection, _):
            dashboard = connection.execute(
                """
                SELECT
                    count(DISTINCT ja.candidate_id)::bigint AS total_candidates,
                    count(DISTINCT jp.job_id)::bigint AS total_jobs,
                    count(ja.application_id)::bigint AS total_applications,
                    count(*) FILTER (WHERE ja.application_status = 'submitted')::bigint AS submitted,
                    count(*) FILTER (WHERE ja.application_status = 'under_review')::bigint AS under_review,
                    count(*) FILTER (WHERE ja.application_status = 'shortlisted')::bigint AS shortlisted,
                    count(*) FILTER (WHERE ja.application_status = 'selected')::bigint AS selected,
                    count(*) FILTER (WHERE ja.application_status = 'rejected')::bigint AS rejected,
                    count(*) FILTER (WHERE ja.application_status = 'withdrawn')::bigint AS withdrawn
                FROM candidate_recruitment.job_postings jp
                LEFT JOIN candidate_recruitment.job_applications ja
                  ON ja.job_id = jp.job_id
                WHERE jp.organisation_id = app_private.current_organisation_id()
                """,
            ).fetchone()
            by_job = connection.execute(
                """
                SELECT jp.job_id, jp.job_title,
                       count(ja.application_id)::bigint AS total_applications,
                       count(*) FILTER (WHERE ja.application_status = 'submitted')::bigint AS submitted,
                       count(*) FILTER (WHERE ja.application_status = 'under_review')::bigint AS under_review,
                       count(*) FILTER (WHERE ja.application_status = 'shortlisted')::bigint AS shortlisted,
                       count(*) FILTER (WHERE ja.application_status = 'selected')::bigint AS selected,
                       count(*) FILTER (WHERE ja.application_status = 'rejected')::bigint AS rejected
                FROM candidate_recruitment.job_postings jp
                LEFT JOIN candidate_recruitment.job_applications ja ON ja.job_id = jp.job_id
                WHERE jp.organisation_id = app_private.current_organisation_id()
                GROUP BY jp.job_id, jp.job_title
                ORDER BY total_applications DESC, jp.job_title
                """,
            ).fetchall()
            pipeline = connection.execute(
                """
                SELECT rs.stage_id, rs.stage_name, rs.stage_order,
                       count(ja.application_id)::bigint AS total_applications,
                       count(*) FILTER (WHERE ja.application_status = 'submitted')::bigint AS submitted,
                       count(*) FILTER (WHERE ja.application_status = 'under_review')::bigint AS under_review,
                       count(*) FILTER (WHERE ja.application_status = 'shortlisted')::bigint AS shortlisted,
                       count(*) FILTER (WHERE ja.application_status = 'selected')::bigint AS selected,
                       count(*) FILTER (WHERE ja.application_status = 'rejected')::bigint AS rejected
                FROM candidate_recruitment.recruitment_stages rs
                LEFT JOIN candidate_recruitment.job_applications ja
                  ON ja.stage_id = rs.stage_id
                 AND EXISTS (
                     SELECT 1 FROM candidate_recruitment.job_postings jp
                     WHERE jp.job_id = ja.job_id
                       AND jp.organisation_id = app_private.current_organisation_id()
                 )
                WHERE rs.is_active = true
                GROUP BY rs.stage_id, rs.stage_name, rs.stage_order
                ORDER BY rs.stage_order
                """,
            ).fetchall()
            trend = connection.execute(
                """
                SELECT to_char(date_trunc('month', ja.applied_at), 'Mon') AS month,
                       count(*)::bigint AS applications
                FROM candidate_recruitment.job_applications ja
                JOIN candidate_recruitment.job_postings jp ON jp.job_id = ja.job_id
                WHERE jp.organisation_id = app_private.current_organisation_id()
                GROUP BY date_trunc('month', ja.applied_at)
                ORDER BY date_trunc('month', ja.applied_at)
                """,
            ).fetchall()
            data = dict(dashboard)
            data["shortlisted_candidates"] = data["shortlisted"]
            data["selected_candidates"] = data["selected"]
            data["rejected_applications"] = data["rejected"]
            data["submitted_applications"] = data["submitted"]
            return {
                "dashboard": data,
                "applications_by_job": [dict(row) for row in by_job],
                "recruitment_pipeline": [dict(row) for row in pipeline],
                "recruitment_trend": [dict(row) for row in trend],
            }
    except LookupError as exc:
        raise HTTPException(status_code=401, detail=str(exc)) from exc
    except PermissionError as exc:
        raise HTTPException(status_code=403, detail=str(exc)) from exc
