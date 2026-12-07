"""Database tables. Datetimes are naive UTC; dates are gym-local (Europe/London).

Money is stored in pence as integers.
"""

from __future__ import annotations

from datetime import date
from typing import Any

from pydantic import NaiveDatetime
from sqlalchemy import JSON, Column
from sqlmodel import Field, SQLModel


def _json(default: Any = None) -> Any:
    return Field(
        default_factory=lambda: default if default is not None else [], sa_column=Column(JSON)
    )


# --- Gyms and plans -------------------------------------------------------------


class Gym(SQLModel, table=True):
    id: str = Field(primary_key=True)
    name: str
    town: str
    address: str
    lat: float
    lon: float
    opening: str = "Open 24/7"
    staffed_weekdays: str = "Mon–Fri 09:00–21:00"
    staffed_weekend: str = "10:00–16:00"
    phone: str = "01632 960000"
    email: str = "wigan@example.com"
    facilities: list[str] = _json()
    capacity: int = 260
    current_count: int = 0
    zones: list[dict] = _json()  # [{"name":..., "count":..., "capacity":...}]
    hybrid_rigs_total: int = 6
    hybrid_rigs_free: int = 2
    occupancy_updated_at: NaiveDatetime | None = None
    target_count: int | None = None  # dev trigger: drift towards this
    target_until: NaiveDatetime | None = None


class Plan(SQLModel, table=True):
    id: str = Field(primary_key=True)  # "plus", "home"
    name: str
    price_pence: int | None = None  # None = price set by the gym
    all_gyms: bool = True
    tagline: str = ""
    features: list[str] = _json()
    excluded: list[str] = _json()
    joinable_in_app: bool = True
    sort: int = 0


# --- Members and auth ---------------------------------------------------------------


class Member(SQLModel, table=True):
    id: int | None = Field(default=None, primary_key=True)
    email: str = Field(index=True, unique=True)
    full_name: str
    mobile: str | None = None
    date_of_birth: date | None = None
    address: str | None = None
    emergency_name: str | None = None
    emergency_relation: str | None = None
    emergency_phone: str | None = None
    member_number: str
    home_gym_id: str = Field(foreign_key="gym.id")
    referral_code: str
    marketing_opt_in: bool = False
    weekly_goal: int = 4
    created_at: NaiveDatetime
    setup_done: bool = False
    face_id_enabled: bool = False
    wallet_enabled: bool = False
    deleted_at: NaiveDatetime | None = None


class MagicLink(SQLModel, table=True):
    id: int | None = Field(default=None, primary_key=True)
    email: str = Field(index=True)
    code: str  # 6 digits, shown in dev mode
    token: str = Field(index=True)  # long token carried in the deep link
    created_at: NaiveDatetime
    expires_at: NaiveDatetime
    used_at: NaiveDatetime | None = None


class DeviceSession(SQLModel, table=True):
    """A signed-in device. Tokens are stored hashed. Watches are listed but hold no tokens."""

    id: int | None = Field(default=None, primary_key=True)
    member_id: int = Field(foreign_key="member.id", index=True)
    name: str  # "This iPhone", "Apple Watch"
    kind: str = "phone"  # phone | tablet | watch
    platform: str = "ios"
    location: str = "Wigan"
    created_at: NaiveDatetime
    last_active_at: NaiveDatetime
    access_hash: str | None = Field(default=None, index=True)
    access_expires_at: NaiveDatetime | None = None
    refresh_hash: str | None = Field(default=None, index=True)
    refresh_expires_at: NaiveDatetime | None = None
    pass_secret: str | None = None  # per-device secret for offline codes
    revoked_at: NaiveDatetime | None = None


class UsedPassCode(SQLModel, table=True):
    """Every accepted pass code, so a code can never be replayed."""

    id: str = Field(primary_key=True)  # jti or "offline:<device>:<step>"
    member_id: int
    used_at: NaiveDatetime


