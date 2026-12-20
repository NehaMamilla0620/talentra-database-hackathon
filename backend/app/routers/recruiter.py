from fastapi import APIRouter, Depends, Header, HTTPException, Query, status

from app.core.config import Settings, get_settings
from app.core.security import AuthenticatedIdentity, get_current_identity
from app.database.connection import authenticated_connection
from app.schemas.common import ApplicationStatusUpdate

router = APIRouter(prefix="/recruiter", tags=["Recruiter"])
VALID_STATUSES = {"submitted", "under_review", "shortlisted", "rejected", "selected", "withdrawn"}
STAGE_NAMES = {
    "submitted": "Applied",
    "under_review": "Under Review",
    "shortlisted": "Shortlisted",
    "selected": "Selected",
    "rejected": "Rejected",
}


@router.get("/applications")
def list_recruiter_applications(
    identity: AuthenticatedIdentity = Depends(get_current_identity),
    settings: Settings = Depends(get_settings),
    organisation_id: int | None = Header(default=None, alias="X-Organisation-Id"),
    job_id: int | None = Query(default=None),
    application_status: str | None = Query(default=None),
    search: str | None = Query(default=None, max_length=200),
) -> dict:
    try:
        with authenticated_connection(settings, identity, organisation_id) as (connection, _):
            where = ["jp.organisation_id = app_private.current_organisation_id()"]
            params: list = []
            if job_id is not None:
                where.append("ja.job_id = %s")
                params.append(job_id)
            if application_status:
                if application_status not in VALID_STATUSES:
                    raise HTTPException(status_code=422, detail="Invalid application status.")
                where.append("ja.application_status = %s")
                params.append(application_status)
            if search:
                where.append(
                    "(cp.first_name ILIKE %s OR cp.last_name ILIKE %s "
                    "OR cp.email ILIKE %s OR cp.phone ILIKE %s)"
                )
                term = f"%{search}%"
                params.extend([term, term, term, term])
            rows = connection.execute(
                f"""
                SELECT ja.application_id, ja.job_id, ja.application_status, ja.applied_at,
                       ja.updated_at, jp.job_title, jp.department,
                       cp.candidate_id, cp.first_name, cp.last_name, cp.email, cp.phone,
                       cp.professional_summary, cp.linkedin_url, cp.github_url
                FROM candidate_recruitment.job_applications ja
                JOIN candidate_recruitment.job_postings jp ON jp.job_id = ja.job_id
                JOIN candidate_recruitment.candidate_profiles cp ON cp.candidate_id = ja.candidate_id
                WHERE {' AND '.join(where)}
                ORDER BY ja.applied_at DESC
                """,
                params,
            ).fetchall()
            return {"applications": [dict(row) for row in rows]}
    except LookupError as exc:
        raise HTTPException(status_code=401, detail=str(exc)) from exc
    except PermissionError as exc:
        raise HTTPException(status_code=403, detail=str(exc)) from exc


@router.get("/applications/{application_id}")
def get_recruiter_application(
    application_id: int,
    identity: AuthenticatedIdentity = Depends(get_current_identity),
    settings: Settings = Depends(get_settings),
    organisation_id: int | None = Header(default=None, alias="X-Organisation-Id"),
) -> dict:
    try:
        with authenticated_connection(settings, identity, organisation_id) as (connection, _):
            application = connection.execute(
                """
                SELECT ja.application_id, ja.job_id, ja.application_status, ja.applied_at,
                       ja.updated_at, ja.stage_id,
                       jp.job_title, jp.job_description, jp.department, jp.location,
                       cp.candidate_id, cp.first_name, cp.last_name, cp.email, cp.phone,
                       cp.professional_summary, cp.linkedin_url, cp.github_url
                FROM candidate_recruitment.job_applications ja
                JOIN candidate_recruitment.job_postings jp ON jp.job_id = ja.job_id
                JOIN candidate_recruitment.candidate_profiles cp ON cp.candidate_id = ja.candidate_id
                WHERE ja.application_id = %s
                """,
                (application_id,),
            ).fetchone()
            if application is None:
                raise HTTPException(status_code=404, detail="Application not found.")

            education = connection.execute(
                """
                SELECT * FROM candidate_recruitment.candidate_education
                WHERE candidate_id = %s ORDER BY end_date DESC NULLS LAST
                """,
                (application["candidate_id"],),
            ).fetchall()
            experience = connection.execute(
                """
                SELECT * FROM candidate_recruitment.candidate_experience
                WHERE candidate_id = %s ORDER BY start_date DESC NULLS LAST
                """,
                (application["candidate_id"],),
            ).fetchall()
            skills = connection.execute(
                """
                SELECT cs.*, s.skill_name, s.skill_category
                FROM candidate_recruitment.candidate_skills cs
                JOIN candidate_recruitment.skills s ON s.skill_id = cs.skill_id
                WHERE cs.candidate_id = %s
                """,
                (application["candidate_id"],),
            ).fetchall()
            projects = connection.execute(
                """
                SELECT * FROM candidate_recruitment.candidate_projects
                WHERE candidate_id = %s ORDER BY start_date DESC NULLS LAST
                """,
                (application["candidate_id"],),
            ).fetchall()
            resumes = connection.execute(
                """
                SELECT resume_id, file_name, file_type, file_size_bytes,
                       storage_provider, storage_path, is_primary, uploaded_at
                FROM candidate_recruitment.candidate_resumes
                WHERE candidate_id = %s ORDER BY is_primary DESC, uploaded_at DESC
                """,
                (application["candidate_id"],),
            ).fetchall()
            history = connection.execute(
                """
                SELECT history_id, previous_status, new_status, changed_at, remarks
                FROM candidate_recruitment.application_status_history
                WHERE application_id = %s ORDER BY changed_at ASC
                """,
                (application_id,),
            ).fetchall()
            return {
                "application": dict(application),
                "education": [dict(row) for row in education],
                "experience": [dict(row) for row in experience],
                "skills": [dict(row) for row in skills],
                "projects": [dict(row) for row in projects],
                "resumes": [dict(row) for row in resumes],
                "history": [dict(row) for row in history],
            }
    except LookupError as exc:
        raise HTTPException(status_code=401, detail=str(exc)) from exc
    except PermissionError as exc:
        raise HTTPException(status_code=403, detail=str(exc)) from exc


