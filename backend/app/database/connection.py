import psycopg
from contextlib import contextmanager
from collections.abc import Iterator
from psycopg.rows import dict_row
import time 
from app.core.config import Settings
from app.core.security import AuthenticatedIdentity


def check_database_connection(settings: Settings) -> None:
    if settings.database_url is None:
        raise ValueError("DATABASE_URL is not configured.")

    with psycopg.connect(
        settings.database_url.get_secret_value(),
        connect_timeout=settings.database_connect_timeout,
    ) as connection:
        connection.execute("SELECT 1")

@contextmanager
def app_connection(settings: Settings) -> Iterator[psycopg.Connection]:
    if settings.database_url is None:
        raise ValueError("DATABASE_URL is not configured.")

    start = time.perf_counter()

    with psycopg.connect(
        settings.database_url.get_secret_value(),
        connect_timeout=settings.database_connect_timeout,
        row_factory=dict_row,
        application_name="talentra-api",
    ) as connection:
        print(
            f"[PERFORMANCE] PostgreSQL connection established in "
            f"{time.perf_counter() - start:.3f}s"
        )
        yield connection
@contextmanager
def authenticated_connection(
    settings: Settings,
    identity: AuthenticatedIdentity,
    organisation_id: int | None = None,
) -> Iterator[tuple[psycopg.Connection, dict]]:
    with app_connection(settings) as connection:
        with connection.transaction():
            connection.execute(
                "SELECT set_config('app.auth_user_id', %s, true)",
                (identity.subject,),
            )
            user = connection.execute(
                """
                SELECT user_id, email, full_name, phone_e164, account_status
                FROM public.users
                WHERE auth_user_id = %s
                """,
                (identity.subject,),
            ).fetchone()
            if user is None:
                raise LookupError("Authenticated user is not linked to a Talentra account.")

            connection.execute(
                "SELECT set_config('app.user_id', %s, true)",
                (str(user["user_id"]),),
            )

            resolved_organisation_id: int | None = None
            if organisation_id is not None:
                membership = connection.execute(
                    """
                    SELECT m.organisation_id
                    FROM public.organisation_memberships m
                    JOIN public.roles r ON r.role_id = m.role_id
                    WHERE m.user_id = %s
                      AND m.organisation_id = %s
                      AND m.membership_status = 'active'
                      AND r.code = ANY(%s)
                    """,
                    (
                        user["user_id"],
                        organisation_id,
                        ["employer", "recruiter", "admin", "account_admin"],
                    ),
                ).fetchone()
                if membership is None:
                    raise PermissionError("No active authorised organisation membership.")
                resolved_organisation_id = membership["organisation_id"]
            elif organisation_id is None:
                membership = connection.execute(
                    """
                    SELECT m.organisation_id
                    FROM public.organisation_memberships m
                    JOIN public.roles r ON r.role_id = m.role_id
                    WHERE m.user_id = %s
                      AND m.membership_status = 'active'
                      AND r.code = ANY(%s)
                    ORDER BY m.created_at
                    LIMIT 1
                    """,
                    (
                        user["user_id"],
                        ["employer", "recruiter", "admin", "account_admin"],
                    ),
                ).fetchone()
                if membership is not None:
                    resolved_organisation_id = membership["organisation_id"]

            connection.execute(
                "SELECT set_config('app.organisation_id', %s, true)",
                ("" if resolved_organisation_id is None else str(resolved_organisation_id),),
            )
            yield connection, user
