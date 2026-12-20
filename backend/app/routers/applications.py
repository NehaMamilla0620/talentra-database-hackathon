from fastapi import APIRouter, HTTPException, status

from app.schemas.common import PendingResponse, ProvisionalPayload

router = APIRouter(prefix="/applications", tags=["Applications"])
_PENDING_DETAIL = (
    "Application operations are pending verification against the existing database schema."
)


@router.post("", responses={501: {"model": PendingResponse}})
def submit_application(payload: ProvisionalPayload) -> None:
    del payload
    raise HTTPException(status_code=status.HTTP_501_NOT_IMPLEMENTED, detail=_PENDING_DETAIL)


@router.get("/me", responses={501: {"model": PendingResponse}})
def list_my_applications() -> None:
    raise HTTPException(status_code=status.HTTP_501_NOT_IMPLEMENTED, detail=_PENDING_DETAIL)
