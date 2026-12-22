from typing import Literal

from fastapi import APIRouter, Depends, HTTPException, Query, status
from pydantic import BaseModel, Field, HttpUrl

from app.core.config import Settings, get_settings
from app.core.security import (
    AuthenticatedIdentity,
    get_current_identity,
)
from app.database.connection import app_connection


router = APIRouter(
    prefix="/auth/recruiter",
    tags=["Recruiter Registration"],
)


class JoinOrganisationRequest(BaseModel):
    organisation_id: int = Field(gt=0)


class CreateOrganisationRequest(BaseModel):
    organisation_name: str = Field(min_length=2, max_length=255)
    org_type: Literal[
        "consultant_firm",
        "employer",
        "institution",
        "staffing_agency",
    ]
    website_url: HttpUrl | None = None


def get_or_create_user(connection, identity: AuthenticatedIdentity):
    email = identity.claims.get("email")

    if not isinstance(email, str) or not email.strip():
        raise HTTPException(
            status_code=401,
            detail="Your authentication token does not contain a valid email.",
        )

    email = email.strip().lower()

    connection.execute(
        "SELECT set_config('app.auth_user_id', %s, true)",
        (identity.subject,),
    )

    user = connection.execute(
        """
        SELECT user_id, email
        FROM public.users
        WHERE auth_user_id = %s
        """,
        (identity.subject,),
    ).fetchone()

    if user:
        if user["email"].lower() != email:
            raise HTTPException(
                status_code=409,
                detail="The authenticated email does not match your account.",
            )
        return user

    existing_email = connection.execute(
        """
        SELECT user_id
        FROM public.users
        WHERE LOWER(email) = %s
        """,
        (email,),
    ).fetchone()

    if existing_email:
        raise HTTPException(
            status_code=409,
            detail="An account with this email already exists. Sign in using its original authentication account.",
        )

    metadata = identity.claims.get("user_metadata") or {}
    full_name = metadata.get("full_name") or metadata.get("name")

    user = connection.execute(
        """
        INSERT INTO public.users (
            email,
            full_name,
            auth_user_id,
            account_status,
            is_email_verified
        )
        VALUES (%s, %s, %s, 'active', %s)
        RETURNING user_id, email
        """,
        (
            email,
            full_name,
            identity.subject,
            bool(
                identity.claims.get("email_confirmed_at")
                or identity.claims.get("email_verified")
            ),
        ),
    ).fetchone()

    if not user:
        raise HTTPException(
            status_code=500,
            detail="Could not create your user account.",
        )

    return user


@router.post(
    "/join-organisation",
    status_code=status.HTTP_201_CREATED,
)
def request_to_join_organisation(
    payload: JoinOrganisationRequest,
    identity: AuthenticatedIdentity = Depends(get_current_identity),
    settings: Settings = Depends(get_settings),
):
    with app_connection(settings) as connection:
        with connection.transaction():
            user = get_or_create_user(connection, identity)

            connection.execute(
                "SELECT set_config('app.user_id', %s, true)",
                (str(user["user_id"]),),
            )

            organisation = connection.execute(
                """
                SELECT organisation_id, name, status, verification_status
                FROM public.organisations
                WHERE organisation_id = %s
                """,
                (payload.organisation_id,),
            ).fetchone()

            if not organisation:
                raise HTTPException(
                    status_code=404,
                    detail="Organisation not found.",
                )

            if (
                organisation["status"] != "active"
                or organisation["verification_status"] != "verified"
            ):
                raise HTTPException(
                    status_code=400,
                    detail="You can only request to join an active, verified organisation.",
                )

            existing_membership = connection.execute(
                """
                SELECT membership_id, membership_status
                FROM public.organisation_memberships
                WHERE user_id = %s
                  AND organisation_id = %s
                """,
                (user["user_id"], payload.organisation_id),
            ).fetchone()

            if existing_membership:
                raise HTTPException(
                    status_code=409,
                    detail="You already have a membership in this organisation.",
                )

            existing_request = connection.execute(
                """
                SELECT request_id
                FROM public.recruiter_registration_requests
                WHERE requester_user_id = %s
                  AND organisation_id = %s
                  AND request_type = 'join_existing'
                  AND request_status = 'pending'
                """,
                (user["user_id"], payload.organisation_id),
            ).fetchone()

            if existing_request:
                raise HTTPException(
                    status_code=409,
                    detail="Your request to join this organisation is already pending.",
                )

            request = connection.execute(
                """
                INSERT INTO public.recruiter_registration_requests (
                    requester_user_id,
                    request_type,
                    organisation_id
                )
                VALUES (%s, 'join_existing', %s)
                RETURNING request_id, request_status
                """,
                (user["user_id"], payload.organisation_id),
            ).fetchone()

    return {
        "message": "Your request to join the organisation has been submitted.",
        "request_id": request["request_id"],
        "status": request["request_status"],
    }