@router.patch("/applications/{application_id}/status")
def update_application_status(
    application_id: int,
    payload: ApplicationStatusUpdate,
    identity: AuthenticatedIdentity = Depends(get_current_identity),
    settings: Settings = Depends(get_settings),
    organisation_id: int | None = Header(default=None, alias="X-Organisation-Id"),
) -> dict:
    if payload.application_status not in VALID_STATUSES:
        raise HTTPException(status_code=422, detail="Invalid application status.")
    if payload.application_status == "withdrawn":
        raise HTTPException(status_code=422, detail="Candidates must withdraw their own applications.")
    try:
        with authenticated_connection(settings, identity, organisation_id) as (connection, user):
            application = connection.execute(
                """
                SELECT ja.application_id, ja.application_status, ja.stage_id
                FROM candidate_recruitment.job_applications ja
                JOIN candidate_recruitment.job_postings jp ON jp.job_id = ja.job_id
                WHERE ja.application_id = %s
                  AND jp.organisation_id = app_private.current_organisation_id()
                """,
                (application_id,),
            ).fetchone()
            if application is None:
                raise HTTPException(status_code=404, detail="Application not found.")

            allowed = {
                "submitted": ["under_review"],
                "under_review": ["shortlisted", "rejected"],
                "shortlisted": ["selected", "rejected"],
            }
            if payload.application_status not in allowed.get(application["application_status"], []):
                raise HTTPException(
                    status_code=409,
                    detail=f"Invalid status transition: {application['application_status']} to {payload.application_status}.",
                )

            stage_name = STAGE_NAMES[payload.application_status]
            stage = connection.execute(
                """
                SELECT stage_id
                FROM candidate_recruitment.recruitment_stages
                WHERE stage_name = %s AND is_active = true
                """,
                (stage_name,),
            ).fetchone()
            if stage is None:
                raise HTTPException(status_code=409, detail=f"Recruitment stage '{stage_name}' is not configured.")

            updated = connection.execute(
                """
                UPDATE candidate_recruitment.job_applications
                SET application_status = %s,
                    stage_id = %s,
                    updated_at = CURRENT_TIMESTAMP,
                    updated_by = %s
                WHERE application_id = %s
                RETURNING application_id, job_id, application_status, applied_at, updated_at
                """,
                (
                    payload.application_status,
                    stage["stage_id"],
                    user["user_id"],
                    application_id,
                ),
            ).fetchone()
            if updated is None:
                raise HTTPException(status_code=404, detail="Application not found.")
            connection.execute(
                """
                INSERT INTO candidate_recruitment.application_status_history
                    (application_id, previous_status, new_status, remarks,
                     created_by, updated_by)
                VALUES (%s, %s, %s, 'Status updated by recruiter', %s, %s)
                """,
                (
                    application_id,
                    application["application_status"],
                    payload.application_status,
                    user["user_id"],
                    user["user_id"],
                ),
            )
            return dict(updated)
    except LookupError as exc:
        raise HTTPException(status_code=401, detail=str(exc)) from exc
    except PermissionError as exc:
        raise HTTPException(status_code=403, detail=str(exc)) from exc
