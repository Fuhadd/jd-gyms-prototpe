"""Entry pass, PIN and the gate check. Screens: Home (pass card), Pass, PassPin."""

from __future__ import annotations

import hmac
from datetime import timedelta

from fastapi import APIRouter
from pydantic import Field
from sqlmodel import select

from .. import clock
from ..errors import ApiError, bad_request, not_found, responses
from ..models import DeviceSession, Gym, Member, Plan, UsedPassCode, Visit
from ..schemas_common import ApiModel, UtcDateTime
from ..security import CurrentDep, SessionDep, SettingsDep
from ..services import passcodes
from ..services.access import access_for, membership_for

router = APIRouter(prefix="/pass", tags=["Pass"])


class OfflineSpec(ApiModel):
    algorithm: str = Field(examples=["HMAC-SHA256"])
    step_s: int = Field(examples=[30])
    format: str = Field(examples=["o1.<device_id>.<step>.<first 20 hex of mac>"])
    device_id: int = Field(examples=[7])


class PassOut(ApiModel):
    token: str = Field(examples=["p1.1.7.1796670930.Xc3k2pQe9mVb.nH2kq..."])
    issued_at: UtcDateTime
    expires_at: UtcDateTime
    valid_for_s: int = Field(examples=[30])
    member_name: str = Field(examples=["Alex Morgan"])
    member_number: str = Field(examples=["JD 1048 2231"])
    plan_name: str = Field(examples=["PLUS+"])
    home_gym: str = Field(examples=["Wigan"])
    access_line: str = Field(examples=["PLUS+ · Wigan · any of 100+ gyms"])
    status: str = Field(examples=["active"], description="active | cancelled | payment_failed")
    status_label: str = Field(examples=["Active"])
    offline: OfflineSpec


def _plan_line(session, member: Member) -> tuple[str, str]:
    ms = membership_for(session, member.id or 0)
    plan = session.get(Plan, ms.plan_id) if ms else None
    gym = session.get(Gym, member.home_gym_id)
    town = gym.town if gym else ""
    if plan is None:
        return "", town
    return (plan.name if plan.all_gyms else f"{town} only"), town


def _require_access(session, member: Member):
    access = access_for(session, member)
    if not access.allowed:
        messages = {
            "frozen": "Your membership is frozen, so your pass is paused.",
            "ended": "Your membership has ended. Rejoin to get your pass back.",
            "payment_failed": "Your payment needs sorting before you can get in.",
            "none": "There's no membership on this account.",
        }
        raise ApiError(
            403, f"membership_{access.status}", messages.get(access.status, "No access.")
        )
    return access


@router.get(
    "",
    response_model=PassOut,
    summary="Current entry code",
    description="A signed entry token valid for 30 seconds, plus what the app needs to make "
    "offline codes with the device's pass secret (received at sign-in). The app shows the "
    "token as a QR code and fetches a new one every 30 seconds. Returns 403 when the "
    "membership is frozen, ended or past its payment grace period.",
    responses=responses(401, 403),
)
def get_pass(cur: CurrentDep, session: SessionDep, settings: SettingsDep):
    access = _require_access(session, cur.member)
    now = clock.now().replace(microsecond=0)
    exp = now + timedelta(seconds=settings.pass_token_ttl_s)
    token, _ = passcodes.online_token(
        settings.secret_key, cur.member.id or 0, cur.device.id or 0, passcodes.unix(exp)
    )
    plan_name, town = _plan_line(session, cur.member)
    any_gym = " · any of 100+ gyms" if plan_name == "PLUS+" else ""
    return PassOut(
        token=token,
        issued_at=now,
        expires_at=exp,
        valid_for_s=settings.pass_token_ttl_s,
        member_name=cur.member.full_name,
        member_number=cur.member.member_number,
        plan_name=plan_name,
        home_gym=town,
        access_line=f"{plan_name} · {town}{any_gym}",
        status=access.status,
        status_label=access.label,
        offline=OfflineSpec(
            algorithm="HMAC-SHA256",
            step_s=passcodes.STEP_S,
            format="o1.<device_id>.<step>.<first 20 hex of mac>",
            device_id=cur.device.id or 0,
        ),
    )


class PinOut(ApiModel):
    pin: str = Field(examples=["481906"])
    expires_at: UtcDateTime
    valid_for_s: int = Field(examples=[24], description="Seconds left on this PIN.")
    step_s: int = Field(examples=[30])


@router.get(
    "/pin",
    response_model=PinOut,
    summary="Entry PIN",
    description="Six-digit PIN for the gate keypad. Changes every 30 seconds, good for one "
    "entry. The app can make the same PIN offline from its pass secret. Screen: PassPin.",
    responses=responses(401, 403),
)
def get_pin(cur: CurrentDep, session: SessionDep):
    _require_access(session, cur.member)
    secret = cur.device.pass_secret
    if not secret:
        raise bad_request("no_pass_secret", "Sign in again on this device.")
    now = clock.now()
    step = passcodes.time_step(now)
    ends = now.replace(microsecond=0) + timedelta(
        seconds=(step + 1) * passcodes.STEP_S - passcodes.unix(now)
    )
    return PinOut(
        pin=passcodes.pin(secret, step),
        expires_at=ends,
        valid_for_s=int((ends - now).total_seconds()),
        step_s=passcodes.STEP_S,
    )


