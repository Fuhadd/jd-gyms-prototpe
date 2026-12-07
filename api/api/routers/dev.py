"""Demo controls, used by the hidden demo panel in Settings. Dev mode only (404 otherwise)."""

from __future__ import annotations

from datetime import timedelta

from fastapi import APIRouter, Depends, Request
from pydantic import Field
from sqlmodel import select

from .. import clock
from ..errors import ApiError, conflict, not_found
from ..models import Booking, ClassSession, Gym, Notification, QuietAlert, WaitlistEntry
from ..schemas_common import ApiModel
from ..security import CurrentDep, SessionDep
from ..services import billing, occupancy
from ..services import classes as rules
from ..services.access import membership_for


def dev_only(request: Request) -> None:
    if not request.app.state.settings.dev_mode:
        raise ApiError(404, "not_found", "Not Found")


router = APIRouter(prefix="/dev", tags=["Dev"], dependencies=[Depends(dev_only)])


class DevResult(ApiModel):
    message: str = Field(examples=["Done."])
    route: str | None = Field(default=None, examples=["/waitlist/41/offer"])


@router.post(
    "/reset",
    response_model=DevResult,
    summary="Reset demo data",
    description="Drops everything and re-runs the seed. All sessions end, so sign in again.",
)
def reset():
    from ..seed import reset_and_seed

    stats = reset_and_seed()
    return DevResult(message=f"Demo data reset ({stats['classes']} classes).", route="/welcome")


@router.post(
    "/waitlist-offer",
    response_model=DevResult,
    summary="Trigger a waitlist offer",
    description="Frees a space on the next class the member is waitlisted for and offers it "
    "to them (people ahead of them pass). Creates the 'A space opened up' notification.",
)
def waitlist_offer(cur: CurrentDep, session: SessionDep):
    now = clock.now()
    entry = None
    rows = session.exec(
        select(WaitlistEntry, ClassSession)
        .join(ClassSession, ClassSession.id == WaitlistEntry.class_id)
        .where(
            WaitlistEntry.member_id == cur.member.id,
            WaitlistEntry.status.in_(["waiting", "offered"]),  # type: ignore[attr-defined]
            ClassSession.starts_at > now + timedelta(minutes=20),
        )
        .order_by(ClassSession.starts_at)
    ).all()
    if rows:
        entry, cls = rows[0]
    else:  # join the next full class first
        for c in session.exec(
            select(ClassSession)
            .where(
                ClassSession.gym_id == cur.member.home_gym_id,
                ClassSession.starts_at > now + timedelta(minutes=20),
            )
            .order_by(ClassSession.starts_at)
        ).all():
            if (
                rules.counts(session, c).spaces_left(c.capacity) == 0
                and not session.exec(
                    select(Booking).where(
                        Booking.class_id == c.id,
                        Booking.member_id == cur.member.id,
                        Booking.status == "booked",
                    )
                ).first()
            ):
                entry = WaitlistEntry(
                    member_id=cur.member.id or 0, class_id=c.id or 0, created_at=now
                )
                session.add(entry)
                session.commit()
                session.refresh(entry)
                cls = c
                break
    if entry is None:
        raise conflict("no_full_class", "No full class to waitlist for. Try tomorrow's timetable.")
    if entry.status == "offered":
        return DevResult(message="Offer already open.", route=f"/waitlist/{entry.id}/offer")
    for e in rules.queue(session, cls):
        if e.id == entry.id:
            break
        e.status = "passed"
        session.add(e)
    session.commit()
    if rules.counts(session, cls).spaces_left(cls.capacity) == 0:
        b = session.exec(
            select(Booking).where(
                Booking.class_id == cls.id,
                Booking.status == "booked",
                Booking.member_id != cur.member.id,
            )
        ).first()
        if b is None:
            raise conflict("no_booking", "Couldn't free a space.")
        b.status = "cancelled"
        b.cancelled_at = now
        session.add(b)
        session.commit()
    rules.process_waitlist(session, cls)
    return DevResult(message=f"Space offered on {cls.name}.", route=f"/waitlist/{entry.id}/offer")


@router.post(
    "/quiet",
    response_model=DevResult,
    summary="Trigger a quiet-gym alert",
    description="Drops the home gym to a quiet level for 10 minutes and fires quiet alerts. "
    "Creates an alert first if the member hasn't asked for one.",
)
def quiet(cur: CurrentDep, session: SessionDep):
    gym = session.get(Gym, cur.member.home_gym_id)
    if gym is None:
        raise not_found("Gym")
    active = session.exec(
        select(QuietAlert).where(
            QuietAlert.member_id == cur.member.id,
            QuietAlert.gym_id == gym.id,
            QuietAlert.active.is_(True),  # type: ignore[attr-defined]
        )
    ).first()
    if active is None:
        session.add(
            QuietAlert(
                member_id=cur.member.id or 0,
                gym_id=gym.id,
                threshold=round(gym.capacity * 0.35),
                created_at=clock.now(),
            )
        )
        session.commit()
    occupancy.make_quiet(session, gym)
    return DevResult(
        message=f"{gym.town} is quiet: {gym.current_count} in.", route=f"/gyms/{gym.id}/live"
    )


@router.post(
    "/fail-payment",
    response_model=DevResult,
    summary="Trigger a failed payment",
    description="Marks the latest monthly payment as failed. Home shows the PaymentFailed "
    "variant until it's retried.",
)
def fail_payment(cur: CurrentDep, session: SessionDep, request: Request):
    ms = membership_for(session, cur.member.id or 0)
    if ms is None:
        raise not_found("Membership")
    p = billing.fail_latest_payment(session, ms, request.app.state.settings.payment_grace_days)
    session.add(
        Notification(
            member_id=cur.member.id or 0,
            kind="payment",
            title="Payment didn't go through",
            body="Your pass still works while you sort it.",
            created_at=clock.now(),
            route="/home",
        )
    )
    session.commit()
    return DevResult(message=f"Payment of {p.taken_on} failed.", route="/home")


@router.post(
    "/end-class",
    response_model=DevResult,
    summary="Fast-forward a class to ended",
    description="Moves the member's next booked class so it ended a minute ago, which makes "
    "/ratings/pending return it and creates a 'How was it?' notification.",
)
def end_class(cur: CurrentDep, session: SessionDep):
    now = clock.now()
    row = session.exec(
        select(Booking, ClassSession)
        .join(ClassSession, ClassSession.id == Booking.class_id)
        .where(
            Booking.member_id == cur.member.id,
            Booking.status == "booked",
            ClassSession.starts_at > now,
        )
        .order_by(ClassSession.starts_at)
    ).first()
    if row is None:
        raise conflict("no_booking", "Book a class first.")
    _, cls = row
    cls.starts_at = now - timedelta(minutes=cls.duration_min + 1)
    session.add(cls)
    session.add(
        Notification(
            member_id=cur.member.id or 0,
            kind="rate",
            title=f"How was {cls.name}?",
            body="Tap to rate it. Coaches see ratings, never your name.",
            created_at=now,
            route=f"/classes/{cls.id}/rate",
        )
    )
    session.commit()
    return DevResult(message=f"{cls.name} has ended.", route=f"/classes/{cls.id}/rate")
