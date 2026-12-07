"""The member's own account. Screens: Profile, Details, Devices, Privacy, DeleteAccount."""

from __future__ import annotations

from datetime import date
from typing import Any

from fastapi import APIRouter, Body
from pydantic import EmailStr, Field
from sqlmodel import SQLModel, delete, select

from .. import clock
from ..dates import nice_date
from ..errors import bad_request, conflict, not_found, responses
from ..models import (
    Booking,
    CashTransaction,
    DeviceSession,
    FeedbackItem,
    Freeze,
    Gym,
    Member,
    Membership,
    Notification,
    NotificationPrefs,
    Payment,
    PaymentMethod,
    PrivacyPrefs,
    QuietAlert,
    Rating,
    Referral,
    RewardsAccount,
    SupportMessage,
    Visit,
    WaitlistEntry,
)
from ..schemas_common import ApiModel, OkResponse, UtcDateTime
from ..security import CurrentDep, SessionDep
from ..services.validation import check_dob, clean_name, clean_uk_mobile, field_error

router = APIRouter(prefix="/members/me", tags=["Member"])


class GymRef(ApiModel):
    id: str = Field(examples=["wigan"])
    name: str = Field(examples=["Wigan"])


class EmergencyContact(ApiModel):
    name: str | None = Field(default=None, examples=["Sam Morgan"])
    relation: str | None = Field(default=None, examples=["Partner"])
    phone: str | None = Field(default=None, examples=["07700 900456"])


class MemberProfile(ApiModel):
    id: int = Field(examples=[1])
    full_name: str = Field(examples=["Alex Morgan"])
    first_name: str = Field(examples=["Alex"])
    initials: str = Field(examples=["AM"])
    email: str = Field(examples=["alex@example.com"])
    mobile: str | None = Field(examples=["07700 900123"])
    date_of_birth: date | None = Field(examples=["1994-03-14"])
    date_of_birth_label: str | None = Field(examples=["14 March 1994"])
    address: str | None = Field(examples=["12 Example Street, Wigan WN1 1AA"])
    emergency_contact: EmergencyContact
    member_number: str = Field(examples=["JD 1048 2231"])
    home_gym: GymRef
    referral_code: str = Field(examples=["ALEX-7Q2K"])
    weekly_goal: int = Field(examples=[4])
    marketing_opt_in: bool
    face_id_enabled: bool
    wallet_enabled: bool
    setup_done: bool


def initials(name: str) -> str:
    parts = [p for p in name.split() if p]
    return "".join(p[0] for p in parts[:2]).upper() or "?"


def profile(session, m: Member) -> MemberProfile:
    gym = session.get(Gym, m.home_gym_id)
    return MemberProfile(
        id=m.id or 0,
        full_name=m.full_name,
        first_name=m.full_name.split()[0],
        initials=initials(m.full_name),
        email=m.email,
        mobile=m.mobile,
        date_of_birth=m.date_of_birth,
        date_of_birth_label=nice_date(m.date_of_birth, year=True) if m.date_of_birth else None,
        address=m.address,
        emergency_contact=EmergencyContact(
            name=m.emergency_name, relation=m.emergency_relation, phone=m.emergency_phone
        ),
        member_number=m.member_number,
        home_gym=GymRef(id=gym.id, name=gym.town) if gym else GymRef(id=m.home_gym_id, name=""),
        referral_code=m.referral_code,
        weekly_goal=m.weekly_goal,
        marketing_opt_in=m.marketing_opt_in,
        face_id_enabled=m.face_id_enabled,
        wallet_enabled=m.wallet_enabled,
        setup_done=m.setup_done,
    )


@router.get(
    "",
    response_model=MemberProfile,
    summary="My profile",
    description="Everything the Profile and Personal details screens show about the member.",
    responses=responses(401),
)
def get_me(cur: CurrentDep, session: SessionDep):
    return profile(session, cur.member)


class MemberUpdate(ApiModel):
    full_name: str | None = Field(default=None, examples=["Alex Morgan"])
    email: EmailStr | None = Field(default=None, examples=["alex@example.com"])
    mobile: str | None = Field(default=None, examples=["07700 900123"])
    date_of_birth: date | None = Field(default=None, examples=["1994-03-14"])
    address: str | None = Field(default=None, examples=["12 Example Street, Wigan WN1 1AA"])
    emergency_contact: EmergencyContact | None = None
    weekly_goal: int | None = Field(default=None, ge=1, le=7, examples=[4])
    marketing_opt_in: bool | None = None
    face_id_enabled: bool | None = None