# --- Membership and money -------------------------------------------------------------


class Membership(SQLModel, table=True):
    id: int | None = Field(default=None, primary_key=True)
    member_id: int = Field(foreign_key="member.id", index=True, unique=True)
    plan_id: str = Field(foreign_key="plan.id")
    price_pence: int | None
    status: str = "active"  # active | cancelled (ends at paid_until) | ended
    started_on: date
    billing_day: int
    next_billing_date: date
    paid_until: date  # last day covered by the latest payment
    pending_plan_id: str | None = None
    pending_plan_from: date | None = None
    cancelled_at: NaiveDatetime | None = None
    cancel_reason: str | None = None
    ends_on: date | None = None
    payment_failed_id: int | None = None
    grace_until: date | None = None


class Freeze(SQLModel, table=True):
    id: int | None = Field(default=None, primary_key=True)
    member_id: int = Field(foreign_key="member.id", index=True)
    months: int
    starts_on: date
    ends_on: date  # "back on" date: first day billing resumes
    status: str = "booked"  # booked | cancelled
    created_at: NaiveDatetime
    streak_at_start: int | None = None


class Payment(SQLModel, table=True):
    id: int | None = Field(default=None, primary_key=True)
    member_id: int = Field(foreign_key="member.id", index=True)
    taken_on: date
    amount_pence: int  # negative for refunds
    status: str  # paid | refunded | failed
    description: str
    method_label: str = "Visa •••• 4821"
    refund_of_id: int | None = None
    note: str | None = None
    created_at: NaiveDatetime


class PaymentMethod(SQLModel, table=True):
    id: int | None = Field(default=None, primary_key=True)
    member_id: int = Field(foreign_key="member.id", index=True, unique=True)
    kind: str  # card | apple_pay | google_pay | direct_debit
    brand: str | None = None
    last4: str | None = None
    exp_month: int | None = None
    exp_year: int | None = None


# --- Classes ---------------------------------------------------------------------


class ClassSession(SQLModel, table=True):
    id: int | None = Field(default=None, primary_key=True)
    gym_id: str = Field(foreign_key="gym.id", index=True)
    name: str
    brand: str | None = None  # "Les Mills"
    category: str  # Strength | Cardio | Cycle | Mind & body | HIIT
    intensity: str  # Easy | Medium | Hard
    starts_at: NaiveDatetime = Field(index=True)
    duration_min: int
    studio: str
    instructor: str
    cover_instructor: str | None = None
    capacity: int
    space_label: str = "spaces"  # "bikes" for Spin
    usually_full_by: str | None = None
    description: str = ""


class Booking(SQLModel, table=True):
    id: int | None = Field(default=None, primary_key=True)
    member_id: int = Field(foreign_key="member.id", index=True)
    class_id: int = Field(foreign_key="classsession.id", index=True)
    status: str = "booked"  # booked | cancelled | late_cancelled
    created_at: NaiveDatetime
    cancelled_at: NaiveDatetime | None = None
    spot_label: str | None = None  # "bike 14"
    from_waitlist: bool = False
    placeholder: bool = False  # seeded filler bookings for other members


class WaitlistEntry(SQLModel, table=True):
    id: int | None = Field(default=None, primary_key=True)
    member_id: int = Field(foreign_key="member.id", index=True)
    class_id: int = Field(foreign_key="classsession.id", index=True)
    status: str = "waiting"  # waiting | offered | claimed | passed | expired | left
    created_at: NaiveDatetime
    offered_at: NaiveDatetime | None = None
    offer_expires_at: NaiveDatetime | None = None
    placeholder: bool = False


class Rating(SQLModel, table=True):
    id: int | None = Field(default=None, primary_key=True)
    member_id: int = Field(foreign_key="member.id", index=True)
    class_id: int = Field(foreign_key="classsession.id")
    score: int
    tags: list[str] = _json()
    comment: str | None = None
    created_at: NaiveDatetime


