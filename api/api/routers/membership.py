"""Your membership. Screens: Profile, ChangePlan, Freeze, FreezeDone, Cancel, CancelDone,
PaymentFailed (Home variant)."""

from __future__ import annotations

from datetime import date, timedelta

from fastapi import APIRouter, Query
from pydantic import Field

from .. import clock
from ..dates import nice_date
from ..errors import conflict, not_found, responses
from ..models import Gym, Member, Membership, Payment, Plan
from ..schemas_common import ApiModel, Money, format_pence, money
from ..security import CurrentDep, SessionDep
from ..services import billing
from ..services import progress as prog
from ..services.access import access_for, booked_freeze, membership_for

router = APIRouter(prefix="/membership", tags=["Membership"])


class PlanRef(ApiModel):
    id: str = Field(examples=["plus"])
    name: str = Field(examples=["PLUS+"])


class FreezeOut(ApiModel):
    id: int | None = Field(default=None, examples=[3])
    months: int = Field(examples=[2])
    starts_on: date = Field(examples=["2027-01-01"])
    ends_on: date = Field(examples=["2027-03-01"], description="Back on (billing resumes).")
    starts_label: str = Field(examples=["1 January"])
    back_on_label: str = Field(examples=["1 March"])
    range_label: str = Field(examples=["1 Jan – 1 Mar"])
    pass_works_until_label: str = Field(examples=["31 December"])
    while_frozen: Money
    first_payment_back_label: str = Field(examples=["£34.99 on 1 March"])
    streak_paused_label: str = Field(examples=["Paused at 6 weeks"])
    in_progress: bool = Field(examples=[False])


class PendingPlan(ApiModel):
    plan: PlanRef
    from_date: date = Field(examples=["2027-01-01"])
    label: str = Field(examples=["Wigan only from 1 January"])


class FailedPayment(ApiModel):
    payment_id: int = Field(examples=[88])
    amount: Money
    date_label: str = Field(examples=["1 December"])
    pass_works_until_label: str = Field(examples=["8 December"])
    pass_works_until_short: str = Field(examples=["8 Dec"])
    method_label: str = Field(examples=["Visa •••• 4821"])


class Cancellation(ApiModel):
    ends_on: date = Field(examples=["2026-12-31"])
    ends_label: str = Field(examples=["31 December"])
    more_to_pay: Money
    reason: str | None = Field(examples=["Too busy"])


class MembershipOut(ApiModel):
    plan: PlanRef
    price: Money
    price_label: str = Field(examples=["£34.99/mo"])
    status: str = Field(examples=["active"], description="active | cancelled | ended")
    status_label: str = Field(examples=["Active"])
    started_on: date
    next_payment_date: date | None = Field(examples=["2027-01-01"])
    next_payment_label: str | None = Field(examples=["£34.99 on 1 January"])
    next_bill_date_label: str = Field(examples=["1 January"])
    paid_until: date
    paid_until_label: str = Field(examples=["31 December"])
    freeze: FreezeOut | None = None
    pending_plan: PendingPlan | None = None
    cancellation: Cancellation | None = None
    payment_failed: FailedPayment | None = None
    pass_status: str = Field(examples=["active"])
    pass_label: str = Field(examples=["Active"])
    email: str = Field(examples=["alex@example.com"])


def _range(a: date, b: date) -> str:
    return f"{a.day} {a:%b} – {b.day} {b:%b}"


def freeze_out(session, member: Member, ms: Membership, f) -> FreezeOut:
    start, end = f.starts_on, f.ends_on
    today = clock.today()
    streak = (
        f.streak_at_start
        if getattr(f, "streak_at_start", None) is not None
        else prog.streak(session, member)
    )
    return FreezeOut(
        id=getattr(f, "id", None),
        months=f.months,
        starts_on=start,
        ends_on=end,
        starts_label=nice_date(start),
        back_on_label=nice_date(end),
        range_label=_range(start, end),
        pass_works_until_label=nice_date(start - timedelta(days=1)),
        while_frozen=money(0),
        first_payment_back_label=billing.payment_label(ms.price_pence, end),
        streak_paused_label=f"Paused at {streak} week{'s' if streak != 1 else ''}",
        in_progress=start <= today < end,
    )