@router.patch(
    "",
    response_model=MemberProfile,
    summary="Update my details",
    description="Partial update. Only fields that are sent change. Each field is validated "
    "and errors name the field in `details.fields`. Screen: Details.",
    responses=responses(401, 409, 422),
)
def patch_me(body: MemberUpdate, cur: CurrentDep, session: SessionDep):
    m = cur.member
    data = body.model_dump(exclude_unset=True)
    if "full_name" in data:
        m.full_name = clean_name(data["full_name"])
    if "email" in data and data["email"]:
        email = str(data["email"]).lower()
        other = session.exec(select(Member).where(Member.email == email)).first()
        if other and other.id != m.id:
            raise conflict("email_in_use", "That email belongs to another member.")
        m.email = email
    if "mobile" in data and data["mobile"]:
        m.mobile = clean_uk_mobile(data["mobile"])
    if data.get("date_of_birth"):
        m.date_of_birth = check_dob(data["date_of_birth"])
    if "address" in data:
        addr = " ".join((data["address"] or "").split())
        if addr and len(addr) < 6:
            raise field_error("address", "Enter your full address.")
        m.address = addr or None
    if body.emergency_contact is not None:
        ec = body.emergency_contact
        if ec.phone:
            ec.phone = clean_uk_mobile(ec.phone, "emergency_contact.phone")
        if ec.name:
            ec.name = clean_name(ec.name, "emergency_contact.name")
        m.emergency_name, m.emergency_relation, m.emergency_phone = ec.name, ec.relation, ec.phone
    for key in ("weekly_goal", "marketing_opt_in", "face_id_enabled"):
        if key in data and data[key] is not None:
            setattr(m, key, data[key])
    session.add(m)
    session.commit()
    session.refresh(m)
    return profile(session, m)


class DeviceOut(ApiModel):
    id: int = Field(examples=[7])
    name: str = Field(examples=["iPhone"])
    kind: str = Field(examples=["phone"], description="phone | tablet | watch")
    platform: str = Field(examples=["ios"])
    detail: str = Field(examples=["Wigan · active now"])
    last_active_at: UtcDateTime
    stale: bool = Field(examples=[False], description="Not used for over 30 days.")
    current: bool = Field(examples=[True], description="The device making this request.")


