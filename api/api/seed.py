"""Deterministic demo data, relative to today.

Run: python -m api.seed   (drops and recreates every table)

The demo member is Alex Morgan, alex@example.com, member number JD 1048 2231, home gym Wigan.
Every other person is a placeholder.
"""

from __future__ import annotations

import random
import secrets
from datetime import date, datetime, time, timedelta

from sqlmodel import Session

from . import clock, db
from .config import get_settings
from .dates import add_months, local_dt, week_start
from .models import (
    Booking,
    CashTransaction,
    ClassSession,
    DeviceSession,
    Gym,
    HelpArticle,
    Member,
    Membership,
    Notification,
    NotificationPrefs,
    Offer,
    Payment,
    PaymentMethod,
    Plan,
    PrivacyPrefs,
    Rating,
    Referral,
    RewardsAccount,
    SupportMessage,
    Visit,
    WaitlistEntry,
)
from .typical import fraction_at

ALEX_EMAIL = "alex@example.com"
PLUS_PRICE = 3499

GYMS = [
    # id, name, town, address, lat, lon
    ("wigan", "JD Gyms Wigan", "Wigan", "Robin Park, Wigan", 53.5448, -2.6537),
    ("leigh", "JD Gyms Leigh", "Leigh", "Example Retail Park, Leigh", 53.4975, -2.5197),
    ("bolton", "JD Gyms Bolton", "Bolton", "Example Road, Bolton", 53.5785, -2.4299),
    ("st-helens", "JD Gyms St Helens", "St Helens", "Example Way, St Helens", 53.4539, -2.7375),
    ("warrington", "JD Gyms Warrington", "Warrington", "Example Street, Warrington", 53.39, -2.597),
]
FACILITIES = [
    "Hybrid Training Zone",
    "Free weights",
    "Class studio",
    "Spin studio",
    "Changing rooms",
    "Free parking",
]
ZONE_SHARES = [
    ("Free weights", 0.42, 110),
    ("Cardio", 0.35, 90),
    ("Hybrid Training Zone", 0.23, 60),
]

CLASS_TYPES = {
    "Bodypump": dict(
        brand="Les Mills", category="Strength", intensity="Medium", duration_min=55,
        studio="Studio 1", capacity=32, space_label="spaces", usually_full_by="18:00",
    ),
    "JD Engine": dict(
        brand=None, category="Cardio", intensity="Hard", duration_min=45,
        studio="Studio 2", capacity=20, space_label="spaces", usually_full_by=None,
    ),
    "JD Burn: Strength": dict(
        brand=None, category="Strength", intensity="Hard", duration_min=30,
        studio="Studio 1", capacity=24, space_label="spaces", usually_full_by=None,
    ),
    "Spin": dict(
        brand=None, category="Cycle", intensity="Medium", duration_min=45,
        studio="Studio 2", capacity=24, space_label="bikes", usually_full_by=None,
    ),
}  # fmt: skip
INSTRUCTORS = ["Tom", "Jess", "Marcus", "Leah", "Priya", "Dan"]

# Weekly timetable template (weekday -> [(HH:MM, class name)]). Monday is also the
# "featured" day used for the demo evening.
TEMPLATE: dict[int, list[tuple[str, str]]] = {
    0: [("06:30", "Spin"), ("07:15", "JD Burn: Strength"), ("09:30", "Bodypump"),
        ("12:30", "JD Engine"), ("18:00", "Spin"), ("18:30", "JD Burn: Strength"),
        ("19:15", "Bodypump"), ("20:00", "JD Engine")],
    1: [("06:30", "JD Engine"), ("09:30", "Spin"), ("12:30", "JD Burn: Strength"),
        ("17:30", "Bodypump"), ("18:30", "Spin"), ("19:30", "JD Engine")],
    2: [("06:30", "Bodypump"), ("09:30", "JD Burn: Strength"), ("12:30", "Spin"),
        ("18:00", "Spin"), ("18:45", "Bodypump"), ("19:45", "JD Burn: Strength")],
    3: [("06:30", "Spin"), ("09:30", "JD Engine"), ("12:30", "Bodypump"),
        ("17:30", "JD Burn: Strength"), ("18:30", "Bodypump"), ("19:30", "Spin")],
    4: [("06:30", "Spin"), ("09:30", "Bodypump"), ("12:30", "JD Engine"),
        ("17:30", "JD Burn: Strength"), ("18:30", "Spin")],
    5: [("08:30", "Bodypump"), ("09:30", "Spin"), ("10:30", "JD Engine")],
    6: [("09:00", "Spin"), ("10:00", "Bodypump"), ("11:00", "JD Burn: Strength")],
}  # fmt: skip

