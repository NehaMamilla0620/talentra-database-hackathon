from fastapi import APIRouter, HTTPException, status

from app.schemas.common import PendingResponse, ProvisionalPayload

router = APIRouter(prefix="/candidates", tags=["Candidates"])
_PENDING_DETAIL = (
    "Candidate profile operations are pending verification against the existing database schema."
)


@router.get("/me", responses={501: {"model": PendingResponse}})
def get_my_candidate_profile() -> None:
    raise HTTPException(status_code=status.HTTP_501_NOT_IMPLEMENTED, detail=_PENDING_DETAIL)


@router.put("/me", responses={501: {"model": PendingResponse}})
def update_my_candidate_profile(payload: ProvisionalPayload) -> None:
    del payload
    raise HTTPException(status_code=status.HTTP_501_NOT_IMPLEMENTED, detail=_PENDING_DETAIL)
