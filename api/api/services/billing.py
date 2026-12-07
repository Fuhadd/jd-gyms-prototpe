"""Membership money rules.

* Payments are taken on the billing day each month.
* A freeze lasts 1 to 3 months, starts on the next billing date and nothing is charged while
  frozen. Billing resumes on the day the freeze ends.
* Cancelling ends the membership at the end of the paid period, with nothing more to pay.
* A failed payment keeps the pass working for a grace period while the member sorts it out.
"""

from __future__ import annotations

from dataclasses import dataclass
from datetime import date, datetime, time, timedelta

from sqlmodel import Session, select

from .. import clock
from ..dates import add_months, nice_date
from ..errors import bad_request, conflict
from ..models import Booking, ClassSession, Freeze, Membership, Payment
from ..schemas_common import format_pence
from .access import booked_freeze

MIN_FREEZE, MAX_FREEZE = 1, 3


@dataclass
class FreezePlan:
    months: int
    starts_on: date
    ends_on: date  # first day back (billing resumes)
    pass_until: date  # last day the pass works before the freeze


def plan_freeze(ms: Membership, months: int) -> FreezePlan:
    if not MIN_FREEZE <= months <= MAX_FREEZE:
        raise bad_request("invalid_freeze_length", "You can freeze for 1 to 3 months.")
    start = ms.next_billing_date
    return FreezePlan(months, start, add_months(start, months), start - timedelta(days=1))


def next_payment_date(session: Session, ms: Membership) -> date | None:
    """The next date money is taken, skipping a booked freeze. None when cancelled."""
    if ms.status != "active":
        return None
    d = ms.next_billing_date
    f = booked_freeze(session, ms.member_id)
    if f is not None and f.starts_on <= d < f.ends_on:
        return f.ends_on
    return d


def book_freeze(session: Session, ms: Membership, months: int, streak: int | None) -> Freeze:
    if ms.status != "active":
        raise conflict("membership_not_active", "You can only freeze an active membership.")
    if booked_freeze(session, ms.member_id) is not None:
        raise conflict("freeze_exists", "You already have a freeze booked. Change or undo it.")
    plan = plan_freeze(ms, months)
    f = Freeze(
        member_id=ms.member_id,
        months=months,
        starts_on=plan.starts_on,
        ends_on=plan.ends_on,
        created_at=clock.now(),
        streak_at_start=streak,
    )
    session.add(f)
    session.commit()
    session.refresh(f)
    return f


def undo_freeze(session: Session, ms: Membership) -> Freeze:
    f = booked_freeze(session, ms.member_id)
    if f is None:
        raise conflict("no_freeze", "There's no freeze to undo.")
    f.status = "cancelled"
    session.add(f)
    session.commit()
    return f


def cancel(session: Session, ms: Membership, reason: str | None) -> Membership:
    if ms.status != "active":
        raise conflict("already_cancelled", "Your membership is already cancelled.")
    ms.status = "cancelled"
    ms.cancelled_at = clock.now()
    ms.cancel_reason = reason
    ms.ends_on = ms.paid_until
    ms.pending_plan_id = ms.pending_plan_from = None
    f = booked_freeze(session, ms.member_id)
    if f is not None:
        f.status = "cancelled"
        session.add(f)
    # Free up class spaces after the last day.
    end = clock.from_local(_day_after(ms.paid_until))
    rows = session.exec(
        select(Booking, ClassSession)
        .join(ClassSession, ClassSession.id == Booking.class_id)
        .where(
            Booking.member_id == ms.member_id,
            Booking.status == "booked",
            ClassSession.starts_at >= end,
        )
    ).all()
    for b, _ in rows:
        b.status = "cancelled"
        b.cancelled_at = clock.now()
        session.add(b)
    session.add(ms)
    session.commit()
    return ms


def _day_after(d: date) -> datetime:
    return datetime.combine(d + timedelta(days=1), time(0, 0))


def rejoin(session: Session, ms: Membership) -> Membership:
    today = clock.today()
    if ms.status == "active":
        raise conflict("already_active", "Your membership is already active.")
    if ms.status == "cancelled":
        ms.status = "active"
        ms.ends_on = ms.cancelled_at = ms.cancel_reason = None
    else:  # ended: start again from today
        ms.status = "active"
        ms.ends_on = ms.cancelled_at = ms.cancel_reason = None
        ms.billing_day = min(today.day, 28)
        ms.next_billing_date = add_months(today.replace(day=ms.billing_day), 1)
        ms.paid_until = ms.next_billing_date - timedelta(days=1)
        session.add(
            Payment(
                member_id=ms.member_id,
                taken_on=today,
                amount_pence=ms.price_pence or 0,
                status="paid",
                description="Rejoined",
                created_at=clock.now(),
            )
        )
    session.add(ms)
    session.commit()
    return ms


def fail_latest_payment(session: Session, ms: Membership, grace_days: int) -> Payment:
    """Dev trigger: the latest monthly payment bounced."""
    latest = session.exec(
        select(Payment)
        .where(Payment.member_id == ms.member_id, Payment.status == "paid", Payment.note.is_(None))  # type: ignore[union-attr]
        .order_by(Payment.taken_on.desc(), Payment.id.desc())  # type: ignore[attr-defined]
    ).first()
    if latest is None:
        raise conflict("no_payment", "No payment to fail.")
    latest.status = "failed"
    ms.payment_failed_id = latest.id
    ms.grace_until = latest.taken_on + timedelta(days=grace_days)
    if ms.grace_until < clock.today():
        ms.grace_until = clock.today() + timedelta(days=grace_days)
    session.add(latest)
    session.add(ms)
    session.commit()
    return latest


def retry_failed(session: Session, ms: Membership, method_label: str) -> Payment:
    if ms.payment_failed_id is None:
        raise conflict("nothing_to_retry", "There's no failed payment to retry.")
    failed = session.get(Payment, ms.payment_failed_id)
    if failed is None:
        raise conflict("nothing_to_retry", "There's no failed payment to retry.")
    failed.note = "retried"
    paid = Payment(
        member_id=ms.member_id,
        taken_on=clock.today(),
        amount_pence=failed.amount_pence,
        status="paid",
        description=f"{failed.description} (retry)",
        method_label=method_label,
        created_at=clock.now(),
    )
    ms.payment_failed_id = None
    ms.grace_until = None
    session.add_all([failed, paid, ms])
    session.commit()
    session.refresh(paid)
    return paid


def payment_label(amount_pence: int | None, when: date) -> str:
    return f"{format_pence(amount_pence)} on {nice_date(when)}"
