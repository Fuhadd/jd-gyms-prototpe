"""Sign-in by email magic link. Screens: Welcome (Main), CheckEmail."""

from __future__ import annotations

import logging
import secrets
from datetime import timedelta

from fastapi import APIRouter, status
from pydantic import EmailStr, Field
from sqlmodel import select

from .. import clock
from ..errors import ApiError, bad_request, responses, unauthorized
from ..models import DeviceSession, MagicLink, Member
from ..schemas_common import ApiModel, OkResponse
from ..security import CurrentDep, SessionDep, SettingsDep, issue_tokens, token_hash

router = APIRouter(prefix="/auth", tags=["Auth"])
log = logging.getLogger("jdgyms.auth")

RESEND_COOLDOWN_S = 30


class DeviceInfo(ApiModel):
    name: str = Field(default="iPhone", max_length=60, examples=["iPhone"])
    platform: str = Field(default="ios", examples=["ios"], description="ios | android")


class MagicLinkRequest(ApiModel):
    email: EmailStr = Field(examples=["alex@example.com"])


class MagicLinkResponse(ApiModel):
    sent: bool = Field(examples=[True])
    expires_in_s: int = Field(examples=[900], description="How long the link works.")
    resend_after_s: int = Field(examples=[30], description="Wait this long before resending.")
    dev_code: str | None = Field(
        default=None,
        examples=["482913"],
        description="Dev mode only: the 6-digit code, so the app can finish sign-in.",
    )
    dev_link: str | None = Field(
        default=None,
        examples=["jdgymsconcept://app/auth/verify?token=..."],
        description="Dev only.",
    )


class VerifyRequest(ApiModel):
    email: EmailStr | None = Field(default=None, examples=["alex@example.com"])
    code: str | None = Field(default=None, examples=["482913"], description="6-digit code.")
    token: str | None = Field(default=None, description="Token from the deep link, instead.")
    device: DeviceInfo = Field(default_factory=DeviceInfo)


class MemberBrief(ApiModel):
    id: int = Field(examples=[1])
    full_name: str = Field(examples=["Alex Morgan"])
    first_name: str = Field(examples=["Alex"])
    email: str = Field(examples=["alex@example.com"])


class TokenResponse(ApiModel):
    access_token: str = Field(examples=["at_3f9..."])
    refresh_token: str = Field(examples=["rt_8c1..."])
    token_type: str = Field(default="bearer", examples=["bearer"])
    expires_in: int = Field(examples=[900], description="Access token lifetime in seconds.")
    device_id: int = Field(examples=[7])
    pass_secret: str = Field(
        description="Per-device secret for offline entry codes. Store in secure storage."
    )
    member: MemberBrief


class RefreshRequest(ApiModel):
    refresh_token: str = Field(examples=["rt_8c1..."])


def member_brief(m: Member) -> MemberBrief:
    return MemberBrief(
        id=m.id or 0, full_name=m.full_name, first_name=m.full_name.split()[0], email=m.email
    )


def start_device_session(session, settings, member: Member, device: DeviceInfo) -> TokenResponse:
    now = clock.now()
    dev = DeviceSession(
        member_id=member.id or 0,
        name=device.name,
        kind="phone",
        platform=device.platform,
        location=member.home_gym_id.replace("-", " ").title(),
        created_at=now,
        last_active_at=now,
        pass_secret=secrets.token_hex(32),
    )
    pair = issue_tokens(session, settings, dev)
    return TokenResponse(
        access_token=pair.access_token,
        refresh_token=pair.refresh_token,
        expires_in=pair.expires_in,
        device_id=dev.id or 0,
        pass_secret=dev.pass_secret or "",
        member=member_brief(member),
    )


@router.post(
    "/magic-link",
    status_code=status.HTTP_202_ACCEPTED,
    response_model=MagicLinkResponse,
    summary="Email me a sign-in link",
    description="Sends a sign-in link (simulated: it is logged). Always returns 202 so it does "
    "not reveal whether an email is registered. In dev mode the response also carries the "
    "code so the Check your email screen can finish sign-in. Resending is limited to once "
    "every 30 seconds.",
    responses=responses(422, 429),
)
def magic_link(body: MagicLinkRequest, session: SessionDep, settings: SettingsDep):
    email = body.email.lower()
    now = clock.now()
    latest = session.exec(
        select(MagicLink).where(MagicLink.email == email).order_by(MagicLink.id.desc())  # type: ignore[union-attr]
    ).first()
    if latest and (now - latest.created_at).total_seconds() < RESEND_COOLDOWN_S:
        wait = RESEND_COOLDOWN_S - int((now - latest.created_at).total_seconds())
        raise ApiError(
            429, "too_soon", f"Wait {wait} seconds before resending.", {"retry_after_s": wait}
        )
    member = session.exec(select(Member).where(Member.email == email)).first()
    code = token = None
    if member and member.deleted_at is None:
        code = f"{secrets.randbelow(1_000_000):06d}"
        token = secrets.token_urlsafe(24)
        session.add(
            MagicLink(
                email=email,
                code=code,
                token=token,
                created_at=now,
                expires_at=now + timedelta(seconds=settings.magic_link_ttl_s),
            )
        )
        session.commit()
        log.warning(
            "Magic link for %s: %s://app/auth/verify?token=%s (code %s)",
            email,
            settings.public_app_scheme,
            token,
            code,
        )
    else:
        # Still record the attempt so the cooldown applies equally.
        session.add(
            MagicLink(
                email=email,
                code="",
                token=secrets.token_urlsafe(24),
                created_at=now,
                expires_at=now,
                used_at=now,
            )
        )
        session.commit()
    dev = settings.dev_mode
    return MagicLinkResponse(
        sent=True,
        expires_in_s=settings.magic_link_ttl_s,
        resend_after_s=RESEND_COOLDOWN_S,
        dev_code=code if dev else None,
        dev_link=f"{settings.public_app_scheme}://app/auth/verify?token={token}"
        if dev and token
        else None,
    )


