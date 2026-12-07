"""What the app may use. Screen: Privacy."""

from __future__ import annotations

from fastapi import APIRouter
from pydantic import Field
from sqlmodel import select

from ..models import DeviceSession, PrivacyPrefs
from ..schemas_common import ApiModel
from ..security import CurrentDep, SessionDep

router = APIRouter(tags=["Privacy"])


class PrivacyPrefsIn(ApiModel):
    visit_history: bool = Field(examples=[True], description="Powers Progress and streaks.")
    personalised_offers: bool = Field(examples=[False], description="Uses JD Status activity.")
    location: bool = Field(examples=[True], description="Only for the gym finder.")


class PrivacyPrefsOut(PrivacyPrefsIn):
    devices_label: str = Field(examples=["This iPhone and 1 Apple Watch"])


def _prefs(session, member_id: int) -> PrivacyPrefs:
    p = session.get(PrivacyPrefs, member_id)
    if p is None:
        p = PrivacyPrefs(member_id=member_id)
        session.add(p)
        session.commit()
    return p


def _devices_label(session, cur) -> str:
    rows = session.exec(
        select(DeviceSession).where(
            DeviceSession.member_id == cur.member.id,
            DeviceSession.revoked_at.is_(None),  # type: ignore[union-attr]
        )
    ).all()
    others = [d for d in rows if d.id != cur.device.id]
    this = f"This {cur.device.name}"
    if not others:
        return this
    watches = [d for d in others if d.kind == "watch"]
    rest = len(others) - len(watches)
    parts = []
    if watches:
        parts.append(f"{len(watches)} {watches[0].name if len(watches) == 1 else 'watches'}")
    if rest:
        parts.append(f"{rest} other device{'s' if rest != 1 else ''}")
    return f"{this} and " + " and ".join(parts)


def _out(session, cur, p: PrivacyPrefs) -> PrivacyPrefsOut:
    return PrivacyPrefsOut(
        visit_history=p.visit_history,
        personalised_offers=p.personalised_offers,
        location=p.location,
        devices_label=_devices_label(session, cur),
    )


@router.get(
    "/privacy-preferences",
    response_model=PrivacyPrefsOut,
    summary="Privacy preferences",
    description="What the app may use, plus a summary of signed-in devices. Screen: Privacy.",
)
def get_privacy(cur: CurrentDep, session: SessionDep):
    return _out(session, cur, _prefs(session, cur.member.id or 0))


@router.put(
    "/privacy-preferences",
    response_model=PrivacyPrefsOut,
    summary="Save privacy preferences",
    description="Replaces the preferences. Turning off visit history hides Progress. Screen: "
    "Privacy.",
)
def put_privacy(body: PrivacyPrefsIn, cur: CurrentDep, session: SessionDep):
    p = _prefs(session, cur.member.id or 0)
    p.visit_history = body.visit_history
    p.personalised_offers = body.personalised_offers
    p.location = body.location
    session.add(p)
    session.commit()
    return _out(session, cur, p)
