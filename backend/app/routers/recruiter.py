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

@router.post("/demo/pipeline-distribution")
def update_demo_pipeline_distribution(
    identity: AuthenticatedIdentity = Depends(get_current_identity),
    settings: Settings = Depends(get_settings),
    organisation_id: int | None = Header(default=None, alias="X-Organisation-Id"),
) -> dict:
    DEMO_ORG_ID = 501
    EXPECTED_TOTAL = 30000

    if organisation_id != DEMO_ORG_ID:
        raise HTTPException(
            status_code=403,
            detail="This operation is restricted to demo organisation 501."
        )

    try:
        with authenticated_connection(
            settings, identity, organisation_id
        ) as (connection, user):

            # Verify the demo organisation.
            org = connection.execute(
                """
                SELECT organisation_id
                FROM public.organisations
                WHERE organisation_id = 501
                  AND name = 'Talentra Demo Recruitment'
                  AND org_type = 'employer'
                  AND verification_status = 'verified'
                  AND status = 'active'
                """
            ).fetchone()

            if org is None:
                raise HTTPException(
                    status_code=403,
                    detail="Verified demo organisation not found."
                )

            # Verify all 30,000 applications are untouched demo records.
            validation = connection.execute(
                """
                SELECT
                    COUNT(*) AS total,
                    COUNT(*) FILTER (
                        WHERE ja.application_status = 'submitted'
                          AND rs.stage_name = 'Applied'
                          AND cp.user_id IS NULL
                          AND cp.email LIKE 'demo20261221.%@talentra.test'
                    ) AS eligible
                FROM candidate_recruitment.job_applications ja
                JOIN candidate_recruitment.job_postings jp
                  ON jp.job_id = ja.job_id
                JOIN candidate_recruitment.candidate_profiles cp
                  ON cp.candidate_id = ja.candidate_id
                JOIN candidate_recruitment.recruitment_stages rs
                  ON rs.stage_id = ja.stage_id
                WHERE jp.organisation_id = 501
                """
            ).fetchone()

            if (
                validation["total"] != EXPECTED_TOTAL
                or validation["eligible"] != EXPECTED_TOTAL
            ):
                raise HTTPException(
                    status_code=409,
                    detail={
                        "message": "Demo data validation failed. No update performed.",
                        "total": validation["total"],
                        "eligible": validation["eligible"]
                    }
                )

            # Load active recruitment stages.
            stages = connection.execute(
                """
                SELECT stage_name, stage_id
                FROM candidate_recruitment.recruitment_stages
                WHERE is_active = TRUE
                  AND stage_name IN (
                      'Applied',
                      'Under Review',
                      'Shortlisted',
                      'Selected',
                      'Rejected'
                  )
                """
            ).fetchall()

            stage_ids = {
                row["stage_name"]: row["stage_id"]
                for row in stages
            }

            required_stages = {
                "Applied",
                "Under Review",
                "Shortlisted",
                "Selected",
                "Rejected"
            }

            if not required_stages.issubset(stage_ids):
                raise HTTPException(
                    status_code=409,
                    detail="One or more required recruitment stages are missing."
                )

            # Move a controlled number of applications and create
            # one matching history record for every transition.
            def move_batch(
                previous_status: str,
                previous_stage: str,
                new_status: str,
                new_stage: str,
                batch_size: int
            ) -> int:

                cursor = connection.execute(
                    """
                    WITH targets AS MATERIALIZED (
                        SELECT
                            ja.application_id,
                            ja.application_status AS previous_status
                        FROM candidate_recruitment.job_applications ja
                        JOIN candidate_recruitment.job_postings jp
                          ON jp.job_id = ja.job_id
                        WHERE jp.organisation_id = 501
                          AND ja.application_status = %s
                          AND ja.stage_id = %s
                        ORDER BY ja.application_id
                        LIMIT %s
                        FOR UPDATE OF ja
                    ),
                    updated AS (
                        UPDATE candidate_recruitment.job_applications ja
                        SET application_status = %s,
                            stage_id = %s,
                            updated_at = CURRENT_TIMESTAMP,
                            updated_by = %s
                        FROM targets t
                        WHERE ja.application_id = t.application_id
                        RETURNING
                            ja.application_id,
                            t.previous_status,
                            ja.application_status AS new_status
                    )
                    INSERT INTO candidate_recruitment.application_status_history
                        (
                            application_id,
                            previous_status,
                            new_status,
                            remarks,
                            created_by,
                            updated_by
                        )
                    SELECT
                        application_id,
                        previous_status,
                        new_status,
                        'Controlled demo pipeline distribution',
                        %s,
                        %s
                    FROM updated
                    """,
                    (
                        previous_status,
                        stage_ids[previous_stage],
                        batch_size,
                        new_status,
                        stage_ids[new_stage],
                        user["user_id"],
                        user["user_id"],
                        user["user_id"]
                    )
                )

                if cursor.rowcount != batch_size:
                    raise HTTPException(
                        status_code=409,
                        detail=(
                            f"Expected {batch_size} transitions from "
                            f"{previous_status} to {new_status}, "
                            f"but updated {cursor.rowcount}."
                        )
                    )

                return cursor.rowcount

            # Valid transitions only.
            updated_counts = {}

            updated_counts["under_review"] = move_batch(
                "submitted", "Applied",
                "under_review", "Under Review",
                18000
            )

            updated_counts["shortlisted"] = move_batch(
                "under_review", "Under Review",
                "shortlisted", "Shortlisted",
                7000
            )

            updated_counts["selected"] = move_batch(
                "shortlisted", "Shortlisted",
                "selected", "Selected",
                2000
            )

            updated_counts["rejected"] = move_batch(
                "under_review", "Under Review",
                "rejected", "Rejected",
                3000
            )

            # Verify final status counts.
            final_rows = connection.execute(
                """
                SELECT
                    ja.application_status,
                    COUNT(*) AS total
                FROM candidate_recruitment.job_applications ja
                JOIN candidate_recruitment.job_postings jp
                  ON jp.job_id = ja.job_id
                WHERE jp.organisation_id = 501
                GROUP BY ja.application_status
                """
            ).fetchall()

            final_counts = {
                row["application_status"]: row["total"]
                for row in final_rows
            }

            expected = {
                "submitted": 12000,
                "under_review": 8000,
                "shortlisted": 5000,
                "selected": 2000,
                "rejected": 3000
            }

            if final_counts != expected:
                raise HTTPException(
                    status_code=409,
                    detail={
                        "message": "Final status validation failed.",
                        "actual": final_counts,
                        "expected": expected
                    }
                )

            return {
                "success": True,
                "organisation_id": 501,
                "total_applications": sum(final_counts.values()),
                "updated_transitions": updated_counts,
                "final_status_counts": final_counts,
                "message": "Demo recruitment pipeline updated successfully."
            }

    except LookupError as exc:
        raise HTTPException(status_code=401, detail=str(exc)) from exc
    except PermissionError as exc:
        raise HTTPException(status_code=403, detail=str(exc)) from exc