class ValidateRequest(ApiModel):
    code: str | None = Field(default=None, description="QR content: online token or offline code.")
    pin: str | None = Field(default=None, examples=["481906"])
    member_number: str | None = Field(
        default=None, examples=["JD 1048 2231"], description="Needed with a PIN."
    )
    gym_id: str = Field(examples=["wigan"], description="The gym the gate belongs to.")


class ValidateResponse(ApiModel):
    valid: bool = Field(examples=[True])
    member_name: str = Field(examples=["Alex Morgan"])
    message: str = Field(examples=["Welcome in, Alex."])
    visit_id: int = Field(examples=[412])
    method: str = Field(examples=["online"], description="online | offline | pin")


@router.post(
    "/validate",
    response_model=ValidateResponse,
    summary="Gate check",
    description="What a gate or keypad calls. Accepts an online token, an offline code or a "
    "PIN with member number. Each code works once (`code_used`, 409) and online tokens expire "
    "after 30 seconds (`code_expired`, 410). A valid scan records a visit, which feeds "
    "Progress. No member auth: in production this is called by gate hardware with its own key.",
    responses=responses(400, 403, 404, 409, 410),
)
def validate(body: ValidateRequest, session: SessionDep, settings: SettingsDep):
    gym = session.get(Gym, body.gym_id)
    if gym is None:
        raise not_found("Gym")
    now = clock.now()
    now_unix = passcodes.unix(now)
    try:
        if body.code and body.code.startswith("p1."):
            parsed = passcodes.parse_online(settings.secret_key, body.code)
            if (parsed.exp or 0) < now_unix:
                raise passcodes.CodeError(
                    "code_expired", "This code has expired. Show a fresh one.", 410
                )
            member = session.get(Member, parsed.member_id)
            jti, method = parsed.jti, "online"
        elif body.code and body.code.startswith("o1."):
            device_id, step, mac = passcodes.parse_offline(body.code)
            device = session.get(DeviceSession, device_id)
            if device is None or device.revoked_at is not None or not device.pass_secret:
                raise passcodes.CodeError("invalid_code", "This device is signed out.")
            current = passcodes.time_step(now)
            if abs(step - current) > 1:
                raise passcodes.CodeError(
                    "code_expired", "This code has expired. Show a fresh one.", 410
                )
            expected = passcodes.offline_code(device.pass_secret, device_id, step)
            if not hmac.compare_digest(expected, body.code):
                raise passcodes.CodeError("invalid_code", "This pass code isn't valid.")
            member = session.get(Member, device.member_id)
            jti, method = f"o:{device_id}:{step}", "offline"
        elif body.pin and body.member_number:
            member = session.exec(
                select(Member).where(Member.member_number == body.member_number.strip())
            ).first()
            if member is None:
                raise passcodes.CodeError("invalid_code", "Check the member number.")
            current = passcodes.time_step(now)
            match = None
            devices = session.exec(
                select(DeviceSession).where(
                    DeviceSession.member_id == member.id,
                    DeviceSession.revoked_at.is_(None),  # type: ignore[union-attr]
                    DeviceSession.pass_secret.is_not(None),  # type: ignore[union-attr]
                )
            ).all()
            for d in devices:
                for s in (current, current - 1):
                    if hmac.compare_digest(passcodes.pin(d.pass_secret or "", s), body.pin):
                        match = (d, s)
            if match is None:
                raise passcodes.CodeError("invalid_code", "That PIN didn't work.")
            jti, method = f"pin:{member.id}:{match[1]}", "pin"
        else:
            raise passcodes.CodeError("missing_code", "Send a code, or a PIN with member number.")
    except passcodes.CodeError as err:
        raise ApiError(err.status, err.code, err.message) from err

    if member is None or member.deleted_at is not None:
        raise ApiError(400, "invalid_code", "This pass code isn't valid.")
    if session.get(UsedPassCode, jti) is not None:
        raise ApiError(409, "code_used", "This code has already been used.")
    _require_access(session, member)
    session.add(UsedPassCode(id=jti, member_id=member.id or 0, used_at=now))
    visit = Visit(member_id=member.id or 0, gym_id=gym.id, checked_in_at=now)
    session.add(visit)
    session.commit()
    session.refresh(visit)
    first = member.full_name.split()[0]
    return ValidateResponse(
        valid=True,
        member_name=member.full_name,
        message=f"Welcome in, {first}.",
        visit_id=visit.id or 0,
        method=method,
    )