def _ago(seconds: float) -> str:
    if seconds < 15 * 60:
        return "active now"
    if seconds < 24 * 3600:
        return "today"
    days = int(seconds // 86400)
    if days < 30:
        return f"{days} day{'s' if days != 1 else ''} ago"
    months = days // 30
    return f"Last active {months} month{'s' if months != 1 else ''} ago"


@router.get(
    "/devices",
    response_model=list[DeviceOut],
    summary="Signed-in devices",
    description="Every device with an active session, this one first. Screen: Devices.",
    responses=responses(401),
)
def devices(cur: CurrentDep, session: SessionDep):
    now = clock.now()
    rows = session.exec(
        select(DeviceSession).where(
            DeviceSession.member_id == cur.member.id,
            DeviceSession.revoked_at.is_(None),  # type: ignore[union-attr]
        )
    ).all()
    out = []
    for d in rows:
        age = (now - d.last_active_at).total_seconds()
        ago = _ago(age)
        detail = ago if ago.startswith("Last") else f"{d.location} · {ago}"
        out.append(
            DeviceOut(
                id=d.id or 0,
                name=d.name,
                kind=d.kind,
                platform=d.platform,
                detail=detail,
                last_active_at=d.last_active_at,
                stale=age > 30 * 86400,
                current=d.id == cur.device.id,
            )
        )
    out.sort(key=lambda d: (not d.current, d.kind != "watch", -d.last_active_at.timestamp()))
    return out


@router.delete(
    "/devices/{device_id}",
    response_model=OkResponse,
    summary="Sign out a device",
    description="Ends one device's session. Signing out the current device logs you out.",
    responses=responses(401, 404),
)
def delete_device(device_id: int, cur: CurrentDep, session: SessionDep):
    d = session.get(DeviceSession, device_id)
    if d is None or d.member_id != cur.member.id or d.revoked_at is not None:
        raise not_found("Device")
    d.revoked_at = clock.now()
    d.access_hash = d.refresh_hash = None
    session.add(d)
    session.commit()
    return OkResponse(message=f"Signed out of {d.name}.")


class ExportResponse(ApiModel):
    filename: str = Field(examples=["jd-gyms-data-2026-12-07.json"])
    generated_at: UtcDateTime
    data: dict[str, Any] = Field(description="Everything held about the member.")


def _rows(session, model: type[SQLModel], member_id: int) -> list[dict[str, Any]]:
    stmt = select(model).where(model.member_id == member_id)  # type: ignore[attr-defined]
    hidden = {"access_hash", "refresh_hash", "pass_secret", "code", "token"}
    out = []
    for row in session.exec(stmt).all():
        out.append({k: v for k, v in row.model_dump(mode="json").items() if k not in hidden})
    return out


@router.post(
    "/export",
    response_model=ExportResponse,
    summary="Download my data",
    description="Builds a JSON copy of everything held about the member (secrets excluded). "
    "The app saves it and opens the share sheet. Screen: Privacy.",
    responses=responses(401),
)
def export(cur: CurrentDep, session: SessionDep):
    m = cur.member
    mid = m.id or 0
    data: dict[str, Any] = {"profile": profile(session, m).model_dump(mode="json")}
    for key, model in [
        ("membership", Membership),
        ("freezes", Freeze),
        ("payments", Payment),
        ("payment_method", PaymentMethod),
        ("visits", Visit),
        ("bookings", Booking),
        ("waitlist", WaitlistEntry),
        ("ratings", Rating),
        ("jd_cash", CashTransaction),
        ("rewards", RewardsAccount),
        ("referrals", Referral),
        ("notifications", Notification),
        ("notification_preferences", NotificationPrefs),
        ("privacy_preferences", PrivacyPrefs),
        ("support_messages", SupportMessage),
        ("feedback", FeedbackItem),
        ("devices", DeviceSession),
    ]:
        data[key] = _rows(session, model, mid)
    now = clock.now()
    return ExportResponse(
        filename=f"jd-gyms-data-{clock.today().isoformat()}.json", generated_at=now, data=data
    )


class DeleteRequest(ApiModel):
    confirm: str = Field(examples=["DELETE"], description="Must be exactly DELETE.")


@router.delete(
    "",
    response_model=OkResponse,
    summary="Delete my account",
    description="Permanently deletes the account. Blocked with `membership_active` (409) "
    'until the membership is cancelled. Requires `confirm: "DELETE"`. Payment records the '
    "law requires are kept against an anonymised member. Screen: DeleteAccount.",
    responses=responses(400, 401, 409),
)
def delete_me(cur: CurrentDep, session: SessionDep, body: DeleteRequest = Body(...)):
    if body.confirm != "DELETE":
        raise bad_request("confirmation_required", "Type DELETE to confirm.")
    m = cur.member
    mid = m.id or 0
    ms = session.exec(select(Membership).where(Membership.member_id == mid)).first()
    if ms is not None and ms.status == "active":
        raise conflict(
            "membership_active", "Your membership is active. Cancel it first, then delete."
        )
    for model in (
        Visit,
        Booking,
        WaitlistEntry,
        Rating,
        CashTransaction,
        Referral,
        Notification,
        NotificationPrefs,
        PrivacyPrefs,
        SupportMessage,
        FeedbackItem,
        QuietAlert,
        PaymentMethod,
        RewardsAccount,
        Freeze,
    ):
        session.exec(delete(model).where(model.member_id == mid))  # type: ignore[attr-defined]
    now = clock.now()
    for d in session.exec(select(DeviceSession).where(DeviceSession.member_id == mid)).all():
        d.revoked_at = now
        d.access_hash = d.refresh_hash = None
        session.add(d)
    m.full_name = "Deleted member"
    m.email = f"deleted-{mid}@invalid.example"
    m.mobile = m.address = m.date_of_birth = None
    m.emergency_name = m.emergency_relation = m.emergency_phone = None
    m.deleted_at = now
    session.add(m)
    session.commit()
    return OkResponse(message="Your account has been deleted.")