@router.post(
    "/create-organisation",
    status_code=status.HTTP_201_CREATED,
)
def request_new_organisation(
    payload: CreateOrganisationRequest,
    identity: AuthenticatedIdentity = Depends(get_current_identity),
    settings: Settings = Depends(get_settings),
):
    with app_connection(settings) as connection:
        with connection.transaction():
            user = get_or_create_user(connection, identity)

            connection.execute(
                "SELECT set_config('app.user_id', %s, true)",
                (str(user["user_id"]),),
            )

            existing_request = connection.execute(
                """
                SELECT request_id
                FROM public.recruiter_registration_requests
                WHERE requester_user_id = %s
                  AND request_type = 'create_organisation'
                  AND request_status = 'pending'
                """,
                (user["user_id"],),
            ).fetchone()

            if existing_request:
                raise HTTPException(
                    status_code=409,
                    detail="You already have a pending organisation creation request.",
                )

            request = connection.execute(
                """
                INSERT INTO public.recruiter_registration_requests (
                    requester_user_id,
                    request_type,
                    proposed_organisation_name,
                    proposed_org_type,
                    proposed_website_url
                )
                VALUES (%s, 'create_organisation', %s, %s, %s)
                RETURNING request_id, request_status
                """,
                (
                    user["user_id"],
                    payload.organisation_name.strip(),
                    payload.org_type,
                    str(payload.website_url) if payload.website_url else None,
                ),
            ).fetchone()

    return {
        "message": "Your organisation creation request has been submitted for verification.",
        "request_id": request["request_id"],
        "status": request["request_status"],
    }

class ReviewRecruiterRequest(BaseModel):
    decision: Literal["approved", "rejected"]
    review_note: str | None = Field(default=None, max_length=1000)


def get_reviewer(connection, identity: AuthenticatedIdentity):
    """Resolve the reviewer and determine whether they are a global super admin."""

    reviewer = connection.execute(
        """
        SELECT user_id, email, full_name
        FROM public.users
        WHERE auth_user_id = %s
          AND account_status = 'active'
        """,
        (identity.subject,),
    ).fetchone()

    if reviewer is None:
        raise HTTPException(
            status_code=403,
            detail="Your Talentra account is not active.",
        )

    super_admin = connection.execute(
        """
        SELECT EXISTS (
            SELECT 1
            FROM public.organisation_memberships m
            JOIN public.roles r ON r.role_id = m.role_id
            WHERE m.user_id = %s
              AND m.membership_status = 'active'
              AND r.code = 'super_admin'
        ) AS allowed
        """,
        (reviewer["user_id"],),
    ).fetchone()["allowed"]

    return reviewer, super_admin


@router.get("/admin/requests")
def list_recruiter_registration_requests(
    identity: AuthenticatedIdentity = Depends(get_current_identity),
    settings: Settings = Depends(get_settings),
    organisation_id: int | None = Query(default=None, gt=0),
):
    with app_connection(settings) as connection:
        reviewer, is_super_admin = get_reviewer(connection, identity)

        if is_super_admin:
            conditions = ["TRUE"]
            params = []
            if organisation_id is not None:
                conditions.append("rr.organisation_id = %s")
                params.append(organisation_id)
        else:
            conditions = [
                """
                rr.request_type = 'join_existing'
                AND EXISTS (
                    SELECT 1
                    FROM public.organisation_memberships m
                    JOIN public.roles r ON r.role_id = m.role_id
                    WHERE m.user_id = %s
                      AND m.organisation_id = rr.organisation_id
                      AND m.membership_status = 'active'
                      AND r.code IN ('admin', 'account_admin')
                )
                """
            ]
            params = [reviewer["user_id"]]

            if organisation_id is not None:
                conditions.append("rr.organisation_id = %s")
                params.append(organisation_id)

        requests = connection.execute(
            f"""
            SELECT
                rr.request_id,
                rr.requester_user_id,
                u.full_name AS requester_name,
                u.email AS requester_email,
                rr.request_type,
                rr.organisation_id,
                o.name AS organisation_name,
                rr.proposed_organisation_name,
                rr.proposed_org_type,
                rr.proposed_website_url,
                rr.request_status,
                rr.reviewed_by,
                rr.reviewed_at,
                rr.review_note,
                rr.created_at
            FROM public.recruiter_registration_requests rr
            JOIN public.users u
              ON u.user_id = rr.requester_user_id
            LEFT JOIN public.organisations o
              ON o.organisation_id = rr.organisation_id
            WHERE {" AND ".join(conditions)}
            ORDER BY rr.created_at DESC
            """,
            params,
        ).fetchall()

        return {
            "requests": [dict(row) for row in requests]
        }


