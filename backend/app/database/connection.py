import psycopg

from app.core.config import Settings


def check_database_connection(settings: Settings) -> None:
    if settings.database_url is None:
        raise ValueError("DATABASE_URL is not configured.")

    with psycopg.connect(
        settings.database_url.get_secret_value(),
        connect_timeout=settings.database_connect_timeout,
    ) as connection:
        connection.execute("SELECT 1")
