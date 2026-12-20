import asyncio
import secrets
import time
from unittest.mock import Mock
from pathlib import Path

import jwt
import psycopg
from httpx import ASGITransport, AsyncClient, Response

from app.core.config import Settings
from app.core.security import decode_supabase_jwt
from app.main import app


PROJECT_ROOT = Path(__file__).resolve().parents[2]


def get(path: str) -> Response:
    async def send_request():
        async with AsyncClient(
            transport=ASGITransport(app=app),
            base_url="http://test",
        ) as client:
            return await client.get(path)

    return asyncio.run(send_request())


def test_health_reports_database_not_configured(monkeypatch) -> None:
    monkeypatch.setattr("app.main.get_settings", lambda: Settings())

    response = get("/api/health")

    assert response.status_code == 200
    assert response.json() == {"status": "degraded", "database": "not_configured"}


def test_health_reports_database_unavailable(monkeypatch) -> None:
    settings = Settings(database_url="postgresql://db.invalid/talentra")
    monkeypatch.setattr("app.main.get_settings", lambda: settings)
    monkeypatch.setattr(
        "app.main.check_database_connection",
        Mock(side_effect=psycopg.OperationalError),
    )

    response = get("/api/health")

    assert response.status_code == 200
    assert response.json() == {"status": "degraded", "database": "unavailable"}


def test_supabase_jwt_verification_checks_signature_and_claims() -> None:
    secret = secrets.token_urlsafe(32)
    settings = Settings(
        supabase_url="https://example.supabase.co",
        supabase_jwt_secret=secret,
    )
    token = jwt.encode(
        {
            "sub": "verified-user",
            "iss": settings.jwt_issuer,
            "aud": settings.supabase_jwt_audience,
            "exp": int(time.time()) + 60,
        },
        secret,
        algorithm="HS256",
    )

    identity = decode_supabase_jwt(token, settings)

    assert identity.subject == "verified-user"


def test_data_routes_are_marked_pending_until_schema_verification() -> None:
    response = get("/api/jobs")

    assert response.status_code == 501
    assert "pending verification" in response.json()["detail"]


def test_openapi_documents_required_routes() -> None:
    response = get("/openapi.json")
    paths = response.json()["paths"]

    assert response.status_code == 200
    assert "/api/health" in paths
    assert "/api/jobs" in paths
    assert "/api/applications" in paths
    assert "/api/recruiter/applications/{application_id}/status" in paths


def test_dashboard_sql_uses_real_application_statuses() -> None:
    sql = (
        PROJECT_ROOT / "database" / "analytics" / "dashboard_queries.sql"
    ).read_text(encoding="utf-8")

    for status in (
        "submitted",
        "under_review",
        "shortlisted",
        "selected",
        "rejected",
        "withdrawn",
    ):
        assert f"'{status}'" in sql

    assert "'accepted'" not in sql
    assert "'pending'" not in sql


def test_recruitment_sql_uses_existing_organisation_column() -> None:
    sql = (
        PROJECT_ROOT / "database" / "analytics" / "recruitment_kpis.sql"
    ).read_text(encoding="utf-8")

    assert "o.name AS organisation_name" in sql
    assert "o.organisation_name" not in sql
