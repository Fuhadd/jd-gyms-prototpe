"""Classes, bookings, waitlist and ratings.

Screens: Classes, ClassFilters, ClassDetail, Booked, MyBookings, CancelBooking, SpotOffered,
RateClass, Home (Up next).
"""

from __future__ import annotations

from datetime import date, datetime, timedelta
from typing import Literal

from fastapi import APIRouter, Query, status
from pydantic import Field
from sqlmodel import select

from .. import clock
from ..errors import ApiError, conflict, forbidden, not_found, responses
from ..models import Booking, ClassSession, Gym, Member, Rating, WaitlistEntry
from ..schemas_common import ApiModel, OkResponse, UtcDateTime
from ..security import CurrentDep, SessionDep
from ..services import classes as rules
from ..services.access import access_for, active_freeze

router = APIRouter(tags=["Classes"])

CATEGORIES = ["Strength", "Cardio", "Cycle", "Mind & body", "HIIT"]
INTENSITIES = ["Easy", "Medium", "Hard"]

ClassState = Literal[
    "book", "booked", "waitlist", "waitlisted", "offered", "full", "started", "ended"
]


class ClassSummary(ApiModel):
    id: int = Field(examples=[118])
    gym_id: str = Field(examples=["wigan"])
    name: str = Field(examples=["Bodypump"])
    brand: str | None = Field(examples=["Les Mills"])
    category: str = Field(examples=["Strength"])
    intensity: str = Field(examples=["Medium"])
    starts_at: UtcDateTime
    ends_at: UtcDateTime
    time_label: str = Field(examples=["19:15"], description="Local start time.")
    end_time_label: str = Field(examples=["20:10"])
    day_label: str = Field(examples=["Today"])
    part_of_day: str = Field(examples=["evening"], description="morning | daytime | evening")
    duration_min: int = Field(examples=[55])
    studio: str = Field(examples=["Studio 1"])
    instructor: str = Field(examples=["Tom"])
    cover_instructor: str | None = Field(examples=["Priya"])
    capacity: int = Field(examples=[32])
    spaces_left: int = Field(examples=[14])
    space_label: str = Field(examples=["spaces"], description="'bikes' for Spin.")
    spaces_text: str = Field(examples=["14 spaces left"])
    low_spaces: bool = Field(
        examples=[False], description="3 or fewer left: show in warning colour."
    )
    waitlist_count: int = Field(examples=[1])
    usually_full_by: str | None = Field(examples=["18:00"])
    state: ClassState = Field(examples=["booked"])
    booking_id: int | None = Field(default=None, examples=[903])
    spot_label: str | None = Field(default=None, examples=["bike 14"])
    waitlist_id: int | None = Field(default=None, examples=[41])
    waitlist_position: int | None = Field(default=None, examples=[2])
    free_cancel_until: UtcDateTime
    free_cancel_label: str = Field(examples=["17:15"])
    reminder_label: str = Field(examples=["18:15"], description="Local time of the reminder.")


