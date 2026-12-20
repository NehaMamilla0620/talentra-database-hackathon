from fastapi import APIRouter, Depends, HTTPException, Query, status

from app.core.config import Settings, get_settings
from app.core.security import AuthenticatedIdentity, get_current_identity
from app.database.connection import authenticated_connection

router = APIRouter(prefix="/jobs", tags=["Jobs"])


def _job_row(row: dict) -> dict:
    return {
        "job_id": row["job_id"],
        "job_title": row["job_title"],
        "job_description": row["job_description"],
        "department": row["department"],
        "employment_type": row["employment_type"],
        "work_mode": row["work_mode"],
        "location": row["location"],
        "minimum_salary": float(row["minimum_salary"]) if row["minimum_salary"] is not None else None,
        "maximum_salary": float(row["maximum_salary"]) if row["maximum_salary"] is not None else None,
        "openings": row["openings"],
        "posted_at": row["posted_at"],
        "closing_date": row["closing_date"],
        "organisation_id": row["organisation_id"],
        "company": row["organisation_name"],
    }


@router.get("")
def list_jobs(
    identity: AuthenticatedIdentity = Depends(get_current_identity),
    settings: Settings = Depends(get_settings),
    search: str | None = Query(default=None, max_length=200),
    work_mode: str | None = Query(default=None, pattern="^(onsite|remote|hybrid)$"),
    limit: int = Query(default=50, ge=1, le=200),
    offset: int = Query(default=0, ge=0),
) -> dict:
    try:
        with authenticated_connection(settings, identity) as (connection, _):
            where = ["jp.job_status = 'published'"]
            params: list = []
            if search:
                where.append(
                    "(jp.job_title ILIKE %s OR jp.department ILIKE %s "
                    "OR jp.location ILIKE %s OR jp.job_description ILIKE %s "
                    "OR o.name ILIKE %s)"
                )
                term = f"%{search}%"
                params.extend([term, term, term, term, term])
            if work_mode:
                where.append("jp.work_mode = %s")
                params.append(work_mode)
            params.extend([limit, offset])
            rows = connection.execute(
                f"""
                SELECT jp.*, o.name AS organisation_name
                FROM candidate_recruitment.job_postings jp
                JOIN public.organisations o ON o.organisation_id = jp.organisation_id
                WHERE {' AND '.join(where)}
                ORDER BY jp.posted_at DESC NULLS LAST, jp.job_id DESC
                LIMIT %s OFFSET %s
                """,
                params,
            ).fetchall()
            return {"jobs": [_job_row(row) for row in rows]}
    except LookupError as exc:
        raise HTTPException(status_code=status.HTTP_401_UNAUTHORIZED, detail=str(exc)) from exc


@router.get("/{job_id}")
def get_job(
    job_id: int,
    identity: AuthenticatedIdentity = Depends(get_current_identity),
    settings: Settings = Depends(get_settings),
) -> dict:
    try:
        with authenticated_connection(settings, identity) as (connection, _):
            row = connection.execute(
                """
                SELECT jp.*, o.name AS organisation_name
                FROM candidate_recruitment.job_postings jp
                JOIN public.organisations o ON o.organisation_id = jp.organisation_id
                WHERE jp.job_id = %s AND jp.job_status = 'published'
                """,
                (job_id,),
            ).fetchone()
            if row is None:
                raise HTTPException(status_code=404, detail="Published job not found.")
            return _job_row(row)
    except LookupError as exc:
        raise HTTPException(status_code=status.HTTP_401_UNAUTHORIZED, detail=str(exc)) from exc
