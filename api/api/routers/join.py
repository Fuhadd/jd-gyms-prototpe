"""Joining in the app. Screens: JoinGym, JoinPlan, JoinDetails, JoinPay, JoinDone, Setup."""

from __future__ import annotations

import secrets
from datetime import date, timedelta
from typing import Literal

from fastapi import APIRouter, Query, status
from pydantic import EmailStr, Field
from sqlmodel import select

from .. import clock
from ..dates import add_months, nice_date
from ..errors import bad_request, conflict, not_found, responses
from ..models import (
    Gym,
    Member,
    Membership,
    NotificationPrefs,
    Payment,
    PaymentMethod,
    Plan,
    PrivacyPrefs,
    RewardsAccount,
)
from ..schemas_common import ApiModel, Money, OkResponse, money
from ..security import CurrentDep, SessionDep, SettingsDep
from ..services.validation import check_card, check_dob, clean_name, clean_uk_mobile
from .auth import DeviceInfo, TokenResponse, start_device_session

router = APIRouter(tags=["Join"])


class PlanOut(ApiModel):
    id: str = Field(examples=["plus"])
    name: str = Field(examples=["PLUS+"])
    price: Money
    price_label: str = Field(examples=["£34.99 a month"])
    tagline: str = Field(examples=["Most popular"])
    features: list[str] = Field(examples=[["Train at 100+ JD Gyms", "Book classes in the app"]])
    excluded: list[str] = Field(default_factory=list, examples=[["No access to other JD Gyms"]])
    all_gyms: bool = Field(examples=[True])
    joinable_in_app: bool = Field(
        examples=[True], description="False means show it, but joining needs the gym."
    )


def plan_out(plan: Plan, gym: Gym | None) -> PlanOut:
    name = plan.name
    if not plan.all_gyms and gym is not None:
        name = f"{gym.town} only"
    label = (
        f"{money(plan.price_pence).display} a month"
        if plan.price_pence is not None
        else "Price set by your gym"
    )
    features = [
        f.replace("Your home gym", gym.town if gym else "Your home gym") for f in plan.features
    ]
    return PlanOut(
        id=plan.id,
        name=name,
        price=money(plan.price_pence),
        price_label=label,
        tagline=plan.tagline,
        features=features,
        excluded=plan.excluded,
        all_gyms=plan.all_gyms,
        joinable_in_app=plan.joinable_in_app,
    )


@router.get(
    "/plans",
    response_model=list[PlanOut],
    summary="Plans at a gym",
    description="Plans a new member can choose at the given gym. Screen: JoinPlan, ChangePlan. "
    "Plans with no confirmed price return `price.pence = null` and 'Price set by your gym'.",
    responses=responses(404),
)
def list_plans(session: SessionDep, gym_id: str = Query("wigan", examples=["wigan"])):
    gym = session.get(Gym, gym_id)
    if gym is None:
        raise not_found("Gym")
    plans = session.exec(select(Plan).order_by(Plan.sort)).all()
    return [plan_out(p, gym) for p in plans]


class PaymentInput(ApiModel):
    method: Literal["apple_pay", "google_pay", "card", "direct_debit"] = Field(
        examples=["apple_pay"], description="Simulated. No real payment is taken."
    )
    card_number: str | None = Field(default=None, examples=["4242 4242 4242 4242"])
    exp_month: int | None = Field(default=None, examples=[8])
    exp_year: int | None = Field(default=None, examples=[28])
    cvc: str | None = Field(default=None, examples=["123"])


class JoinRequest(ApiModel):
    gym_id: str = Field(examples=["wigan"])
    plan_id: str = Field(examples=["plus"])
    full_name: str = Field(examples=["Alex Morgan"])
    email: EmailStr = Field(examples=["new.member@example.com"])
    mobile: str = Field(examples=["07700 900000"])
    date_of_birth: date = Field(examples=["1994-03-14"])
    marketing_opt_in: bool = Field(default=False, examples=[True])
    payment: PaymentInput
    device: DeviceInfo = Field(default_factory=DeviceInfo)


class JoinResponse(ApiModel):
    tokens: TokenResponse
    member_number: str = Field(examples=["JD 1048 9917"])
    plan_name: str = Field(examples=["PLUS+"])
    home_gym: str = Field(examples=["Wigan"])
    paid_today: Money
    next_payment: Money
    next_payment_date: date = Field(examples=["2027-01-07"])
    next_payment_label: str = Field(examples=["£34.99 on 7 January"])