HELP_ARTICLES = [
    ("gate-wont-read", "Getting in", "The gate won't read my pass", True,
     "Turn your screen brightness up (the pass does this for you) and hold the phone about "
     "10 cm from the reader. If it still won't read, tap 'Show PIN instead' and type the "
     "six-digit PIN on the keypad. Your pass and PIN both work offline."),
    ("offline-pass", "Getting in", "Does my pass work without signal?", False,
     "Yes. Once you've signed in, the app can make entry codes without a connection. Look "
     "for 'Offline ready' on the pass."),
    ("other-gyms", "Getting in", "Can I use other JD Gyms?", True,
     "On PLUS+ you can train at any of 100+ JD Gyms. Use Find a gym to see how busy each "
     "one is right now."),
    ("when-charged", "Payments", "When will I be charged?", True,
     "You pay on the same date each month. Payments and receipts in your profile shows "
     "the date and amount of your next payment."),
    ("charged-twice", "Payments", "I've been charged twice", False,
     "Open the support chat and tell us. We can see your payments and refund a duplicate "
     "straight away."),
    ("update-card", "Payments", "Change how I pay", False,
     "Go to Profile, Payments and receipts, then Change. Card details go straight to the "
     "payment provider."),
    ("book-class", "Classes", "How do I book a class?", False,
     "Open Classes, pick a day and tap Book. If a class is full, join the waitlist and "
     "we'll offer you a space if one opens up. You'll have 15 minutes to claim it."),
    ("cancel-class", "Classes", "Cancelling a class", False,
     "You can cancel free until 2 hours before the class starts. After that you can still "
     "cancel in the app, and it's recorded as a late cancellation. Your space goes to the "
     "next person waiting."),
    ("freeze", "Freeze & cancel", "Freezing my membership", False,
     "Freeze for 1 to 3 months from Profile. The freeze starts on your next billing date "
     "and you won't pay anything while it's frozen. Your streak pauses too."),
    ("cancel-membership", "Freeze & cancel", "Cancelling my membership", False,
     "Cancel in the app from Profile. Your membership runs to the end of the period "
     "you've paid for, with nothing more to pay."),
    ("your-data", "Your data", "Download or delete my data", False,
     "Settings, Privacy and your data lets you download a copy of your data or delete "
     "your account. You can delete your account once your membership is cancelled."),
    ("app-problems", "App problems", "The app isn't working properly", False,
     "Check you're on the latest version, then try signing out and in again. You can "
     "send us app feedback from Help."),
]  # fmt: skip


def _rng() -> random.Random:
    return random.Random(20261207)


