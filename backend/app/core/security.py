from typing import Any
from functools import lru_cache
import jwt
from fastapi import Depends, HTTPException, status
from fastapi.security import HTTPAuthorizationCredentials, HTTPBearer
from jwt import PyJWKClient
from jwt.exceptions import (
    InvalidTokenError,
    PyJWKClientConnectionError,
    PyJWKClientError,
    PyJWTError,
)
from pydantic import BaseModel

from app.core.config import Settings, get_settings


_ASYMMETRIC_ALGORITHMS = ("ES256", "RS256", "EdDSA")
_bearer_scheme = HTTPBearer(auto_error=False)

@lru_cache(maxsize=4)
def get_jwks_client(jwks_url: str) -> PyJWKClient:
    return PyJWKClient(
        jwks_url,
        timeout=5,
        cache_jwk_set=True,
        lifespan=300,
    )
class AuthenticatedIdentity(BaseModel):
    subject: str
    claims: dict[str, Any]


def decode_supabase_jwt(token: str, settings: Settings) -> AuthenticatedIdentity:
    try:
        algorithm = jwt.get_unverified_header(token).get("alg")
    except InvalidTokenError as exc:
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="Invalid bearer token.",
            headers={"WWW-Authenticate": "Bearer"},
        ) from exc

    issuer = settings.jwt_issuer
    if issuer is None:
        raise HTTPException(
            status_code=status.HTTP_503_SERVICE_UNAVAILABLE,
            detail="Supabase JWT verification is not configured.",
        )

    if algorithm == "HS256":
        if settings.supabase_jwt_secret is None:
            raise HTTPException(
                status_code=status.HTTP_503_SERVICE_UNAVAILABLE,
                detail="The Supabase JWT secret is not configured.",
            )
        signing_key: Any = settings.supabase_jwt_secret.get_secret_value()
        allowed_algorithms = ["HS256"]
    elif algorithm in _ASYMMETRIC_ALGORITHMS:
        jwks_url = settings.jwks_url
        if jwks_url is None:
            raise HTTPException(
                status_code=status.HTTP_503_SERVICE_UNAVAILABLE,
                detail="The Supabase JWKS URL is not configured.",
            )
        try:
            signing_key = get_jwks_client(jwks_url).get_signing_key_from_jwt(
                token
            ).key
        except PyJWKClientConnectionError as exc:
            raise HTTPException(
                status_code=status.HTTP_503_SERVICE_UNAVAILABLE,
                detail="Supabase signing keys are temporarily unavailable.",
            ) from exc
        except PyJWKClientError as exc:
            raise HTTPException(
                status_code=status.HTTP_401_UNAUTHORIZED,
                detail="The bearer token signing key is invalid.",
                headers={"WWW-Authenticate": "Bearer"},
            ) from exc
        allowed_algorithms = [algorithm]
    else:
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="Unsupported bearer token algorithm.",
            headers={"WWW-Authenticate": "Bearer"},
        )

    try:
        claims = jwt.decode(
            token,
            signing_key,
            algorithms=allowed_algorithms,
            audience=settings.supabase_jwt_audience,
            issuer=issuer,
            options={"require": ["exp", "sub"]},
        )
    except PyJWTError as exc:
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="Invalid or expired bearer token.",
            headers={"WWW-Authenticate": "Bearer"},
        ) from exc

    subject = claims.get("sub")
    if not isinstance(subject, str) or not subject:
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="The bearer token has no valid subject.",
            headers={"WWW-Authenticate": "Bearer"},
        )

    return AuthenticatedIdentity(subject=subject, claims=claims)


def get_current_identity(
    credentials: HTTPAuthorizationCredentials | None = Depends(_bearer_scheme),
    settings: Settings = Depends(get_settings),
) -> AuthenticatedIdentity:
    if credentials is None or credentials.scheme.lower() != "bearer":
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="A bearer token is required.",
            headers={"WWW-Authenticate": "Bearer"},
        )
    return decode_supabase_jwt(credentials.credentials, settings)
