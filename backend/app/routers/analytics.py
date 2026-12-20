from fastapi import APIRouter, HTTPException, status

from app.schemas.common import PendingResponse

router = APIRouter(prefix="/analytics", tags=["Analytics"])


@router.get("/recruitment", responses={501: {"model": PendingResponse}})
def get_recruitment_analytics() -> None:
    raise HTTPException(
        status_code=status.HTTP_501_NOT_IMPLEMENTED,
        detail="Recruitment analytics are pending verification against the existing database schema.",
    )