def summary(session, cls: ClassSession, member: Member | None) -> ClassSummary:
    rules.process_waitlist(session, cls)
    c = rules.counts(session, cls)
    left = c.spaces_left(cls.capacity)
    now = clock.now()
    local = clock.to_local(cls.starts_at)
    end = rules.ends_at(cls)
    booking = entry = None
    if member is not None:
        booking = session.exec(
            select(Booking).where(
                Booking.class_id == cls.id,
                Booking.member_id == member.id,
                Booking.status == "booked",
            )
        ).first()
        entry = session.exec(
            select(WaitlistEntry).where(
                WaitlistEntry.class_id == cls.id,
                WaitlistEntry.member_id == member.id,
                WaitlistEntry.status.in_(["waiting", "offered"]),  # type: ignore[attr-defined]
            )
        ).first()
    if end <= now:
        state: ClassState = "ended"
    elif booking:
        state = "booked"
    elif cls.starts_at <= now:
        state = "started"
    elif entry and entry.status == "offered":
        state = "offered"
    elif entry:
        state = "waitlisted"
    elif left > 0:
        state = "book"
    else:
        state = "waitlist"
    unit = cls.space_label
    if left == 0:
        n = c.waiting + c.offered
        text = f"Full · {n} on the waitlist" if n else "Full · join the waitlist"
    else:
        one = unit[:-1] if left == 1 else unit
        text = f"{left} {one} left"
    cutoff = rules.free_cancel_until(cls)
    return ClassSummary(
        id=cls.id or 0,
        gym_id=cls.gym_id,
        name=cls.name,
        brand=cls.brand,
        category=cls.category,
        intensity=cls.intensity,
        starts_at=cls.starts_at,
        ends_at=end,
        time_label=f"{local:%H:%M}",
        end_time_label=f"{clock.to_local(end):%H:%M}",
        day_label=rules.day_label(local.date()),
        part_of_day=rules.part_of_day(local),
        duration_min=cls.duration_min,
        studio=cls.studio,
        instructor=cls.instructor,
        cover_instructor=cls.cover_instructor,
        capacity=cls.capacity,
        spaces_left=left,
        space_label=unit,
        spaces_text=text,
        low_spaces=0 < left <= 3,
        waitlist_count=c.waiting + c.offered,
        usually_full_by=cls.usually_full_by,
        state=state,
        booking_id=booking.id if booking else None,
        spot_label=booking.spot_label if booking else None,
        waitlist_id=entry.id if entry else None,
        waitlist_position=rules.position(session, entry) if entry else None,
        free_cancel_until=cutoff,
        free_cancel_label=f"{clock.to_local(cutoff):%H:%M}",
        reminder_label=f"{clock.to_local(cls.starts_at - rules.REMINDER_BEFORE):%H:%M}",
    )


class ClassList(ApiModel):
    date: date
    gym_id: str = Field(examples=["wigan"])
    gym_name: str = Field(examples=["Wigan"])
    classes: list[ClassSummary]
    total_for_day: int = Field(examples=[8], description="Before filters.")
    upcoming_bookings: int = Field(examples=[2], description="For the 'My bookings · 2' chip.")


def _csv(value: str | None, allowed: list[str]) -> set[str]:
    if not value:
        return set()
    lookup = {a.lower(): a for a in allowed}
    out = set()
    for part in value.split(","):
        key = part.strip().lower()
        if key in ("", "all"):
            continue
        if key not in lookup:
            raise ApiError(422, "validation_error", f"Unknown value '{part.strip()}'.")
        out.add(lookup[key])
    return out


def _upcoming_count(session, member: Member) -> int:
    now = clock.now()
    rows = session.exec(
        select(Booking, ClassSession)
        .join(ClassSession, ClassSession.id == Booking.class_id)
        .where(
            Booking.member_id == member.id,
            Booking.status == "booked",
            ClassSession.starts_at > now,
        )
    ).all()
    return len(rows)


@router.get(
    "/classes",
    response_model=ClassList,
    summary="Timetable for a day",
    description="Classes at a gym on one day, with the member's state on each (book, booked, "
    "waitlist, waitlisted, offered, full, started, ended). Filters: `type` and `intensity` "
    "take comma-separated values, `time_of_day` is morning | daytime | evening, `has_space` "
    "hides full classes. Screens: Classes, ClassFilters.",
    responses=responses(401, 404, 422),
)
def list_classes(
    cur: CurrentDep,
    session: SessionDep,
    gym_id: str | None = Query(None, examples=["wigan"], description="Defaults to home gym."),
    date_: date | None = Query(None, alias="date", examples=["2026-12-07"]),
    type_: str | None = Query(None, alias="type", examples=["Strength,Cycle"]),
    time_of_day: Literal["morning", "daytime", "evening"] | None = Query(None),
    intensity: str | None = Query(None, examples=["Medium"]),
    has_space: bool = Query(False),
):
    gym = session.get(Gym, gym_id or cur.member.home_gym_id)
    if gym is None:
        raise not_found("Gym")
    day = date_ or clock.today()
    start = clock.from_local(datetime.combine(day, datetime.min.time()))
    end = start + timedelta(days=1)
    rows = session.exec(
        select(ClassSession)
        .where(
            ClassSession.gym_id == gym.id,
            ClassSession.starts_at >= start,
            ClassSession.starts_at < end,
        )
        .order_by(ClassSession.starts_at)
    ).all()
    types = _csv(type_, CATEGORIES)
    intensities = _csv(intensity, INTENSITIES)
    items = [summary(session, c, cur.member) for c in rows]
    total = len(items)
    if types:
        items = [i for i in items if i.category in types]
    if intensities:
        items = [i for i in items if i.intensity in intensities]
    if time_of_day:
        items = [i for i in items if i.part_of_day == time_of_day]
    if has_space:
        items = [i for i in items if i.spaces_left > 0 or i.state == "booked"]
    return ClassList(
        date=day,
        gym_id=gym.id,
        gym_name=gym.town,
        classes=items,
        total_for_day=total,
        upcoming_bookings=_upcoming_count(session, cur.member),
    )


