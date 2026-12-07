"""Token handling and the `current` auth dependency.

Access and refresh tokens are opaque random strings. Only their HMAC hashes are stored, so a
database leak does not leak usable tokens. Each sign-in creates a DeviceSession row; that row
is also what the "Signed-in devices" screen lists.
"""

from __future__ import annotations

import hashlib
import hmac
import secrets
from dataclasses import dataclass
from datetime import timedelta
from typing import Annotated

from fastapi import Depends, Request
from fastapi.security import HTTPAuthorizationCredentials, HTTPBearer
from sqlmodel import Session, select

from . import clock
from .config import Settings
from .db import get_session
from .errors import unauthorized
from .models import DeviceSession, Member

bearer = HTTPBearer(auto_error=False, description="Access token from /v1/auth/verify.")


def settings_of(request: Request) -> Settings:
    return request.app.state.settings


SettingsDep = Annotated[Settings, Depends(settings_of)]
SessionDep = Annotated[Session, Depends(get_session)]


def token_hash(secret_key: str, token: str) -> str:
    return hmac.new(secret_key.encode(), token.encode(), hashlib.sha256).hexdigest()


@dataclass
class TokenPair:
    access_token: str
    refresh_token: str
    expires_in: int


def issue_tokens(session: Session, settings: Settings, device: DeviceSession) -> TokenPair:
    access = "at_" + secrets.token_urlsafe(32)
    refresh = "rt_" + secrets.token_urlsafe(48)
    now = clock.now()
    device.access_hash = token_hash(settings.secret_key, access)
    device.access_expires_at = now + timedelta(seconds=settings.access_token_ttl_s)
    device.refresh_hash = token_hash(settings.secret_key, refresh)
    device.refresh_expires_at = now + timedelta(seconds=settings.refresh_token_ttl_s)
    device.last_active_at = now
    session.add(device)
    session.commit()
    session.refresh(device)
    return TokenPair(access, refresh, settings.access_token_ttl_s)


@dataclass
class Current:
    member: Member
    device: DeviceSession


def current(
    session: SessionDep,
    settings: SettingsDep,
    creds: Annotated[HTTPAuthorizationCredentials | None, Depends(bearer)],
) -> Current:
    if creds is None or not creds.credentials:
        raise unauthorized("missing_token", "Please sign in.")
    digest = token_hash(settings.secret_key, creds.credentials)
    device = session.exec(select(DeviceSession).where(DeviceSession.access_hash == digest)).first()
    if device is None or device.revoked_at is not None:
        raise unauthorized("invalid_token", "You've been signed out. Please sign in again.")
    now = clock.now()
    if device.access_expires_at is None or device.access_expires_at <= now:
        raise unauthorized("token_expired", "Your session needs refreshing.")
    member = session.get(Member, device.member_id)
    if member is None or member.deleted_at is not None:
        raise unauthorized("invalid_token", "This account no longer exists.")
    if (now - device.last_active_at).total_seconds() > 60:
        device.last_active_at = now
        session.add(device)
        session.commit()
    return Current(member=member, device=device)


CurrentDep = Annotated[Current, Depends(current)]


def optional_current(
    session: SessionDep,
    settings: SettingsDep,
    creds: Annotated[HTTPAuthorizationCredentials | None, Depends(bearer)],
) -> Current | None:
    """Like `current`, but anonymous callers get None (for screens used before sign-in)."""
    if creds is None or not creds.credentials:
        return None
    return current(session, settings, creds)


OptionalCurrentDep = Annotated[Current | None, Depends(optional_current)]
