from fastapi import APIRouter, Depends, HTTPException, status

from app.core.config import Settings, get_settings
from app.core.security import AuthenticatedIdentity, get_current_identity
from app.database.connection import authenticated_connection
from app.schemas.common import CandidateProfileUpdate, ProvisionalPayload

router = APIRouter(prefix="/candidates", tags=["Candidates"])


@router.get("/me")
def get_my_candidate_profile(
    identity: AuthenticatedIdentity = Depends(get_current_identity),
    settings: Settings = Depends(get_settings),
) -> dict:
    try:
        with authenticated_connection(settings, identity) as (connection, user):
            profile = connection.execute(
                """
                SELECT candidate_id, first_name, last_name, email, phone, date_of_birth,
                       professional_summary, linkedin_url, github_url, user_id,
                       created_at, updated_at
                FROM candidate_recruitment.candidate_profiles
                WHERE user_id = %s
                """,
                (user["user_id"],),
            ).fetchone()
            if profile is None:
                raise HTTPException(status_code=404, detail="Candidate profile not found.")
            return dict(profile)
    except LookupError as exc:
        raise HTTPException(status_code=401, detail=str(exc)) from exc


@router.put("/me")
def update_my_candidate_profile(
    payload: CandidateProfileUpdate,
    identity: AuthenticatedIdentity = Depends(get_current_identity),
    settings: Settings = Depends(get_settings),
) -> dict:
    try:
        with authenticated_connection(settings, identity) as (connection, user):
            profile = connection.execute(
                """
                UPDATE candidate_recruitment.candidate_profiles
                SET first_name = %s,
                    last_name = %s,
                    phone = %s,
                    date_of_birth = CAST(NULLIF(%s, '') AS date),
                    professional_summary = %s,
                    linkedin_url = %s,
                    github_url = %s,
                    updated_at = CURRENT_TIMESTAMP,
                    updated_by = %s
                WHERE user_id = %s
                RETURNING candidate_id, first_name, last_name, email, phone, date_of_birth,
                          professional_summary, linkedin_url, github_url, user_id,
                          created_at, updated_at
                """,
                (
                    payload.first_name,
                    payload.last_name,
                    payload.phone,
                    payload.date_of_birth,
                    payload.professional_summary,
                    payload.linkedin_url,
                    payload.github_url,
                    user["user_id"],
                    user["user_id"],
                ),
            ).fetchone()
            if profile is None:
                raise HTTPException(status_code=404, detail="Candidate profile not found.")
            return dict(profile)
    except LookupError as exc:
        raise HTTPException(status_code=401, detail=str(exc)) from exc


@router.get("/me/education")
def list_education(identity: AuthenticatedIdentity = Depends(get_current_identity), settings: Settings = Depends(get_settings)) -> dict:
    with authenticated_connection(settings, identity) as (connection, user):
        profile = connection.execute("SELECT candidate_id FROM candidate_recruitment.candidate_profiles WHERE user_id = %s", (user["user_id"],)).fetchone()
        if profile is None:
            raise HTTPException(status_code=404, detail="Candidate profile not found.")
        rows = connection.execute("SELECT * FROM candidate_recruitment.candidate_education WHERE candidate_id = %s ORDER BY end_date DESC NULLS LAST", (profile["candidate_id"],)).fetchall()
        return {"education": [dict(row) for row in rows]}


@router.post("/me/education", status_code=status.HTTP_201_CREATED)
def add_education(payload: ProvisionalPayload, identity: AuthenticatedIdentity = Depends(get_current_identity), settings: Settings = Depends(get_settings)) -> dict:
    data = payload.model_dump()
    with authenticated_connection(settings, identity) as (connection, user):
        profile = connection.execute("SELECT candidate_id FROM candidate_recruitment.candidate_profiles WHERE user_id = %s", (user["user_id"],)).fetchone()
        if profile is None:
            raise HTTPException(status_code=404, detail="Candidate profile not found.")
        row = connection.execute(
            """INSERT INTO candidate_recruitment.candidate_education
               (candidate_id, institution_name, degree, specialization, start_date, end_date, grade, created_by, updated_by)
               VALUES (%s,%s,%s,%s,NULLIF(%s,'')::date,NULLIF(%s,'')::date,%s,%s,%s)
               RETURNING *""",
            (profile["candidate_id"], data["institution_name"], data["degree"], data.get("specialization"), data.get("start_date"), data.get("end_date"), data.get("grade"), user["user_id"], user["user_id"]),
        ).fetchone()
        return dict(row)


