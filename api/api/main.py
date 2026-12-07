"""App factory. Run with: uvicorn api.main:create_app --factory"""

from __future__ import annotations

import asyncio
import contextlib
import logging
from collections.abc import AsyncIterator

from fastapi import FastAPI

from . import db
from .config import Settings, get_settings
from .errors import install_error_handlers
from .routers import health

log = logging.getLogger("jdgyms")

DESCRIPTION = """
The backend a JD Gyms member app needs, written so a real vendor system can replace it.

* Every route lives under `/v1` and uses bearer access tokens (15 minutes) plus refresh tokens.
* Errors always look like `{"error": {"code": "class_full", "message": "..."}}`.
* Times are UTC ISO 8601. Money is in pence with a ready-to-show `display` string.
* `/v1/dev/*` exists only in dev mode, to drive the demo.

This is an unofficial concept, not affiliated with JD Gyms. All data is placeholder data.
"""

TAGS = [
    {"name": "Health", "description": "Liveness."},
    {"name": "Auth", "description": "Email magic link sign-in, tokens and sign-out."},
    {"name": "Join", "description": "Plans and creating a membership. Screens: JoinGym to Setup."},
    {"name": "Member", "description": "Profile, devices, data export and deletion."},
    {"name": "Pass", "description": "Rotating entry codes, PIN and the gate check."},
    {"name": "Gyms", "description": "Gym finder, gym info and live occupancy."},
    {"name": "Classes", "description": "Timetable, booking, waitlist and ratings."},
    {"name": "Progress", "description": "Visits from door scans, streaks and stats."},
    {"name": "Rewards", "description": "JD Cash, JD Status, offers and referrals."},
    {"name": "Membership", "description": "Plan changes, freeze, cancel and rejoin."},
    {"name": "Payments", "description": "History, receipts, payment method and retries."},
    {"name": "Notifications", "description": "In-app notification centre and preferences."},
    {"name": "Privacy", "description": "What the app may use."},
    {"name": "Support", "description": "Chat, feedback, gym messages, fault reports and help."},
    {"name": "Dev", "description": "Demo controls. Dev mode only."},
]


def create_app(settings: Settings | None = None) -> FastAPI:
    settings = settings or get_settings()
    db.init_engine(settings.database_url)

    @contextlib.asynccontextmanager
    async def lifespan(app: FastAPI) -> AsyncIterator[None]:
        task: asyncio.Task | None = None
        _maybe_seed(settings)
        if settings.occupancy_drift:
            from .services.occupancy import drift_forever

            task = asyncio.create_task(drift_forever(settings.occupancy_drift_interval_s))
        yield
        if task:
            task.cancel()
            with contextlib.suppress(asyncio.CancelledError):
                await task

    app = FastAPI(
        title="JD Gyms Concept API",
        version="1.0.0",
        description=DESCRIPTION,
        openapi_tags=TAGS,
        lifespan=lifespan,
    )
    app.state.settings = settings
    install_error_handlers(app)

    for module in _routers():
        app.include_router(module.router, prefix="/v1")
    _document_auth_errors(app)
    return app


def _document_auth_errors(app: FastAPI) -> None:
    """Every route that needs a bearer token can answer 401 in the shared error shape."""
    from fastapi.openapi.utils import get_openapi

    from .errors import responses

    def openapi() -> dict:
        if app.openapi_schema:
            return app.openapi_schema
        spec = get_openapi(
            title=app.title,
            version=app.version,
            description=app.description,
            routes=app.routes,
            tags=app.openapi_tags,
        )
        err = responses(401)[401]
        for ops in spec["paths"].values():
            for op in ops.values():
                if op.get("security") and "401" not in op["responses"]:
                    op["responses"]["401"] = {
                        "description": err["description"],
                        "content": {
                            "application/json": {
                                "schema": {"$ref": "#/components/schemas/ErrorResponse"}
                            }
                        },
                    }
        app.openapi_schema = spec
        return spec

    app.openapi = openapi  # type: ignore[method-assign]


def _routers() -> list:
    """Feature routers, in the order they appear in the OpenAPI document."""
    from .routers import (
        auth,
        classes,
        dev,
        gyms,
        join,
        member,
        membership,
        notifications,
        passes,
        payments,
        privacy,
        progress,
        rewards,
        support,
    )

    return [
        health, auth, join, member, passes, gyms, classes, progress, rewards, membership,
        payments, notifications, privacy, support, dev,
    ]  # fmt: skip


def _maybe_seed(settings: Settings) -> None:
    if not settings.seed_if_empty:
        return
    from sqlmodel import Session, select

    from .models import Member
    from .seed import seed

    with Session(db.get_engine()) as session:
        if session.exec(select(Member)).first() is None:
            log.info("Empty database: seeding demo data")
            seed(session)