@router.post(
    "/verify",
    response_model=TokenResponse,
    summary="Finish sign-in",
    description="Exchanges the code (with email) or the deep-link token for an access token, "
    "a refresh token and a per-device pass secret. Each link works once, for 15 minutes.",
    responses=responses(400, 410, 422),
)
def verify(body: VerifyRequest, session: SessionDep, settings: SettingsDep):
    now = clock.now()
    if body.token:
        link = session.exec(select(MagicLink).where(MagicLink.token == body.token)).first()
    elif body.email and body.code:
        link = session.exec(
            select(MagicLink)
            .where(MagicLink.email == body.email.lower(), MagicLink.code == body.code.strip())
            .order_by(MagicLink.id.desc())  # type: ignore[union-attr]
        ).first()
    else:
        raise bad_request("missing_code", "Enter the code from the email, or tap the link.")
    if link is None or not link.code:
        raise bad_request("invalid_code", "That code didn't work. Check it and try again.")
    if link.used_at is not None:
        raise ApiError(410, "link_used", "That link has already been used. Ask for a new one.")
    if link.expires_at <= now:
        raise ApiError(410, "link_expired", "That link has expired. Ask for a new one.")
    member = session.exec(select(Member).where(Member.email == link.email)).first()
    if member is None or member.deleted_at is not None:
        raise bad_request("invalid_code", "That code didn't work.")
    link.used_at = now
    session.add(link)
    session.commit()
    return start_device_session(session, settings, member, body.device)


@router.post(
    "/refresh",
    response_model=TokenResponse,
    summary="Refresh tokens",
    description="Swaps a refresh token for a new access and refresh token. The old refresh "
    "token stops working (rotation), so a stolen one can only be used once.",
    responses=responses(401),
)
def refresh(body: RefreshRequest, session: SessionDep, settings: SettingsDep):
    digest = token_hash(settings.secret_key, body.refresh_token)
    dev = session.exec(select(DeviceSession).where(DeviceSession.refresh_hash == digest)).first()
    now = clock.now()
    if dev is None or dev.revoked_at is not None:
        raise unauthorized("invalid_refresh", "You've been signed out. Please sign in again.")
    if dev.refresh_expires_at is None or dev.refresh_expires_at <= now:
        raise unauthorized("refresh_expired", "Please sign in again.")
    member = session.get(Member, dev.member_id)
    if member is None or member.deleted_at is not None:
        raise unauthorized("invalid_refresh", "This account no longer exists.")
    pair = issue_tokens(session, settings, dev)
    return TokenResponse(
        access_token=pair.access_token,
        refresh_token=pair.refresh_token,
        expires_in=pair.expires_in,
        device_id=dev.id or 0,
        pass_secret=dev.pass_secret or "",
        member=member_brief(member),
    )


def revoke(dev: DeviceSession) -> None:
    dev.revoked_at = clock.now()
    dev.access_hash = None
    dev.refresh_hash = None


@router.post(
    "/logout",
    response_model=OkResponse,
    summary="Log out this device",
    description="Ends this device's session. Used by Profile > Log out.",
    responses=responses(401),
)
def logout(cur: CurrentDep, session: SessionDep):
    revoke(cur.device)
    session.add(cur.device)
    session.commit()
    return OkResponse(message="Logged out.")


@router.post(
    "/logout-all",
    response_model=OkResponse,
    summary="Sign out everywhere",
    description="Ends every session for this member, including watches and this device. "
    "Used by Profile > Sign out everywhere and Devices > Sign out of all devices.",
    responses=responses(401),
)
def logout_all(cur: CurrentDep, session: SessionDep):
    devices = session.exec(
        select(DeviceSession).where(
            DeviceSession.member_id == cur.member.id,
            DeviceSession.revoked_at.is_(None),  # type: ignore[union-attr]
        )
    ).all()
    for d in devices:
        revoke(d)
        session.add(d)
    session.commit()
    return OkResponse(message=f"Signed out of {len(devices)} devices.")