def seed(session: Session) -> dict[str, int]:
    rng = _rng()
    now = clock.now()
    local_now = clock.local_now()
    today = local_now.date()

    # --- Plans and gyms -------------------------------------------------------------------
    session.add(
        Plan(
            id="plus",
            name="PLUS+",
            price_pence=PLUS_PRICE,
            all_gyms=True,
            tagline="Most popular",
            features=[
                "Train at 100+ JD Gyms",
                "Book classes in the app",
                "Hybrid Training Zone",
                "Bring a friend",
            ],
            joinable_in_app=True,
            sort=0,
        )
    )
    session.add(
        Plan(
            id="home",
            name="Wigan only",
            price_pence=None,
            all_gyms=False,
            tagline="Your home gym, any time",
            features=["Your home gym, all classes there"],
            excluded=["No access to other JD Gyms"],
            joinable_in_app=False,
            sort=1,
        )
    )
    for gid, name, town, address, lat, lon in GYMS:
        cap = 260 if gid == "wigan" else rng.choice([220, 240, 280, 300])
        count = round(cap * fraction_at(local_now, gid))
        session.add(
            Gym(
                id=gid,
                name=name,
                town=town,
                address=address,
                lat=lat,
                lon=lon,
                email=f"{gid}@example.com",
                facilities=FACILITIES if gid == "wigan" else FACILITIES[1:],
                capacity=cap,
                current_count=count,
                zones=_zones(count, cap),
                hybrid_rigs_free=2,
                occupancy_updated_at=now,
            )
        )
    session.commit()

    # --- Members --------------------------------------------------------------------------
    alex = Member(
        email=ALEX_EMAIL,
        full_name="Alex Morgan",
        mobile="07700 900123",
        date_of_birth=date(1994, 3, 14),
        address="12 Example Street, Wigan WN1 1AA",
        emergency_name="Sam Morgan",
        emergency_relation="Partner",
        emergency_phone="07700 900456",
        member_number="JD 1048 2231",
        home_gym_id="wigan",
        referral_code="ALEX-7Q2K",
        marketing_opt_in=True,
        weekly_goal=4,
        created_at=datetime(2024, 3, 1, 9, 0),
        setup_done=True,
        face_id_enabled=True,
    )
    session.add(alex)
    others: list[Member] = []
    for i in range(1, 41):
        m = Member(
            email=f"member{i}@example.com",
            full_name=f"Demo Member {i}",
            member_number=f"JD 2000 {i:04d}",
            home_gym_id=GYMS[i % len(GYMS)][0],
            referral_code=f"DEMO-{i:04d}",
            created_at=datetime(2025, 1, 1, 9, 0),
        )
        session.add(m)
        others.append(m)
    session.commit()
    session.refresh(alex)
    for m in others:
        session.refresh(m)
    aid = alex.id
    assert aid is not None

    # --- Membership, payments, payment method ----------------------------------------------
    last_bill = date(today.year, today.month, 1)
    next_bill = add_months(last_bill, 1)
    session.add(
        Membership(
            member_id=aid,
            plan_id="plus",
            price_pence=PLUS_PRICE,
            status="active",
            started_on=date(2024, 3, 1),
            billing_day=1,
            next_billing_date=next_bill,
            paid_until=next_bill - timedelta(days=1),
        )
    )
    for m in others:
        session.add(
            Membership(
                member_id=m.id,
                plan_id="plus",
                price_pence=PLUS_PRICE,
                started_on=date(2025, 1, 1),
                billing_day=1,
                next_billing_date=next_bill,
                paid_until=next_bill - timedelta(days=1),
            )
        )
    session.add(
        PaymentMethod(
            member_id=aid, kind="card", brand="Visa", last4="4821", exp_month=8, exp_year=2028
        )
    )
    for i in range(5, -1, -1):
        d = add_months(last_bill, -i)
        at = datetime.combine(d, time(7, 0))
        session.add(
            Payment(
                member_id=aid,
                taken_on=d,
                amount_pence=PLUS_PRICE,
                status="paid",
                description="PLUS+ monthly",
                created_at=at,
            )
        )
        if i == 3:  # an older duplicate that has already been refunded
            session.add(
                Payment(
                    member_id=aid,
                    taken_on=d,
                    amount_pence=PLUS_PRICE,
                    status="refunded",
                    description="PLUS+ monthly",
                    note="charged twice",
                    created_at=at + timedelta(minutes=1),
                )
            )
        if i == 0:  # this month's duplicate: the support chat can refund it live
            session.add(
                Payment(
                    member_id=aid,
                    taken_on=d,
                    amount_pence=PLUS_PRICE,
                    status="paid",
                    description="PLUS+ monthly",
                    note="duplicate",
                    created_at=at + timedelta(minutes=1),
                )
            )

    # --- Devices (the phone session is created when Alex signs in) --------------------------
    session.add(
        DeviceSession(
            member_id=aid,
            name="Apple Watch",
            kind="watch",
            platform="watchos",
            location="Paired with this iPhone",
            created_at=now - timedelta(days=200),
            last_active_at=now - timedelta(hours=2),
        )
    )
    session.add(
        DeviceSession(
            member_id=aid,
            name="iPad",
            kind="tablet",
            platform="ipados",
            location="Wigan",
            created_at=now - timedelta(days=400),
            last_active_at=now - timedelta(days=92),
            refresh_hash=secrets.token_hex(32),
            refresh_expires_at=now + timedelta(days=10),
        )
    )

    # --- Timetable, bookings, waitlists ----------------------------------------------------
    featured_day = today if local_now.time() < time(17, 30) else today + timedelta(days=1)
    stats = _seed_classes(session, rng, alex, others, today, featured_day, now)

    # --- Visits ------------------------------------------------------------------------------
    stats["visits"] = _seed_visits(session, rng, aid, today, local_now)

    # --- Rewards -----------------------------------------------------------------------------
    session.add(
        RewardsAccount(
            member_id=aid,
            linked=True,
            linked_email=ALEX_EMAIL,
            linked_on=date(today.year, 3, 3),
            tier="Gold",
            tier_year=today.year,
            tier_progress=0.72,
        )
    )
    cash = [
        (70, 500, "Sam K. joined with your code", "referral"),
        (40, 500, "Jordan L. joined with your code", "referral"),
        (33, 240, "Back on a £24.00 JD order", "spend"),
        (21, 200, "Streak bonus", "training"),
        (13, 50, "4 visits in a week", "training"),
        (8, 50, "4 visits in a week", "training"),
        (6, 200, "Streak bonus", "training"),
        (1, 50, "4 visits in a week", "training"),
        (1, 50, "4 visits in a week", "training"),
    ]
    for days, pence, desc, source in cash:
        session.add(
            CashTransaction(
                member_id=aid,
                created_at=now - timedelta(days=days, hours=3),
                amount_pence=pence,
                description=desc,
                source=source,
            )
        )
    month_end = add_months(date(today.year, today.month, 1), 1) - timedelta(days=1)
    session.add(
        Offer(
            id="kit-20",
            headline="20% off",
            title="Training kit at JD",
            subtitle="Training kit for members",
            source_line="JD · in store and online",
            code="JDGYM-4X9P",
            terms=[
                "Training clothing, shoes and accessories",
                "One use per member, can't be combined",
                "You still earn JD Cash on what you spend",
            ],
            ends_on=month_end,
            kind="code",
            featured=True,
            shop_url="https://example.com/shop",
        )
    )
    session.add(
        Offer(
            id="prize-draw",
            headline="Win big",
            title="Monthly prize draw",
            subtitle="Monthly prize draw for members",
            source_line="JD Gyms · members only",
            code=None,
            terms=["Placeholder offer for the concept demo"],
            ends_on=month_end,
            kind="draw",
        )
    )
    for name, status, months_ago, reward in [
        ("Sam K.", "joined", 2, 500),
        ("Jordan L.", "joined", 1, 500),
        ("Riley P.", "pending", None, 0),
    ]:
        joined = add_months(today, -months_ago) if months_ago else None
        session.add(
            Referral(
                member_id=aid,
                friend_name=name,
                status=status,
                joined_on=joined,
                reward_pence=reward,
                created_at=now - timedelta(days=90),
            )
        )

    # --- Preferences, notifications, support, help -----------------------------------------
    session.add(NotificationPrefs(member_id=aid))
    session.add(PrivacyPrefs(member_id=aid))
    _seed_notifications(session, aid, now, stats)
    session.add(
        SupportMessage(
            member_id=aid,
            sender="agent",
            text="Hi Alex, you're through to member support. How can we help?",
            created_at=now - timedelta(minutes=5),
        )
    )
    for i, (aid_, cat, title, top, body) in enumerate(HELP_ARTICLES):
        session.add(HelpArticle(id=aid_, category=cat, title=title, body=body, top=top, sort=i))
    session.commit()
    return stats