def membership_out(session, member: Member) -> MembershipOut:
    ms = membership_for(session, member.id or 0)
    if ms is None:
        raise not_found("Membership")
    plan = session.get(Plan, ms.plan_id)
    assert plan is not None
    gym = session.get(Gym, member.home_gym_id)
    plan_name = plan.name if plan.all_gyms else f"{gym.town if gym else 'Home'} only"
    access = access_for(session, member)
    nxt = billing.next_payment_date(session, ms)
    f = booked_freeze(session, member.id or 0)
    pending = None
    if ms.pending_plan_id and ms.pending_plan_from:
        pplan = session.get(Plan, ms.pending_plan_id)
        pname = pplan.name if pplan and pplan.all_gyms else f"{gym.town if gym else 'Home'} only"
        pending = PendingPlan(
            plan=PlanRef(id=ms.pending_plan_id, name=pname),
            from_date=ms.pending_plan_from,
            label=f"{pname} from {nice_date(ms.pending_plan_from)}",
        )
    failed = None
    if ms.payment_failed_id:
        p = session.get(Payment, ms.payment_failed_id)
        if p and p.status == "failed" and ms.grace_until:
            failed = FailedPayment(
                payment_id=p.id or 0,
                amount=money(p.amount_pence),
                date_label=nice_date(p.taken_on),
                pass_works_until_label=nice_date(ms.grace_until),
                pass_works_until_short=f"{ms.grace_until.day} {ms.grace_until:%b}",
                method_label=p.method_label,
            )
    cancellation = None
    if ms.status in ("cancelled", "ended") and ms.ends_on:
        cancellation = Cancellation(
            ends_on=ms.ends_on,
            ends_label=nice_date(ms.ends_on),
            more_to_pay=money(0),
            reason=ms.cancel_reason,
        )
    status_label = {"active": "Active", "cancelled": "Cancelled", "ended": "Ended"}[ms.status]
    if access.status == "frozen":
        status_label = "Frozen"
    price_label = (
        f"{format_pence(ms.price_pence)}/mo"
        if ms.price_pence is not None
        else "Price set by your gym"
    )
    next_label = None
    if nxt is not None:
        next_label = (
            billing.payment_label(ms.price_pence, nxt)
            if ms.price_pence is not None
            else f"On {nice_date(nxt)}"
        )
    return MembershipOut(
        plan=PlanRef(id=plan.id, name=plan_name),
        price=money(ms.price_pence),
        price_label=price_label,
        status=ms.status,
        status_label=status_label,
        started_on=ms.started_on,
        next_payment_date=nxt,
        next_payment_label=next_label,
        next_bill_date_label=nice_date(ms.next_billing_date),
        paid_until=ms.paid_until,
        paid_until_label=nice_date(ms.paid_until),
        freeze=freeze_out(session, member, ms, f) if f else None,
        pending_plan=pending,
        cancellation=cancellation,
        payment_failed=failed,
        pass_status=access.status,
        pass_label=access.label,
        email=member.email,
    )


def _ms(session, member: Member) -> Membership:
    ms = membership_for(session, member.id or 0)
    if ms is None:
        raise not_found("Membership")
    return ms


@router.get(
    "",
    response_model=MembershipOut,
    summary="My membership",
    description="Plan, price, status, next payment, any booked freeze, scheduled plan change, "
    "cancellation and failed payment. Screens: Profile, Home, Payments.",
    responses=responses(401, 404),
)
def get_membership(cur: CurrentDep, session: SessionDep):
    return membership_out(session, cur.member)


