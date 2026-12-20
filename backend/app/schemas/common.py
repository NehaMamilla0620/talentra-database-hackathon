from pydantic import BaseModel, ConfigDict


class PendingResponse(BaseModel):
    detail: str


class ProvisionalPayload(BaseModel):
    """Temporary open payload; field names are not verified against the database."""

    model_config = ConfigDict(extra="allow")