@router.get("/me/experience")
def list_experience(identity: AuthenticatedIdentity = Depends(get_current_identity), settings: Settings = Depends(get_settings)) -> dict:
    with authenticated_connection(settings, identity) as (connection, user):
        profile = connection.execute("SELECT candidate_id FROM candidate_recruitment.candidate_profiles WHERE user_id = %s", (user["user_id"],)).fetchone()
        if profile is None:
            raise HTTPException(status_code=404, detail="Candidate profile not found.")
        rows = connection.execute("SELECT * FROM candidate_recruitment.candidate_experience WHERE candidate_id = %s ORDER BY start_date DESC NULLS LAST", (profile["candidate_id"],)).fetchall()
        return {"experience": [dict(row) for row in rows]}


@router.post("/me/experience", status_code=status.HTTP_201_CREATED)
def add_experience(payload: ProvisionalPayload, identity: AuthenticatedIdentity = Depends(get_current_identity), settings: Settings = Depends(get_settings)) -> dict:
    data = payload.model_dump()
    with authenticated_connection(settings, identity) as (connection, user):
        profile = connection.execute("SELECT candidate_id FROM candidate_recruitment.candidate_profiles WHERE user_id = %s", (user["user_id"],)).fetchone()
        if profile is None:
            raise HTTPException(status_code=404, detail="Candidate profile not found.")
        row = connection.execute(
            """INSERT INTO candidate_recruitment.candidate_experience
               (candidate_id, company_name, job_title, employment_type, start_date, end_date, is_current, description, created_by, updated_by)
               VALUES (%s,%s,%s,%s,NULLIF(%s,'')::date,NULLIF(%s,'')::date,%s,%s,%s,%s)
               RETURNING *""",
            (profile["candidate_id"], data["company_name"], data["job_title"], data.get("employment_type"), data.get("start_date"), data.get("end_date"), data.get("is_current", False), data.get("description"), user["user_id"], user["user_id"]),
        ).fetchone()
        return dict(row)


@router.get("/me/projects")
def list_projects(identity: AuthenticatedIdentity = Depends(get_current_identity), settings: Settings = Depends(get_settings)) -> dict:
    with authenticated_connection(settings, identity) as (connection, user):
        profile = connection.execute("SELECT candidate_id FROM candidate_recruitment.candidate_profiles WHERE user_id = %s", (user["user_id"],)).fetchone()
        if profile is None:
            raise HTTPException(status_code=404, detail="Candidate profile not found.")
        rows = connection.execute("SELECT * FROM candidate_recruitment.candidate_projects WHERE candidate_id = %s ORDER BY start_date DESC NULLS LAST", (profile["candidate_id"],)).fetchall()
        return {"projects": [dict(row) for row in rows]}


@router.post("/me/projects", status_code=status.HTTP_201_CREATED)
def add_project(payload: ProvisionalPayload, identity: AuthenticatedIdentity = Depends(get_current_identity), settings: Settings = Depends(get_settings)) -> dict:
    data = payload.model_dump()
    with authenticated_connection(settings, identity) as (connection, user):
        profile = connection.execute("SELECT candidate_id FROM candidate_recruitment.candidate_profiles WHERE user_id = %s", (user["user_id"],)).fetchone()
        if profile is None:
            raise HTTPException(status_code=404, detail="Candidate profile not found.")
        row = connection.execute(
            """INSERT INTO candidate_recruitment.candidate_projects
               (candidate_id, project_title, project_description, technologies_used, project_url, start_date, end_date, created_by, updated_by)
               VALUES (%s,%s,%s,%s,%s,NULLIF(%s,'')::date,NULLIF(%s,'')::date,%s,%s)
               RETURNING *""",
            (profile["candidate_id"], data["project_title"], data.get("project_description"), data.get("technologies_used"), data.get("project_url"), data.get("start_date"), data.get("end_date"), user["user_id"], user["user_id"]),
        ).fetchone()
        return dict(row)


@router.get("/me/skills")
def list_skills(identity: AuthenticatedIdentity = Depends(get_current_identity), settings: Settings = Depends(get_settings)) -> dict:
    with authenticated_connection(settings, identity) as (connection, user):
        profile = connection.execute("SELECT candidate_id FROM candidate_recruitment.candidate_profiles WHERE user_id = %s", (user["user_id"],)).fetchone()
        if profile is None:
            raise HTTPException(status_code=404, detail="Candidate profile not found.")
        rows = connection.execute(
            """SELECT cs.*, s.skill_name, s.skill_category
               FROM candidate_recruitment.candidate_skills cs
               JOIN candidate_recruitment.skills s ON s.skill_id = cs.skill_id
               WHERE cs.candidate_id = %s""",
            (profile["candidate_id"],),
        ).fetchall()
        return {"skills": [dict(row) for row in rows]}