def _get_class(session, class_id: int) -> ClassSession:
    cls = session.get(ClassSession, class_id)
    if cls is None:
        raise not_found("Class")
    return cls


@router.get(
    "/classes/{class_id}",
    response_model=ClassSummary,
    summary="Class detail",
    description="One class with spaces, cover instructor, the free-cancel time and the "
    "reminder time. Screens: ClassDetail, CancelBooking, Booked.",
    responses=responses(401, 404),
)
def get_class(class_id: int, cur: CurrentDep, session: SessionDep):
    return summary(session, _get_class(session, class_id), cur.member)


class BookingOut(ApiModel):
    id: int = Field(examples=[903])
    status: str = Field(examples=["booked"], description="booked | cancelled | late_cancelled")
    spot_label: str | None = Field(examples=["bike 14"])
    created_at: UtcDateTime
    rated: bool = Field(default=False, examples=[False])
    attended: bool = Field(default=False, examples=[False])
    klass: ClassSummary = Field(alias="class")

    model_config = ApiModel.model_config | {"populate_by_name": True}


def booking_out(session, b: Booking, member: Member) -> BookingOut:
    cls = session.get(ClassSession, b.class_id)
    assert cls is not None
    rated = (
        session.exec(
            select(Rating).where(Rating.member_id == member.id, Rating.class_id == cls.id)
        ).first()
        is not None
    )
    return BookingOut(
        id=b.id or 0,
        status=b.status,
        spot_label=b.spot_label,
        created_at=b.created_at,
        rated=rated,
        attended=b.status == "booked" and rules.ends_at(cls) <= clock.now(),
        klass=summary(session, cls, member),
    )


def _check_can_attend(session, member: Member, cls: ClassSession) -> None:
    local_day = clock.to_local(cls.starts_at).date()
    if active_freeze(session, member.id or 0, local_day):
        raise conflict("frozen_on_date", "Your membership is frozen on that day.")
    access = access_for(session, member, local_day)
    if not access.allowed:
        raise forbidden("membership_inactive", "Your membership doesn't cover that day.")


@router.post(
    "/classes/{class_id}/book",
    status_code=status.HTTP_201_CREATED,
    response_model=BookingOut,
    summary="Book a class",
    description="Books a space. Errors: `class_full` (409, join the waitlist), "
    "`already_booked` (409), `class_started` (409), `frozen_on_date` (409), "
    "`membership_inactive` (403). Screen: ClassDetail > Booked.",
    responses=responses(401, 403, 404, 409),
)
def book(class_id: int, cur: CurrentDep, session: SessionDep):
    cls = _get_class(session, class_id)
    member = cur.member
    if cls.starts_at <= clock.now():
        raise conflict("class_started", "This class has already started.")
    existing = session.exec(
        select(Booking).where(
            Booking.class_id == cls.id, Booking.member_id == member.id, Booking.status == "booked"
        )
    ).first()
    if existing:
        raise conflict("already_booked", "You're already booked on this class.")
    _check_can_attend(session, member, cls)
    rules.process_waitlist(session, cls)
    my_entry = session.exec(
        select(WaitlistEntry).where(
            WaitlistEntry.class_id == cls.id,
            WaitlistEntry.member_id == member.id,
            WaitlistEntry.status == "offered",
        )
    ).first()
    if my_entry:  # booking while holding an offer is the same as claiming it
        return claim(my_entry.id or 0, cur, session)
    if rules.counts(session, cls).spaces_left(cls.capacity) <= 0:
        raise conflict("class_full", "This class is full. Join the waitlist instead.")
    b = Booking(
        member_id=member.id or 0,
        class_id=cls.id or 0,
        created_at=clock.now(),
        spot_label=rules.next_spot_label(session, cls),
    )
    session.add(b)
    session.commit()
    session.refresh(b)
    return booking_out(session, b, member)