def _zones(count: int, cap: int) -> list[dict]:
    zones = []
    left = count
    for i, (name, share, zcap) in enumerate(ZONE_SHARES):
        n = left if i == len(ZONE_SHARES) - 1 else round(count * share)
        left -= n
        zones.append({"name": name, "count": max(0, n), "capacity": zcap})
    return zones


def _seed_classes(
    session: Session,
    rng: random.Random,
    alex: Member,
    others: list[Member],
    today: date,
    featured_day: date,
    now: datetime,
) -> dict[str, int]:
    aid = alex.id
    created = now - timedelta(days=3)
    n_classes = n_bookings = 0
    featured_ids: dict[str, int] = {}
    alex_spin_day = featured_day + timedelta(days=2)

    for gym_index, (gid, *_rest) in enumerate(GYMS):
        for offset in range(-7, 14):
            day = today + timedelta(days=offset)
            weekday = 0 if day == featured_day else day.weekday()
            slots = TEMPLATE[weekday]
            if gid != "wigan":
                slots = slots[gym_index % 2 :: 2]
            for hhmm, name in slots:
                spec = CLASS_TYPES[name]
                instructor = INSTRUCTORS[
                    (offset + len(hhmm) + gym_index + sum(map(ord, name)) % 5) % 6
                ]
                cls = ClassSession(
                    gym_id=gid,
                    name=name,
                    starts_at=local_dt(day, hhmm),
                    instructor=instructor,
                    **spec,
                )
                featured = gid == "wigan" and day == featured_day and hhmm >= "18:00"
                if featured and name == "Bodypump":
                    cls.instructor = "Tom"
                    cls.cover_instructor = "Priya"
                session.add(cls)
                session.flush()
                n_classes += 1
                cap = cls.capacity
                if featured:
                    featured_ids[name] = cls.id
                    target = {"Spin": cap - 4, "JD Burn: Strength": cap - 2, "Bodypump": cap - 15,
                              "JD Engine": cap}[name]  # fmt: skip
                else:
                    target = int(cap * rng.uniform(0.35, 1.0))
                pool = rng.sample(others, k=min(len(others), target + 3))
                for j, m in enumerate(pool[:target]):
                    session.add(
                        Booking(
                            member_id=m.id,
                            class_id=cls.id,
                            created_at=created,
                            placeholder=True,
                            spot_label=f"bike {j + 1}" if name == "Spin" else None,
                        )
                    )
                    n_bookings += 1
                if target >= cap and not featured:
                    for m in pool[target : target + rng.randint(0, 2)]:
                        session.add(
                            WaitlistEntry(
                                member_id=m.id,
                                class_id=cls.id,
                                created_at=created,
                                placeholder=True,
                            )
                        )
                if featured and name == "JD Engine":
                    session.add(
                        WaitlistEntry(
                            member_id=pool[target].id,
                            class_id=cls.id,
                            created_at=created,
                            placeholder=True,
                        )
                    )
                    session.add(
                        WaitlistEntry(
                            member_id=aid,
                            class_id=cls.id,
                            created_at=created + timedelta(hours=2),
                        )
                    )
                if featured and name == "Bodypump":
                    session.add(Booking(member_id=aid, class_id=cls.id, created_at=created))
                if gid == "wigan" and day == alex_spin_day and name == "Spin" and hhmm >= "18:00":
                    session.add(
                        Booking(
                            member_id=aid, class_id=cls.id, created_at=created, spot_label="bike 14"
                        )
                    )
                # Past classes Alex went to (for the Past tab), already rated.
                if (
                    gid == "wigan"
                    and offset in (-6, -4, -1)
                    and hhmm >= "17:00"
                    and name in ("Bodypump", "Spin", "JD Burn: Strength")
                ):
                    session.add(Booking(member_id=aid, class_id=cls.id, created_at=created))
                    session.add(
                        Rating(
                            member_id=aid,
                            class_id=cls.id,
                            score=4,
                            tags=["Great music"],
                            created_at=cls.starts_at + timedelta(hours=2),
                        )
                    )
    session.commit()
    return {
        "classes": n_classes,
        "bookings": n_bookings,
        **{f"class:{k}": v for k, v in featured_ids.items()},
    }