# --- Activity, rewards and comms -------------------------------------------------------


class Visit(SQLModel, table=True):
    id: int | None = Field(default=None, primary_key=True)
    member_id: int = Field(foreign_key="member.id", index=True)
    gym_id: str = Field(foreign_key="gym.id")
    checked_in_at: NaiveDatetime
    checked_out_at: NaiveDatetime | None = None
    label: str | None = None


class CashTransaction(SQLModel, table=True):
    id: int | None = Field(default=None, primary_key=True)
    member_id: int = Field(foreign_key="member.id", index=True)
    created_at: NaiveDatetime
    amount_pence: int
    description: str
    source: str = "training"  # training | referral | spend


class RewardsAccount(SQLModel, table=True):
    member_id: int = Field(foreign_key="member.id", primary_key=True)
    linked: bool = True
    linked_email: str | None = None
    linked_on: date | None = None
    tier: str = "Gold"
    tier_year: int = 2026
    tier_progress: float = 0.72


class Offer(SQLModel, table=True):
    id: str = Field(primary_key=True)
    headline: str  # "20% off"
    title: str  # "Training kit at JD"
    subtitle: str  # "Training kit for members"
    source_line: str  # "JD · in store and online"
    code: str | None = None
    terms: list[str] = _json()
    ends_on: date | None = None
    kind: str = "code"  # code | draw
    featured: bool = False
    shop_url: str | None = None


class Referral(SQLModel, table=True):
    id: int | None = Field(default=None, primary_key=True)
    member_id: int = Field(foreign_key="member.id", index=True)
    friend_name: str
    status: str  # joined | pending
    joined_on: date | None = None
    reward_pence: int = 0
    created_at: NaiveDatetime


class Notification(SQLModel, table=True):
    id: int | None = Field(default=None, primary_key=True)
    member_id: int = Field(foreign_key="member.id", index=True)
    kind: str  # quiet | cover | waitlist | spot_offered | cash | payment | rate | freeze | general
    title: str
    body: str
    created_at: NaiveDatetime
    read: bool = False
    route: str  # app route to open, e.g. "/classes/12"
    badge: str | None = None  # short text shown in the icon tile, e.g. "PR" or "£"


class NotificationPrefs(SQLModel, table=True):
    member_id: int = Field(foreign_key="member.id", primary_key=True)
    class_reminders: bool = True
    quiet_alerts: bool = True
    waitlist_updates: bool = True
    offers: bool = False


class PrivacyPrefs(SQLModel, table=True):
    member_id: int = Field(foreign_key="member.id", primary_key=True)
    visit_history: bool = True
    personalised_offers: bool = False
    location: bool = True


class QuietAlert(SQLModel, table=True):
    id: int | None = Field(default=None, primary_key=True)
    member_id: int = Field(foreign_key="member.id", index=True)
    gym_id: str = Field(foreign_key="gym.id")
    threshold: int
    created_at: NaiveDatetime
    fired_at: NaiveDatetime | None = None
    active: bool = True


class SupportMessage(SQLModel, table=True):
    id: int | None = Field(default=None, primary_key=True)
    member_id: int = Field(foreign_key="member.id", index=True)
    sender: str  # member | agent
    text: str
    card: dict | None = Field(default=None, sa_column=Column(JSON))
    topic: str | None = None
    created_at: NaiveDatetime


class FeedbackItem(SQLModel, table=True):
    id: int | None = Field(default=None, primary_key=True)
    member_id: int = Field(foreign_key="member.id", index=True)
    kind: str  # app | gym_message | fault
    gym_id: str | None = None
    score: int | None = None
    topic: str | None = None
    text: str
    has_photo: bool = False
    app_version: str | None = None
    created_at: NaiveDatetime


class HelpArticle(SQLModel, table=True):
    id: str = Field(primary_key=True)
    category: str
    title: str
    body: str
    top: bool = False
    sort: int = 0