class WaitlistOut(ApiModel):
    id: int = Field(examples=[41])
    status: str = Field(
        examples=["waiting"], description="waiting | offered | claimed | passed | expired | left"
    )
    position: int | None = Field(examples=[2])
    offer_expires_at: UtcDateTime | None = None
    offer_seconds_left: int | None = Field(default=None, examples=[899])
    klass: ClassSummary = Field(alias="class")

    model_config = ApiModel.model_config | {"populate_by_name": True}


def waitlist_out(session, e: WaitlistEntry, member: Member) -> WaitlistOut:
    cls = session.get(ClassSession, e.class_id)
    assert cls is not None
    s = summary(session, cls, member)  # processes expiry first
    session.refresh(e)
    left = None
    if e.status == "offered" and e.offer_expires_at:
        left = max(0, int((e.offer_expires_at - clock.now()).total_seconds()))
    return WaitlistOut(
        id=e.id or 0,
        status=e.status,
        position=rules.position(session, e) if e.status in ("waiting", "offered") else None,
        offer_expires_at=e.offer_expires_at if e.status == "offered" else None,
        offer_seconds_left=left,
        klass=s,
    )


@router.post(
    "/classes/{class_id}/waitlist",
    status_code=status.HTTP_201_CREATED,
    response_model=WaitlistOut,
    summary="Join the waitlist",
    description="Adds the member to the end of a full class's waitlist and returns their "
    "position. Errors: `class_has_space` (409, book instead), `already_waitlisted` (409), "
    "`already_booked` (409). Screen: Classes.",
    responses=responses(401, 403, 404, 409),
)
def join_waitlist(class_id: int, cur: CurrentDep, session: SessionDep):
    cls = _get_class(session, class_id)
    member = cur.member
    if cls.starts_at <= clock.now():
        raise conflict("class_started", "This class has already started.")
    _check_can_attend(session, member, cls)
    rules.process_waitlist(session, cls)
    if session.exec(
        select(Booking).where(
            Booking.class_id == cls.id, Booking.member_id == member.id, Booking.status == "booked"
        )
    ).first():
        raise conflict("already_booked", "You're already booked on this class.")
    if session.exec(
        select(WaitlistEntry).where(
            WaitlistEntry.class_id == cls.id,
            WaitlistEntry.member_id == member.id,
            WaitlistEntry.status.in_(["waiting", "offered"]),  # type: ignore[attr-defined]
        )
    ).first():
        raise conflict("already_waitlisted", "You're already on the waitlist.")
    c = rules.counts(session, cls)
    if c.spaces_left(cls.capacity) > 0 and c.waiting == 0:
        raise conflict("class_has_space", "There's a space. Book it instead.")
    e = WaitlistEntry(member_id=member.id or 0, class_id=cls.id or 0, created_at=clock.now())
    session.add(e)
    session.commit()
    session.refresh(e)
    return waitlist_out(session, e, member)


def _my_entry(session, entry_id: int, member: Member) -> WaitlistEntry:
    e = session.get(WaitlistEntry, entry_id)
    if e is None or e.member_id != member.id:
        raise not_found("Waitlist place")
    return e


@router.get(
    "/waitlist/{entry_id}",
    response_model=WaitlistOut,
    summary="Waitlist place",
    description="Status of one waitlist place, including a live offer and seconds left to "
    "claim it. Screen: SpotOffered.",
    responses=responses(401, 404),
)
def get_waitlist(entry_id: int, cur: CurrentDep, session: SessionDep):
    return waitlist_out(session, _my_entry(session, entry_id, cur.member), cur.member)


@router.post(
    "/waitlist/{entry_id}/claim",
    status_code=status.HTTP_201_CREATED,
    response_model=BookingOut,
    summary="Claim an offered space",
    description="Turns an open offer into a booking. Errors: `offer_expired` (410) after 15 "
    "minutes, `no_offer` (409) if no space was offered. Screen: SpotOffered.",
    responses=responses(401, 404, 409, 410),
)
def claim(entry_id: int, cur: CurrentDep, session: SessionDep):
    e = _my_entry(session, entry_id, cur.member)
    cls = _get_class(session, e.class_id)
    rules.process_waitlist(session, cls)
    session.refresh(e)
    if e.status == "expired":
        raise ApiError(
            410, "offer_expired", "Sorry, the 15 minutes ran out and the space moved on."
        )
    if e.status != "offered":
        raise conflict("no_offer", "There's no space waiting for you yet.")
    e.status = "claimed"
    session.add(e)
    b = Booking(
        member_id=cur.member.id or 0,
        class_id=cls.id or 0,
        created_at=clock.now(),
        from_waitlist=True,
        spot_label=rules.next_spot_label(session, cls),
    )
    session.add(b)
    session.commit()
    session.refresh(b)
    return booking_out(session, b, cur.member)