def _seed_visits(
    session: Session, rng: random.Random, aid: int, today: date, local_now: datetime
) -> int:
    """Ten weeks of door-scan visits: the last six full weeks meet the 4-visit goal."""
    this_week = week_start(today)
    count = 0
    labels = [None, None, "Push day", "Pull day", "Leg day", None]
    for weeks_back in range(10, -1, -1):
        start = this_week - timedelta(weeks=weeks_back)
        if weeks_back == 0:
            days = [d for d in (0, 2, 4, 6) if start + timedelta(days=d) < today]
        elif weeks_back <= 6:
            days = sorted(rng.sample(range(7), k=rng.choice([4, 4, 5])))
        else:
            days = sorted(rng.sample(range(7), k=rng.choice([2, 3])))
        for d in days:
            day = start + timedelta(days=d)
            morning = rng.random() < 0.35
            start_t = time(6, rng.randint(15, 45)) if morning else time(17, rng.randint(5, 55))
            dur = rng.randint(55, 95)
            check_in = clock.from_local(datetime.combine(day, start_t))
            session.add(
                Visit(
                    member_id=aid,
                    gym_id="wigan",
                    checked_in_at=check_in,
                    checked_out_at=check_in + timedelta(minutes=dur),
                    label=rng.choice(labels),
                )
            )
            count += 1
    # Today's early visit, if the morning has passed.
    if local_now.time() > time(8, 0):
        check_in = clock.from_local(datetime.combine(today, time(6, 31)))
        session.add(
            Visit(
                member_id=aid,
                gym_id="wigan",
                checked_in_at=check_in,
                checked_out_at=check_in + timedelta(minutes=69),
                label="Push day",
            )
        )
        count += 1
    session.commit()
    return count


