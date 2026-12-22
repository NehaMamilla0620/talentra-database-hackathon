import logging

import psycopg
from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from app.routers import recruiter_registration
from app.core.config import get_settings
from app.database.connection import check_database_connection
from app.routers import analytics, applications, auth, candidates, jobs, recruiter
from app.schemas.health import HealthResponse

logger = logging.getLogger(__name__)
settings = get_settings()

app = FastAPI(
    title="Talentra API",
    description="Recruitment platform API. Data-backed routes remain pending schema verification.",
    version="0.1.0",
)

from fastapi.middleware.cors import CORSMiddleware

app.add_middleware(
    CORSMiddleware,
    allow_origins=[
        "http://localhost:5173",
        "http://127.0.0.1:5173",
    ],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)



for router in (
    auth.router,
    recruiter_registration.router,
    jobs.router,
    candidates.router,
    applications.router,
    recruiter.router,
    analytics.router,
):
    app.include_router(router, prefix="/api")

@app.get("/api/health", response_model=HealthResponse, tags=["Health"])
def health_check() -> HealthResponse:
    current_settings = get_settings()
    if current_settings.database_url is None:
        return HealthResponse(status="degraded", database="not_configured")

    try:
        check_database_connection(current_settings)
    except psycopg.Error as exc:
        logger.warning("Database health check failed (%s).", type(exc).__name__)
        return HealthResponse(status="degraded", database="unavailable")

    return HealthResponse(status="ok", database="connected")