@router.post(
    "/waitlist/{entry_id}/pass",
    response_model=OkResponse,
    summary="Pass an offered space on",
    description="Declines the offer. The space goes to the next person waiting. Screen: "
    "SpotOffered ('Pass it to the next person').",
    responses=responses(401, 404, 409),
)
def pass_offer(entry_id: int, cur: CurrentDep, session: SessionDep):
    e = _my_entry(session, entry_id, cur.member)
    if e.status != "offered":
        raise conflict("no_offer", "There's no offer to pass on.")
    e.status = "passed"
    session.add(e)
    session.commit()
    cls = _get_class(session, e.class_id)
    rules.process_waitlist(session, cls)
    return OkResponse(message="Passed on to the next person. Thanks.")


@router.delete(
    "/waitlist/{entry_id}",
    response_model=OkResponse,
    summary="Leave the waitlist",
    description="Removes the member from a waitlist. Screen: MyBookings.",
    responses=responses(401, 404),
)
def leave_waitlist(entry_id: int, cur: CurrentDep, session: SessionDep):
    e = _my_entry(session, entry_id, cur.member)
    was_offered = e.status == "offered"
    e.status = "left"
    session.add(e)
    session.commit()
    if was_offered:
        rules.process_waitlist(session, _get_class(session, e.class_id))
    return OkResponse(message="You've left the waitlist.")


class BookingsResponse(ApiModel):
    bookings: list[BookingOut]
    waitlist: list[WaitlistOut]


@router.get(
    "/bookings",
    response_model=BookingsResponse,
    summary="My bookings",
    description="`when=upcoming`: booked classes and waitlist places, soonest first. "
    "`when=past`: classes that have ended, newest first, with whether they've been rated. "
    "Screens: MyBookings, Home (Up next).",
    responses=responses(401),
)
def my_bookings(
    cur: CurrentDep,
    session: SessionDep,
    when: Literal["upcoming", "past"] = Query("upcoming"),
):
    now = clock.now()
    member = cur.member
    rows = session.exec(
        select(Booking, ClassSession)
        .join(ClassSession, ClassSession.id == Booking.class_id)
        .where(Booking.member_id == member.id, Booking.status == "booked")
        .order_by(ClassSession.starts_at)
    ).all()
    if when == "upcoming":
        bookings = [booking_out(session, b, member) for b, c in rows if rules.ends_at(c) > now]
        entries = session.exec(
            select(WaitlistEntry, ClassSession)
            .join(ClassSession, ClassSession.id == WaitlistEntry.class_id)
            .where(
                WaitlistEntry.member_id == member.id,
                WaitlistEntry.status.in_(["waiting", "offered"]),  # type: ignore[attr-defined]
                ClassSession.starts_at > now,
            )
            .order_by(ClassSession.starts_at)
        ).all()
        waitlist = [waitlist_out(session, e, member) for e, _ in entries]
        waitlist = [w for w in waitlist if w.status in ("waiting", "offered")]
        return BookingsResponse(bookings=bookings, waitlist=waitlist)
    past = [booking_out(session, b, member) for b, c in reversed(rows) if rules.ends_at(c) <= now]
    return BookingsResponse(bookings=past, waitlist=[])


class CancelResponse(ApiModel):
    late: bool = Field(examples=[False], description="Cancelled after the free-cancel time.")
    message: str = Field(examples=["Cancelled. Your space has gone to the next person."])