class ChangePlanRequest(ApiModel):
    plan_id: str = Field(examples=["home"])


@router.post(
    "/change-plan",
    response_model=MembershipOut,
    summary="Change plan",
    description="Schedules a switch to another plan from the next bill date, with no fee. "
    "Choosing the current plan clears a scheduled switch. Screen: ChangePlan.",
    responses=responses(401, 404, 409),
)
def change_plan(body: ChangePlanRequest, cur: CurrentDep, session: SessionDep):
    ms = _ms(session, cur.member)
    plan = session.get(Plan, body.plan_id)
    if plan is None:
        raise not_found("Plan")
    if ms.status != "active":
        raise conflict("membership_not_active", "Rejoin first to change your plan.")
    if plan.id == ms.plan_id:
        ms.pending_plan_id = ms.pending_plan_from = None
    else:
        ms.pending_plan_id = plan.id
        ms.pending_plan_from = ms.next_billing_date
    session.add(ms)
    session.commit()
    return membership_out(session, cur.member)


class FreezeRequest(ApiModel):
    months: int = Field(examples=[2], description="1, 2 or 3.")


@router.get(
    "/freeze/preview",
    response_model=FreezeOut,
    summary="Preview a freeze",
    description="Dates for a freeze of the given length, so the Freeze screen updates live as "
    "the member picks 1, 2 or 3 months. Nothing is saved.",
    responses=responses(400, 401),
)
def preview_freeze(cur: CurrentDep, session: SessionDep, months: int = Query(..., examples=[2])):
    ms = _ms(session, cur.member)
    plan = billing.plan_freeze(ms, months)
    return freeze_out(session, cur.member, ms, plan)


@router.post(
    "/freeze",
    response_model=MembershipOut,
    summary="Freeze my membership",
    description="Books a freeze of 1 to 3 months starting on the next billing date. Nothing "
    "is charged while frozen, the pass pauses and the streak pauses. Errors: "
    "`invalid_freeze_length` (400), `freeze_exists` (409), `membership_not_active` (409). "
    "Screen: Freeze > FreezeDone.",
    responses=responses(400, 401, 409),
)
def freeze(body: FreezeRequest, cur: CurrentDep, session: SessionDep):
    ms = _ms(session, cur.member)
    billing.book_freeze(session, ms, body.months, prog.streak(session, cur.member))
    return membership_out(session, cur.member)


@router.delete(
    "/freeze",
    response_model=MembershipOut,
    summary="Undo freeze",
    description="Cancels a booked freeze. Billing carries on as normal. Screen: FreezeDone.",
    responses=responses(401, 409),
)
def unfreeze(cur: CurrentDep, session: SessionDep):
    billing.undo_freeze(session, _ms(session, cur.member))
    return membership_out(session, cur.member)


class CancelRequest(ApiModel):
    reason: str | None = Field(default=None, max_length=60, examples=["Too busy"])


@router.post(
    "/cancel",
    response_model=MembershipOut,
    summary="Cancel my membership",
    description="Cancels in one step. The membership runs to the end of the paid period and "
    "there is nothing more to pay. A booked freeze and a scheduled plan change are dropped, "
    "and class bookings after the last day are released. Screen: Cancel > CancelDone.",
    responses=responses(401, 409),
)
def cancel(body: CancelRequest, cur: CurrentDep, session: SessionDep):
    billing.cancel(session, _ms(session, cur.member), body.reason)
    return membership_out(session, cur.member)


@router.post(
    "/rejoin",
    response_model=MembershipOut,
    summary="Rejoin",
    description="Undoes a cancellation at the same price. After the membership has ended it "
    "starts again from today with a (simulated) payment. Screen: CancelDone.",
    responses=responses(401, 409),
)
def rejoin(cur: CurrentDep, session: SessionDep):
    billing.rejoin(session, _ms(session, cur.member))
    return membership_out(session, cur.member)
