"""Can this member get in today? Shared by the pass, the gate and class booking."""

from __future__ import annotations

from dataclasses import dataclass
from datetime import date

from sqlmodel import Session, select

from .. import clock
from ..dates import nice_date
from ..models import Freeze, Member, Membership, Payment


@dataclass
class Access:
    allowed: bool
    status: str  # active | cancelled | payment_failed | frozen | ended | none
    label: str  # short, ready to show
    until: date | None = None


def membership_for(session: Session, member_id: int) -> Membership | None:
    ms = session.exec(select(Membership).where(Membership.member_id == member_id)).first()
    if ms is not None:
        settle(session, ms)
    return ms


def settle(session: Session, ms: Membership) -> None:
    """Apply time-based transitions lazily: a cancelled membership ends after its paid period."""
    today = clock.today()
    if ms.status == "cancelled" and ms.ends_on is not None and today > ms.ends_on:
        ms.status = "ended"
        session.add(ms)
        session.commit()


def active_freeze(session: Session, member_id: int, on: date | None = None) -> Freeze | None:
    on = on or clock.today()
    rows = session.exec(
        select(Freeze).where(Freeze.member_id == member_id, Freeze.status == "booked")
    ).all()
    return next((f for f in rows if f.starts_on <= on < f.ends_on), None)


def booked_freeze(session: Session, member_id: int) -> Freeze | None:
    """A booked freeze that has not finished yet (upcoming or in progress)."""
    today = clock.today()
    rows = session.exec(
        select(Freeze).where(Freeze.member_id == member_id, Freeze.status == "booked")
    ).all()
    return next((f for f in rows if f.ends_on > today), None)


def access_for(session: Session, member: Member, on: date | None = None) -> Access:
    on = on or clock.today()
    ms = membership_for(session, member.id or 0)
    if ms is None:
        return Access(False, "none", "No membership")
    if ms.status == "ended" or (ms.ends_on and on > ms.ends_on):
        return Access(False, "ended", "Membership ended")
    if active_freeze(session, member.id or 0, on):
        return Access(False, "frozen", "Frozen")
    if ms.payment_failed_id is not None:
        failed = session.get(Payment, ms.payment_failed_id)
        if failed is not None and failed.status == "failed":
            if ms.grace_until and on > ms.grace_until:
                return Access(False, "payment_failed", "Payment needed")
            until = ms.grace_until
            return Access(True, "payment_failed", f"Works until {_short(until)}", until)
    if ms.status == "cancelled":
        return Access(True, "cancelled", f"Works until {nice_date(ms.ends_on)}", ms.ends_on)
    return Access(True, "active", "Active")


def _short(d: date | None) -> str:
    return f"{d.day} {d.strftime('%b')}" if d else ""