@router.delete(
    "/bookings/{booking_id}",
    response_model=CancelResponse,
    summary="Cancel a booking",
    description="Cancels a booking and offers the space to the next person waiting. Free "
    "until 2 hours before the start; after that it still cancels and is recorded as late "
    "(`late: true`). Error: `class_started` (409). Screen: CancelBooking.",
    responses=responses(401, 404, 409),
)
def cancel_booking(booking_id: int, cur: CurrentDep, session: SessionDep):
    b = session.get(Booking, booking_id)
    if b is None or b.member_id != cur.member.id or b.status != "booked":
        raise not_found("Booking")
    cls = _get_class(session, b.class_id)
    now = clock.now()
    if cls.starts_at <= now:
        raise conflict("class_started", "This class has already started.")
    late = now > rules.free_cancel_until(cls)
    b.status = "late_cancelled" if late else "cancelled"
    b.cancelled_at = now
    session.add(b)
    session.commit()
    rules.process_waitlist(session, cls)
    message = (
        "Cancelled. It was after the free-cancel time, so it's recorded as a late cancellation."
        if late
        else "Cancelled. Your space goes to the next person waiting."
    )
    return CancelResponse(late=late, message=message)


class RatingRequest(ApiModel):
    score: int = Field(ge=1, le=5, examples=[5], description="1 (awful) to 5 (loved it).")
    tags: list[str] = Field(default_factory=list, examples=[["Great music", "Loved the coach"]])
    comment: str | None = Field(default=None, max_length=1000, examples=["Brilliant energy."])


class RatingOut(ApiModel):
    id: int = Field(examples=[12])
    score: int = Field(examples=[5])
    message: str = Field(examples=["Thanks. Coaches see ratings, never your name."])


@router.post(
    "/classes/{class_id}/rating",
    status_code=status.HTTP_201_CREATED,
    response_model=RatingOut,
    summary="Rate a class",
    description="Rates a class the member was booked on, once it has ended. Errors: "
    "`class_not_ended` (409), `not_booked` (403), `already_rated` (409). Screen: RateClass.",
    responses=responses(401, 403, 404, 409, 422),
)
def rate(class_id: int, body: RatingRequest, cur: CurrentDep, session: SessionDep):
    cls = _get_class(session, class_id)
    if rules.ends_at(cls) > clock.now():
        raise conflict("class_not_ended", "You can rate this class once it's finished.")
    booked = session.exec(
        select(Booking).where(
            Booking.class_id == cls.id,
            Booking.member_id == cur.member.id,
            Booking.status == "booked",
        )
    ).first()
    if booked is None:
        raise forbidden("not_booked", "You can only rate classes you were booked on.")
    if session.exec(
        select(Rating).where(Rating.class_id == cls.id, Rating.member_id == cur.member.id)
    ).first():
        raise conflict("already_rated", "You've already rated this class.")
    r = Rating(
        member_id=cur.member.id or 0,
        class_id=cls.id or 0,
        score=body.score,
        tags=body.tags,
        comment=(body.comment or "").strip() or None,
        created_at=clock.now(),
    )
    session.add(r)
    session.commit()
    session.refresh(r)
    return RatingOut(
        id=r.id or 0, score=r.score, message="Thanks. Coaches see ratings, never your name."
    )


class PendingRating(ApiModel):
    klass: ClassSummary | None = Field(default=None, alias="class")

    model_config = ApiModel.model_config | {"populate_by_name": True}


@router.get(
    "/ratings/pending",
    response_model=PendingRating,
    summary="Class waiting for a rating",
    description="The most recent class the member was booked on that ended in the last 24 "
    "hours and hasn't been rated. The app prompts RateClass when this is set.",
    responses=responses(401),
)
def pending_rating(cur: CurrentDep, session: SessionDep):
    now = clock.now()
    rows = session.exec(
        select(Booking, ClassSession)
        .join(ClassSession, ClassSession.id == Booking.class_id)
        .where(
            Booking.member_id == cur.member.id,
            Booking.status == "booked",
            ClassSession.starts_at > now - timedelta(hours=26),
            ClassSession.starts_at < now,
        )
        .order_by(ClassSession.starts_at.desc())  # type: ignore[attr-defined]
    ).all()
    for _b, cls in rows:
        if rules.ends_at(cls) > now or rules.ends_at(cls) < now - timedelta(hours=24):
            continue
        if not session.exec(
            select(Rating).where(Rating.class_id == cls.id, Rating.member_id == cur.member.id)
        ).first():
            return PendingRating(klass=summary(session, cls, cur.member))
    return PendingRating(klass=None)
