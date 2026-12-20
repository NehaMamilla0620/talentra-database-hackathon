from fastapi import APIRouter, HTTPException, status

from app.schemas.common import PendingResponse

router = APIRouter(prefix="/jobs", tags=["Jobs"])
_PENDING_DETAIL = "Jobs are pending verification against the existing database schema."


@router.get("", responses={501: {"model": PendingResponse}})
def list_jobs() -> None:
    raise HTTPException(status_code=status.HTTP_501_NOT_IMPLEMENTED, detail=_PENDING_DETAIL)


@router.get("/{job_id}", responses={501: {"model": PendingResponse}})
def get_job(job_id: int) -> None:
    del job_id
    raise HTTPException(status_code=status.HTTP_501_NOT_IMPLEMENTED, detail=_PENDING_DETAIL)
