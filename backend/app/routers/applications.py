import psycopg
from fastapi import APIRouter, Depends, HTTPException, status

from app.core.config import Settings, get_settings
from app.core.security import AuthenticatedIdentity, get_current_identity
from app.database.connection import authenticated_connection
from app.schemas.common import ApplicationCreateRequest

router = APIRouter(prefix="/applications", tags=["Applications"])


@router.post("", status_code=status.HTTP_201_CREATED)
def submit_application(
    payload: ApplicationCreateRequest,
    identity: AuthenticatedIdentity = Depends(get_current_identity),
    settings: Settings = Depends(get_settings),
) -> dict:
    try:
        with authenticated_connection(settings, identity) as (connection, user):
            profile = connection.execute(
                "SELECT candidate_id FROM candidate_recruitment.candidate_profiles WHERE user_id = %s",
                (user["user_id"],),
            ).fetchone()
            if profile is None:
                raise HTTPException(status_code=404, detail="Create a candidate profile before applying.")
            stage = connection.execute(
                """
                SELECT stage_id
                FROM candidate_recruitment.recruitment_stages
                WHERE stage_name = 'Applied' AND is_active = true
                """,
            ).fetchone()
            if stage is None:
                raise HTTPException(status_code=409, detail="The Applied recruitment stage is not configured.")
            try:
                application = connection.execute(
                    """
                    INSERT INTO candidate_recruitment.job_applications
                        (candidate_id, job_id, stage_id, application_status, created_by, updated_by)
                    VALUES (%s, %s, %s, 'submitted', %s, %s)
                    RETURNING application_id, candidate_id, job_id, stage_id,
                              application_status, applied_at, updated_at
                    """,
                    (
                        profile["candidate_id"],
                        payload.job_id,
                        stage["stage_id"],
                        user["user_id"],
                        user["user_id"],
                    ),
                ).fetchone()
                connection.execute(
                    """
                    INSERT INTO candidate_recruitment.application_status_history
                        (application_id, previous_status, new_status, remarks, created_by, updated_by)
                    VALUES (%s, NULL, 'submitted', 'Application submitted', %s, %s)
                    """,
                    (application["application_id"], user["user_id"], user["user_id"]),
                )
            except psycopg.errors.UniqueViolation as exc:
                raise HTTPException(status_code=409, detail="You have already applied for this job.") from exc
            return dict(application)
    except LookupError as exc:
        raise HTTPException(status_code=401, detail=str(exc)) from exc


@router.get("/me")
def list_my_applications(
    identity: AuthenticatedIdentity = Depends(get_current_identity),
    settings: Settings = Depends(get_settings),
) -> dict:
    try:
        with authenticated_connection(settings, identity) as (connection, user):
            rows = connection.execute(
                """
                SELECT ja.application_id, ja.job_id, ja.application_status,
                       ja.applied_at, ja.updated_at,
                       jp.job_title, jp.department, jp.location,
                       o.name AS organisation_name,
                       cp.first_name, cp.last_name, cp.email
                FROM candidate_recruitment.job_applications ja
                JOIN candidate_recruitment.job_postings jp ON jp.job_id = ja.job_id
                JOIN public.organisations o ON o.organisation_id = jp.organisation_id
                JOIN candidate_recruitment.candidate_profiles cp ON cp.candidate_id = ja.candidate_id
                WHERE cp.user_id = %s
                ORDER BY ja.applied_at DESC
                """,
                (user["user_id"],),
            ).fetchall()
            return {"applications": [dict(row) for row in rows]}
    except LookupError as exc:
        raise HTTPException(status_code=401, detail=str(exc)) from exc
