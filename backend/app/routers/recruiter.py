from fastapi import APIRouter, HTTPException, status

from app.schemas.common import PendingResponse, ProvisionalPayload

router = APIRouter(prefix="/recruiter", tags=["Recruiter"])
_PENDING_DETAIL = (
    "Recruiter operations are pending verification against the existing database schema."
)


@router.get("/applications", responses={501: {"model": PendingResponse}})
def list_recruiter_applications() -> None:
    raise HTTPException(status_code=status.HTTP_501_NOT_IMPLEMENTED, detail=_PENDING_DETAIL)


@router.patch(
    "/applications/{application_id}/status",
    responses={501: {"model": PendingResponse}},
)
def update_application_status(
    application_id: int,
    payload: ProvisionalPayload,
) -> None:
    del application_id, payload
    raise HTTPException(status_code=status.HTTP_501_NOT_IMPLEMENTED, detail=_PENDING_DETAIL)
