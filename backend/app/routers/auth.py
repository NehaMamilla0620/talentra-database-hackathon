from fastapi import APIRouter, Depends, HTTPException, status

from app.core.config import Settings, get_settings
from app.core.security import AuthenticatedIdentity, get_current_identity
from app.database.connection import app_connection
from app.schemas.common import RegisterCandidateRequest

router = APIRouter(prefix="/auth", tags=["Authentication"])


@router.post("/register", status_code=status.HTTP_201_CREATED)
def register_candidate(
    payload: RegisterCandidateRequest,
    identity: AuthenticatedIdentity = Depends(get_current_identity),
    settings: Settings = Depends(get_settings),
) -> dict:
    email = identity.claims.get("email")
    if not isinstance(email, str) or not email:
        raise HTTPException(status_code=401, detail="The bearer token has no valid email.")

    with app_connection(settings) as connection:
        with connection.transaction():
            connection.execute(
                "SELECT set_config('app.auth_user_id', %s, true)",
                (identity.subject,),
            )
            user = connection.execute(
                "SELECT user_id, email FROM public.users WHERE auth_user_id = %s",
                (identity.subject,),
            ).fetchone()
            if user is None:
                user = connection.execute(
                    """
                    INSERT INTO public.users (email, full_name, auth_user_id, account_status,
                                              is_email_verified)
                    VALUES (%s, %s, %s, 'active', %s)
                    RETURNING user_id, email
                    """,
                    (
                        email,
                        " ".join(part for part in (payload.first_name, payload.last_name) if part),
                        identity.subject,
                        bool(identity.claims.get("email_confirmed_at")),
                    ),
                ).fetchone()
            if user is None:
                raise HTTPException(status_code=500, detail="Could not create the user account.")

            connection.execute(
                "SELECT set_config('app.user_id', %s, true)",
                (str(user["user_id"]),),
            )
            profile = connection.execute(
                """
                SELECT candidate_id
                FROM candidate_recruitment.candidate_profiles
                WHERE user_id = %s
                """,
                (user["user_id"],),
            ).fetchone()
            if profile is None:
                profile = connection.execute(
                    """
                    INSERT INTO candidate_recruitment.candidate_profiles
                        (first_name, last_name, email, phone, user_id, created_by, updated_by)
                    VALUES (%s, %s, %s, %s, %s, %s, %s)
                    RETURNING candidate_id
                    """,
                    (
                        payload.first_name,
                        payload.last_name,
                        email,
                        payload.phone,
                        user["user_id"],
                        user["user_id"],
                        user["user_id"],
                    ),
                ).fetchone()

    return {
        "role": "candidate",
        "user_id": user["user_id"],
        "candidate_id": profile["candidate_id"],
    }


@router.post("/logout", status_code=status.HTTP_204_NO_CONTENT)
def logout_candidate(
    identity: AuthenticatedIdentity = Depends(get_current_identity),
) -> None:
    del identity