@router.post("/admin/requests/{request_id}/review")
def review_recruiter_registration_request(
    request_id: int,
    payload: ReviewRecruiterRequest,
    identity: AuthenticatedIdentity = Depends(get_current_identity),
    settings: Settings = Depends(get_settings),
):
    with app_connection(settings) as connection:
        with connection.transaction():

            reviewer, is_super_admin = get_reviewer(connection, identity)

            request = connection.execute(
                """
                SELECT *
                FROM public.recruiter_registration_requests
                WHERE request_id = %s
                FOR UPDATE
                """,
                (request_id,),
            ).fetchone()

            if request is None:
                raise HTTPException(
                    status_code=404,
                    detail="Registration request not found.",
                )

            if request["request_status"] != "pending":
                raise HTTPException(
                    status_code=409,
                    detail="This request has already been reviewed.",
                )

            if request["requester_user_id"] == reviewer["user_id"]:
                raise HTTPException(
                    status_code=403,
                    detail="You cannot review your own registration request.",
                )

            # Authorise the reviewer for this specific request.
            if request["request_type"] == "create_organisation":
                if not is_super_admin:
                    raise HTTPException(
                        status_code=403,
                        detail="Only a super admin can review organisation creation requests.",
                    )

            elif request["request_type"] == "join_existing":
                if not is_super_admin:
                    membership = connection.execute(
                        """
                        SELECT 1
                        FROM public.organisation_memberships m
                        JOIN public.roles r ON r.role_id = m.role_id
                        WHERE m.user_id = %s
                          AND m.organisation_id = %s
                          AND m.membership_status = 'active'
                          AND r.code IN ('admin', 'account_admin')
                        """,
                        (
                            reviewer["user_id"],
                            request["organisation_id"],
                        ),
                    ).fetchone()

                    if membership is None:
                        raise HTTPException(
                            status_code=403,
                            detail="You are not authorised to review requests for this organisation.",
                        )

            else:
                raise HTTPException(
                    status_code=400,
                    detail="Unsupported registration request type.",
                )

            if payload.decision == "approved":

                if request["request_type"] == "join_existing":
                    organisation = connection.execute(
                        """
                        SELECT organisation_id
                        FROM public.organisations
                        WHERE organisation_id = %s
                          AND status = 'active'
                          AND verification_status = 'verified'
                        FOR UPDATE
                        """,
                        (request["organisation_id"],),
                    ).fetchone()

                    if organisation is None:
                        raise HTTPException(
                            status_code=409,
                            detail="The organisation is no longer active and verified.",
                        )

                    role_code = "recruiter"
                    target_organisation_id = request["organisation_id"]

                else:
                    organisation = connection.execute(
                        """
                        INSERT INTO public.organisations (
                            name,
                            org_type,
                            verification_status,
                            status,
                            website_url,
                            created_by,
                            updated_by
                        )
                        VALUES (%s, %s, 'verified', 'active', %s, %s, %s)
                        RETURNING organisation_id
                        """,
                        (
                            request["proposed_organisation_name"],
                            request["proposed_org_type"],
                            request["proposed_website_url"],
                            reviewer["user_id"],
                            reviewer["user_id"],
                        ),
                    ).fetchone()

                    target_organisation_id = organisation["organisation_id"]
                    role_code = "account_admin"

                existing_membership = connection.execute(
                    """
                    SELECT membership_id
                    FROM public.organisation_memberships
                    WHERE user_id = %s
                      AND organisation_id = %s
                    """,
                    (
                        request["requester_user_id"],
                        target_organisation_id,
                    ),
                ).fetchone()

                if existing_membership:
                    raise HTTPException(
                        status_code=409,
                        detail="The requester already has a membership in this organisation.",
                    )

                role = connection.execute(
                    """
                    SELECT role_id
                    FROM public.roles
                    WHERE code = %s
                    """,
                    (role_code,),
                ).fetchone()

                if role is None:
                    raise HTTPException(
                        status_code=500,
                        detail=f"The {role_code} role is not configured.",
                    )

                connection.execute(
                    """
                    INSERT INTO public.organisation_memberships (
                        user_id,
                        organisation_id,
                        role_id,
                        membership_status,
                        created_by,
                        updated_by
                    )
                    VALUES (%s, %s, %s, 'active', %s, %s)
                    """,
                    (
                        request["requester_user_id"],
                        target_organisation_id,
                        role["role_id"],
                        reviewer["user_id"],
                        reviewer["user_id"],
                    ),
                )

            connection.execute(
                """
                UPDATE public.recruiter_registration_requests
                SET request_status = %s,
                    reviewed_by = %s,
                    reviewed_at = CURRENT_TIMESTAMP,
                    review_note = %s,
                    updated_at = CURRENT_TIMESTAMP
                WHERE request_id = %s
                """,
                (
                    payload.decision,
                    reviewer["user_id"],
                    payload.review_note,
                    request_id,
                ),
            )

            return {
                "success": True,
                "request_id": request_id,
                "status": payload.decision,
                "organisation_id": (
                    target_organisation_id
                    if payload.decision == "approved"
                    else request["organisation_id"]
                ),
                "assigned_role": (
                    role_code if payload.decision == "approved" else None
                ),
                "message": (
                    "Registration request approved successfully."
                    if payload.decision == "approved"
                    else "Registration request rejected."
                ),
            }