def _seed_notifications(session: Session, aid: int, now: datetime, stats: dict) -> None:
    bodypump = stats.get("class:Bodypump")
    items = [
        ("quiet", "Wigan is quiet now", "38 people in. Good time to go.", 1, "/gyms/wigan/live", None),
        ("cover", "Cover for Bodypump", "Priya is taking the 19:15 class. Your space is safe.", 3,
         f"/classes/{bodypump}" if bodypump else "/classes", "PR"),
        ("waitlist", "Up to #2 on the waitlist",
         "JD Engine at 20:00. We'll offer you a space if one opens.", 6, "/bookings", None),
        ("cash", "You earned £2.00 JD Cash", "A streak bonus for training every week. Nice.", 30,
         "/rewards", "£"),
        ("payment", "Payment taken", "£34.99 for PLUS+. Receipt in Payments.", 140, "/payments", None),
    ]  # fmt: skip
    for kind, title, body, hours_ago, route, badge in items:
        session.add(
            Notification(
                member_id=aid,
                kind=kind,
                title=title,
                body=body,
                created_at=now - timedelta(hours=hours_ago),
                read=hours_ago > 24,
                route=route,
                badge=badge,
            )
        )


def reset_and_seed() -> dict[str, int]:
    db.reset_schema()
    with Session(db.get_engine()) as session:
        return seed(session)


def main() -> None:
    settings = get_settings()
    db.init_engine(settings.database_url)
    stats = reset_and_seed()
    summary = ", ".join(f"{k}={v}" for k, v in stats.items() if not k.startswith("class:"))
    print(f"Seeded demo data ({summary}). Sign in as {ALEX_EMAIL}.")


if __name__ == "__main__":
    main()