@router.post(
    "/members",
    status_code=status.HTTP_201_CREATED,
    response_model=JoinResponse,
    summary="Join (create a member)",
    description="Creates the member, their membership and the first (simulated) payment, then "
    "signs them in on this device. Card numbers are validated and only the last four digits "
    "kept. A card ending 0002 is declined, to demo the error. Screen: JoinPay.",
    responses=responses(400, 402, 404, 409, 422),
)
def join(body: JoinRequest, session: SessionDep, settings: SettingsDep):
    gym = session.get(Gym, body.gym_id)
    if gym is None:
        raise not_found("Gym")
    plan = session.get(Plan, body.plan_id)
    if plan is None:
        raise not_found("Plan")
    if not plan.joinable_in_app or plan.price_pence is None:
        raise bad_request("plan_not_joinable", "This plan isn't available to join in the app yet.")
    email = body.email.lower()
    if session.exec(select(Member).where(Member.email == email)).first():
        raise conflict("email_in_use", "There's already a member with this email. Sign in instead.")
    full_name = clean_name(body.full_name)
    mobile = clean_uk_mobile(body.mobile)
    dob = check_dob(body.date_of_birth)

    pm = body.payment
    brand = last4 = None
    if pm.method == "card":
        brand, last4 = check_card(
            pm.card_number or "", pm.exp_month or 0, pm.exp_year or 0, pm.cvc or ""
        )

    now = clock.now()
    today = clock.today()
    number = f"JD {1000 + secrets.randbelow(9000)} {secrets.randbelow(10000):04d}"
    code = f"{full_name.split()[0][:4].upper()}-{secrets.token_hex(2).upper()}"
    member = Member(
        email=email,
        full_name=full_name,
        mobile=mobile,
        date_of_birth=dob,
        member_number=number,
        home_gym_id=gym.id,
        referral_code=code,
        marketing_opt_in=body.marketing_opt_in,
        created_at=now,
    )
    session.add(member)
    session.commit()
    session.refresh(member)
    mid = member.id or 0
    billing_day = min(today.day, 28)
    next_bill = add_months(today.replace(day=billing_day), 1)
    session.add(
        Membership(
            member_id=mid,
            plan_id=plan.id,
            price_pence=plan.price_pence,
            status="active",
            started_on=today,
            billing_day=billing_day,
            next_billing_date=next_bill,
            paid_until=next_bill - timedelta(days=1),
        )
    )
    label = {
        "apple_pay": "Apple Pay",
        "google_pay": "Google Pay",
        "direct_debit": "Direct Debit",
        "card": f"{brand} •••• {last4}",
    }[pm.method]
    session.add(
        PaymentMethod(
            member_id=mid,
            kind=pm.method,
            brand=brand,
            last4=last4,
            exp_month=pm.exp_month,
            exp_year=pm.exp_year,
        )
    )
    session.add(
        Payment(
            member_id=mid,
            taken_on=today,
            amount_pence=plan.price_pence,
            status="paid",
            description=f"{plan.name} first month",
            method_label=label,
            created_at=now,
        )
    )
    session.add(NotificationPrefs(member_id=mid, offers=body.marketing_opt_in))
    session.add(PrivacyPrefs(member_id=mid))
    session.add(RewardsAccount(member_id=mid, linked=False, tier="Member", tier_progress=0.0))
    session.commit()
    tokens = start_device_session(session, settings, member, body.device)
    return JoinResponse(
        tokens=tokens,
        member_number=number,
        plan_name=plan.name,
        home_gym=gym.town,
        paid_today=money(plan.price_pence),
        next_payment=money(plan.price_pence),
        next_payment_date=next_bill,
        next_payment_label=f"{money(plan.price_pence).display} on {nice_date(next_bill)}",
    )


class SetupNotifications(ApiModel):
    class_reminders: bool = Field(default=True, examples=[True])
    quiet_alerts: bool = Field(default=True, examples=[True])
    offers: bool = Field(default=False, examples=[False])


class SetupRequest(ApiModel):
    face_id: bool = Field(default=False, examples=[True], description="Biometric sign-in on.")
    notifications_enabled: bool = Field(default=True, examples=[True])
    notifications: SetupNotifications = Field(default_factory=SetupNotifications)
    wallet: bool = Field(default=False, examples=[False], description="Simulated Wallet pass.")


@router.post(
    "/members/me/setup",
    response_model=OkResponse,
    summary="Save first-run setup",
    description="Saves the Setup screen choices: biometric sign-in, which notifications to "
    "send and whether a (simulated) Wallet and watch pass was added.",
    responses=responses(401),
)
def setup(body: SetupRequest, cur: CurrentDep, session: SessionDep):
    m = cur.member
    m.face_id_enabled = body.face_id
    m.wallet_enabled = body.wallet
    m.setup_done = True
    prefs = session.get(NotificationPrefs, m.id) or NotificationPrefs(member_id=m.id or 0)
    on = body.notifications_enabled
    prefs.class_reminders = on and body.notifications.class_reminders
    prefs.quiet_alerts = on and body.notifications.quiet_alerts
    prefs.waitlist_updates = on
    prefs.offers = on and body.notifications.offers
    session.add(m)
    session.add(prefs)
    session.commit()
    return OkResponse(message="You're set.")
