"""Class booking rules.

* Capacity: a class holds `capacity` bookings. A space offered to someone on the waitlist is held
  for them while the offer is open.
* Waitlist order: first come, first served (by when they joined).
* When a space frees up it is offered to the next person for 15 minutes. If they pass or the
  offer expires, it goes to the next person.
* Free cancellation until 2 hours before the start. Later cancellations are still allowed and
  are recorded as late.
"""

from __future__ import annotations

from dataclasses import dataclass
from datetime import date, datetime, timedelta

from sqlmodel import Session, func, select

from .. import clock
from ..models import Booking, ClassSession, Notification, WaitlistEntry

OFFER_TTL = timedelta(minutes=15)
FREE_CANCEL_BEFORE = timedelta(hours=2)
REMINDER_BEFORE = timedelta(minutes=60)


@dataclass
class Counts:
    booked: int
    offered: int
    waiting: int

    def spaces_left(self, capacity: int) -> int:
        return max(0, capacity - self.booked - self.offered)


def counts(session: Session, cls: ClassSession) -> Counts:
    booked = session.exec(
        select(func.count())
        .select_from(Booking)
        .where(Booking.class_id == cls.id, Booking.status == "booked")
    ).one()
    rows = session.exec(
        select(WaitlistEntry.status, func.count())
        .where(WaitlistEntry.class_id == cls.id)
        .where(WaitlistEntry.status.in_(["waiting", "offered"]))  # type: ignore[attr-defined]
        .group_by(WaitlistEntry.status)
    ).all()
    by = dict(rows)
    return Counts(booked=booked, offered=by.get("offered", 0), waiting=by.get("waiting", 0))


def ends_at(cls: ClassSession) -> datetime:
    return cls.starts_at + timedelta(minutes=cls.duration_min)


def free_cancel_until(cls: ClassSession) -> datetime:
    return cls.starts_at - FREE_CANCEL_BEFORE


def queue(session: Session, cls: ClassSession) -> list[WaitlistEntry]:
    return list(
        session.exec(
            select(WaitlistEntry)
            .where(
                WaitlistEntry.class_id == cls.id,
                WaitlistEntry.status.in_(["waiting", "offered"]),  # type: ignore[attr-defined]
            )
            .order_by(WaitlistEntry.created_at, WaitlistEntry.id)
        ).all()
    )


def position(session: Session, entry: WaitlistEntry) -> int:
    cls = session.get(ClassSession, entry.class_id)
    assert cls is not None
    for i, e in enumerate(queue(session, cls), start=1):
        if e.id == entry.id:
            return i
    return 0


def process_waitlist(session: Session, cls: ClassSession) -> None:
    """Expire stale offers, then offer free spaces to the next people waiting."""
    now = clock.now()
    changed = False
    for e in queue(session, cls):
        if e.status == "offered" and e.offer_expires_at and e.offer_expires_at <= now:
            e.status = "expired"
            session.add(e)
            changed = True
    if changed:
        session.commit()
    if cls.starts_at <= now:
        return
    c = counts(session, cls)
    free = c.spaces_left(cls.capacity)
    if free <= 0:
        return
    for e in queue(session, cls):
        if free <= 0:
            break
        if e.status != "waiting":
            continue
        e.status = "offered"
        e.offered_at = now
        e.offer_expires_at = min(now + OFFER_TTL, cls.starts_at)
        session.add(e)
        free -= 1
        local = clock.to_local(cls.starts_at)
        session.add(
            Notification(
                member_id=e.member_id,
                kind="spot_offered",
                title="A space opened up",
                body=f"{cls.name} at {local:%H:%M}. Claim it within 15 minutes.",
                created_at=now,
                route=f"/waitlist/{e.id}/offer",
            )
        )
    session.commit()


def next_spot_label(session: Session, cls: ClassSession) -> str | None:
    if cls.space_label != "bikes":
        return None
    taken = {
        b.spot_label
        for b in session.exec(
            select(Booking).where(Booking.class_id == cls.id, Booking.status == "booked")
        ).all()
    }
    for n in range(1, cls.capacity + 1):
        label = f"bike {n}"
        if label not in taken:
            return label
    return None


def day_label(d: date) -> str:
    today = clock.today()
    if d == today:
        return "Today"
    if d == today + timedelta(days=1):
        return "Tomorrow"
    return f"{d:%a} {d.day} {d:%b}"


def part_of_day(local: datetime) -> str:
    if local.hour < 12:
        return "morning"
    if local.hour < 17:
        return "daytime"
    return "evening"
