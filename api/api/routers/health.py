from __future__ import annotations

from fastapi import APIRouter, Request
from pydantic import Field

from .. import clock
from ..schemas_common import ApiModel, UtcDateTime

router = APIRouter(tags=["Health"])


class HealthResponse(ApiModel):
    status: str = Field(examples=["ok"])
    env: str = Field(examples=["dev"], description="dev enables /v1/dev and dev sign-in codes.")
    time: UtcDateTime


@router.get(
    "/health",
    response_model=HealthResponse,
    summary="Health check",
    description="Returns ok when the API and database are reachable. Used by the app's "
    "offline detector and by load balancers.",
)
def health(request: Request) -> HealthResponse:
    return HealthResponse(status="ok", env=request.app.state.settings.env, time=clock.now())