@router.post("/me/skills", status_code=status.HTTP_201_CREATED)
def add_skill(payload: ProvisionalPayload, identity: AuthenticatedIdentity = Depends(get_current_identity), settings: Settings = Depends(get_settings)) -> dict:
    data = payload.model_dump()
    with authenticated_connection(settings, identity) as (connection, user):
        profile = connection.execute("SELECT candidate_id FROM candidate_recruitment.candidate_profiles WHERE user_id = %s", (user["user_id"],)).fetchone()
        if profile is None:
            raise HTTPException(status_code=404, detail="Candidate profile not found.")
        row = connection.execute(
            """INSERT INTO candidate_recruitment.candidate_skills
               (candidate_id, skill_id, proficiency_level, years_of_experience, created_by, updated_by)
               VALUES (%s,%s,%s,%s,%s,%s)
               RETURNING *""",
            (profile["candidate_id"], data["skill_id"], data.get("proficiency_level"), data.get("years_of_experience"), user["user_id"], user["user_id"]),
        ).fetchone()
        return dict(row)


@router.delete("/me/education/{education_id}", status_code=status.HTTP_204_NO_CONTENT)
def delete_education(education_id: int, identity: AuthenticatedIdentity = Depends(get_current_identity), settings: Settings = Depends(get_settings)) -> None:
    with authenticated_connection(settings, identity) as (connection, user):
        profile = connection.execute("SELECT candidate_id FROM candidate_recruitment.candidate_profiles WHERE user_id = %s", (user["user_id"],)).fetchone()
        if profile is None:
            raise HTTPException(status_code=404, detail="Candidate profile not found.")
        deleted = connection.execute(
            "DELETE FROM candidate_recruitment.candidate_education WHERE education_id = %s AND candidate_id = %s RETURNING education_id",
            (education_id, profile["candidate_id"]),
        ).fetchone()
        if deleted is None:
            raise HTTPException(status_code=404, detail="Education record not found.")


@router.delete("/me/experience/{experience_id}", status_code=status.HTTP_204_NO_CONTENT)
def delete_experience(experience_id: int, identity: AuthenticatedIdentity = Depends(get_current_identity), settings: Settings = Depends(get_settings)) -> None:
    with authenticated_connection(settings, identity) as (connection, user):
        profile = connection.execute("SELECT candidate_id FROM candidate_recruitment.candidate_profiles WHERE user_id = %s", (user["user_id"],)).fetchone()
        if profile is None:
            raise HTTPException(status_code=404, detail="Candidate profile not found.")
        deleted = connection.execute(
            "DELETE FROM candidate_recruitment.candidate_experience WHERE experience_id = %s AND candidate_id = %s RETURNING experience_id",
            (experience_id, profile["candidate_id"]),
        ).fetchone()
        if deleted is None:
            raise HTTPException(status_code=404, detail="Experience record not found.")


@router.delete("/me/projects/{project_id}", status_code=status.HTTP_204_NO_CONTENT)
def delete_project(project_id: int, identity: AuthenticatedIdentity = Depends(get_current_identity), settings: Settings = Depends(get_settings)) -> None:
    with authenticated_connection(settings, identity) as (connection, user):
        profile = connection.execute("SELECT candidate_id FROM candidate_recruitment.candidate_profiles WHERE user_id = %s", (user["user_id"],)).fetchone()
        if profile is None:
            raise HTTPException(status_code=404, detail="Candidate profile not found.")
        deleted = connection.execute(
            "DELETE FROM candidate_recruitment.candidate_projects WHERE project_id = %s AND candidate_id = %s RETURNING project_id",
            (project_id, profile["candidate_id"]),
        ).fetchone()
        if deleted is None:
            raise HTTPException(status_code=404, detail="Project record not found.")


@router.delete("/me/skills/{candidate_skill_id}", status_code=status.HTTP_204_NO_CONTENT)
def delete_skill(candidate_skill_id: int, identity: AuthenticatedIdentity = Depends(get_current_identity), settings: Settings = Depends(get_settings)) -> None:
    with authenticated_connection(settings, identity) as (connection, user):
        profile = connection.execute("SELECT candidate_id FROM candidate_recruitment.candidate_profiles WHERE user_id = %s", (user["user_id"],)).fetchone()
        if profile is None:
            raise HTTPException(status_code=404, detail="Candidate profile not found.")
        deleted = connection.execute(
            "DELETE FROM candidate_recruitment.candidate_skills WHERE candidate_skill_id = %s AND candidate_id = %s RETURNING candidate_skill_id",
            (candidate_skill_id, profile["candidate_id"]),
        ).fetchone()
        if deleted is None:
            raise HTTPException(status_code=404, detail="Skill record not found.")
