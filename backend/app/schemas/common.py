from pydantic import BaseModel, ConfigDict


class PendingResponse(BaseModel):
    detail: str


class ProvisionalPayload(BaseModel):
    """Temporary open payload; field names are not verified against the database."""

    model_config = ConfigDict(extra="allow")


class RegisterCandidateRequest(BaseModel):
    first_name: str
    last_name: str | None = None
    phone: str | None = None


class CandidateProfileUpdate(BaseModel):
    first_name: str
    last_name: str | None = None
    phone: str | None = None
    date_of_birth: str | None = None
    professional_summary: str | None = None
    linkedin_url: str | None = None
    github_url: str | None = None


class ApplicationCreateRequest(BaseModel):
    job_id: int


class ApplicationStatusUpdate(BaseModel):
    application_status: str
