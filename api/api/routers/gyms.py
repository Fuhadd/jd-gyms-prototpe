"""Gyms and live occupancy. Screens: Home, LiveGym, GymFinder, GymInfo, JoinGym, ContactGym."""

from __future__ import annotations

import math
from datetime import time

from fastapi import APIRouter, Query, status
from pydantic import Field
from sqlmodel import select

from .. import clock
from ..errors import bad_request, not_found, responses
from ..models import Gym, Member, QuietAlert
from ..schemas_common import ApiModel, OkResponse, UtcDateTime
from ..security import CurrentDep, OptionalCurrentDep, SessionDep
from ..typical import (
    LEVEL_LABEL,
    QUIET_BELOW,
    busy_from,
    curve_for,
    level,
    now_index,
    point_times,
    quiet_after,
)

router = APIRouter(tags=["Gyms"])

# Where the demo phone "is" when no location is given (central Wigan).
DEMO_LOCATION = (53.5364, -2.6431)
WEEKDAY_PLURAL = [
    "Mondays",
    "Tuesdays",
    "Wednesdays",
    "Thursdays",
    "Fridays",
    "Saturdays",
    "Sundays",
]


def miles(a: tuple[float, float], b: tuple[float, float]) -> float:
    lat1, lon1, lat2, lon2 = map(math.radians, (*a, *b))
    h = (
        math.sin((lat2 - lat1) / 2) ** 2
        + math.cos(lat1) * math.cos(lat2) * math.sin((lon2 - lon1) / 2) ** 2
    )
    return 3958.8 * 2 * math.asin(math.sqrt(h))


class GymSummary(ApiModel):
    id: str = Field(examples=["wigan"])
    name: str = Field(examples=["JD Gyms Wigan"])
    town: str = Field(examples=["Wigan"])
    address: str = Field(examples=["Robin Park, Wigan"])
    lat: float = Field(examples=[53.5448])
    lon: float = Field(examples=[-2.6537])
    distance_mi: float = Field(examples=[0.8])
    distance_label: str = Field(examples=["0.8 mi"])
    opening: str = Field(examples=["Open 24/7"])
    count: int = Field(examples=[38], description="People in right now.")
    capacity: int = Field(examples=[260])
    level: str = Field(examples=["quiet"], description="quiet | busy | very_busy")
    level_label: str = Field(examples=["Quiet"])
    is_home: bool = Field(examples=[True])


class GymDetail(GymSummary):
    phone: str = Field(examples=["01632 960000"])
    email: str = Field(examples=["wigan@example.com"])
    staffed_weekdays: str = Field(examples=["Mon–Fri 09:00–21:00"])
    staffed_weekend: str = Field(examples=["10:00–16:00"])
    staffed_now: bool = Field(examples=[True])
    staffed_today: str = Field(examples=["09:00 – 21:00"])
    facilities: list[str] = Field(examples=[["Hybrid Training Zone", "Free weights"]])
    usually_busy_from: str | None = Field(examples=["17:00"])


def _parse_near(near: str | None) -> tuple[float, float]:
    if not near:
        return DEMO_LOCATION
    try:
        lat, lon = (float(x) for x in near.split(","))
    except ValueError as exc:
        raise bad_request("invalid_near", "near must be 'lat,lon'.") from exc
    return lat, lon


def summary(gym: Gym, member: Member | None, near: tuple[float, float]) -> GymSummary:
    d = miles(near, (gym.lat, gym.lon))
    lvl = level(gym.current_count, gym.capacity)
    return GymSummary(
        id=gym.id,
        name=gym.name,
        town=gym.town,
        address=gym.address,
        lat=gym.lat,
        lon=gym.lon,
        distance_mi=round(d, 1),
        distance_label=f"{d:.1f} mi",
        opening=gym.opening,
        count=gym.current_count,
        capacity=gym.capacity,
        level=lvl,
        level_label=LEVEL_LABEL[lvl],
        is_home=member is not None and member.home_gym_id == gym.id,
    )


def _staffed(local) -> tuple[bool, str]:
    if local.weekday() < 5:
        start, end = time(9), time(21)
    else:
        start, end = time(10), time(16)
    return start <= local.time() < end, f"{start:%H:%M} – {end:%H:%M}"


@router.get(
    "/gyms",
    response_model=list[GymSummary],
    summary="Find a gym",
    description="Gyms nearest first, with live busyness. `near` is 'lat,lon'; without it the "
    "demo location in Wigan is used. `q` matches town, name or address. Screens: GymFinder, "
    "JoinGym. Works without signing in (for Join).",
    responses=responses(400),
)
def list_gyms(
    session: SessionDep,
    cur: OptionalCurrentDep,
    near: str | None = Query(None, examples=["53.5364,-2.6431"]),
    q: str | None = Query(None, examples=["wig"]),
):
    point = _parse_near(near)
    gyms = session.exec(select(Gym)).all()
    if q:
        needle = q.strip().lower()
        gyms = [g for g in gyms if needle in f"{g.town} {g.name} {g.address}".lower()]
    member = cur.member if cur else None
    out = [summary(g, member, point) for g in gyms]
    return sorted(out, key=lambda g: g.distance_mi)


@router.get(
    "/gyms/{gym_id}",
    response_model=GymDetail,
    summary="Gym info",
    description="Address, staffed hours, facilities and live count. Screens: GymInfo, ContactGym.",
    responses=responses(404),
)
def get_gym(
    gym_id: str, session: SessionDep, cur: OptionalCurrentDep, near: str | None = Query(None)
):
    gym = session.get(Gym, gym_id)
    if gym is None:
        raise not_found("Gym")
    local = clock.local_now()
    staffed_now, staffed_today = _staffed(local)
    s = summary(gym, cur.member if cur else None, _parse_near(near))
    return GymDetail(
        **s.model_dump(),
        phone=gym.phone,
        email=gym.email,
        staffed_weekdays=gym.staffed_weekdays,
        staffed_weekend=gym.staffed_weekend,
        staffed_now=staffed_now,
        staffed_today=staffed_today,
        facilities=gym.facilities,
        usually_busy_from=busy_from(local, gym.id),
    )


class Zone(ApiModel):
    name: str = Field(examples=["Free weights"])
    count: int = Field(examples=[64])
    level: str = Field(examples=["very_busy"])
    label: str = Field(examples=["Very busy"], description="'Space free' when quiet.")


class CurvePoint(ApiModel):
    time: str = Field(examples=["18:00"])
    fraction: float = Field(examples=[0.72], description="Typical share of capacity.")


class Typical(ApiModel):
    day_label: str = Field(examples=["Mondays"])
    points: list[CurvePoint]
    now_index: int | None = Field(examples=[9], description="Index of the 'Now' bar, if open.")


class Hybrid(ApiModel):
    rigs_free: int = Field(examples=[2])
    rigs_total: int = Field(examples=[6])


class Occupancy(ApiModel):
    gym_id: str = Field(examples=["wigan"])
    town: str = Field(examples=["Wigan"])
    count: int = Field(examples=[164])
    capacity: int = Field(examples=[260])
    fraction: float = Field(examples=[0.63])
    level: str = Field(examples=["busy"])
    level_label: str = Field(examples=["Busy"])
    updated_at: UtcDateTime
    zones: list[Zone]
    hybrid: Hybrid
    typical: Typical
    quiet_after: str | None = Field(examples=["20:30"])
    quiet_threshold: int = Field(examples=[91], description="Below this count it's 'quiet'.")
    alert_active: bool = Field(examples=[False], description="A quiet alert is waiting.")


@router.get(
    "/gyms/{gym_id}/occupancy",
    response_model=Occupancy,
    summary="Live occupancy",
    description="People in now, capacity, by zone, the typical day curve with a 'Now' marker "
    "and the time it usually gets quiet. The app polls this every 10 seconds. Screens: Home, "
    "LiveGym.",
    responses=responses(401, 404),
)
def occupancy(gym_id: str, session: SessionDep, cur: CurrentDep):
    gym = session.get(Gym, gym_id)
    if gym is None:
        raise not_found("Gym")
    local = clock.local_now()
    lvl = level(gym.current_count, gym.capacity)
    zones = []
    for z in gym.zones or []:
        zl = level(z["count"], z["capacity"])
        label = "Space free" if zl == "quiet" else LEVEL_LABEL[zl]
        zones.append(Zone(name=z["name"], count=z["count"], level=zl, label=label))
    curve = curve_for(local.weekday(), gym.id)
    alert = session.exec(
        select(QuietAlert).where(
            QuietAlert.member_id == cur.member.id,
            QuietAlert.gym_id == gym.id,
            QuietAlert.active == True,  # noqa: E712
        )
    ).first()
    return Occupancy(
        gym_id=gym.id,
        town=gym.town,
        count=gym.current_count,
        capacity=gym.capacity,
        fraction=round(gym.current_count / gym.capacity, 3),
        level=lvl,
        level_label=LEVEL_LABEL[lvl],
        updated_at=gym.occupancy_updated_at or clock.now(),
        zones=zones,
        hybrid=Hybrid(rigs_free=gym.hybrid_rigs_free, rigs_total=gym.hybrid_rigs_total),
        typical=Typical(
            day_label=WEEKDAY_PLURAL[local.weekday()],
            points=[
                CurvePoint(time=t, fraction=f) for t, f in zip(point_times(), curve, strict=True)
            ],
            now_index=now_index(local),
        ),
        quiet_after=quiet_after(local, gym.id),
        quiet_threshold=round(gym.capacity * QUIET_BELOW),
        alert_active=alert is not None,
    )


class QuietAlertRequest(ApiModel):
    threshold: int | None = Field(
        default=None, ge=1, examples=[91], description="Defaults to the gym's 'quiet' level."
    )


class QuietAlertOut(ApiModel):
    id: int = Field(examples=[3])
    gym_id: str = Field(examples=["wigan"])
    threshold: int = Field(examples=[91])
    active: bool = Field(examples=[True])
    message: str = Field(examples=["We'll tell you when Wigan drops below 91 people."])


@router.post(
    "/gyms/{gym_id}/quiet-alert",
    status_code=status.HTTP_201_CREATED,
    response_model=QuietAlertOut,
    summary="Tell me when it's quiet",
    description="Creates a one-off alert. When the live count drops below the threshold, a "
    "notification is created (the app also shows a local notification). Creating a second "
    "alert for the same gym replaces the first. Screen: LiveGym.",
    responses=responses(401, 404),
)
def create_quiet_alert(gym_id: str, body: QuietAlertRequest, cur: CurrentDep, session: SessionDep):
    gym = session.get(Gym, gym_id)
    if gym is None:
        raise not_found("Gym")
    for old in session.exec(
        select(QuietAlert).where(
            QuietAlert.member_id == cur.member.id,
            QuietAlert.gym_id == gym_id,
            QuietAlert.active == True,  # noqa: E712
        )
    ).all():
        old.active = False
        session.add(old)
    threshold = body.threshold or round(gym.capacity * QUIET_BELOW)
    alert = QuietAlert(
        member_id=cur.member.id or 0, gym_id=gym_id, threshold=threshold, created_at=clock.now()
    )
    session.add(alert)
    session.commit()
    session.refresh(alert)
    return QuietAlertOut(
        id=alert.id or 0,
        gym_id=gym_id,
        threshold=threshold,
        active=True,
        message=f"We'll tell you when {gym.town} drops below {threshold} people.",
    )


@router.delete(
    "/gyms/{gym_id}/quiet-alert",
    response_model=OkResponse,
    summary="Cancel quiet alert",
    description="Turns off a waiting quiet alert for this gym. Screen: LiveGym.",
    responses=responses(401),
)
def delete_quiet_alert(gym_id: str, cur: CurrentDep, session: SessionDep):
    for a in session.exec(
        select(QuietAlert).where(
            QuietAlert.member_id == cur.member.id,
            QuietAlert.gym_id == gym_id,
            QuietAlert.active == True,  # noqa: E712
        )
    ).all():
        a.active = False
        session.add(a)
    session.commit()
    return OkResponse(message="Alert off.")


class HomeGymRequest(ApiModel):
    gym_id: str = Field(examples=["wigan"])


@router.put(
    "/members/me/home-gym",
    response_model=GymSummary,
    summary="Set home gym",
    description="Makes this gym the member's home gym. Screen: GymInfo ('This is my home gym').",
    responses=responses(401, 404),
)
def set_home_gym(body: HomeGymRequest, cur: CurrentDep, session: SessionDep):
    gym = session.get(Gym, body.gym_id)
    if gym is None:
        raise not_found("Gym")
    cur.member.home_gym_id = gym.id
    session.add(cur.member)
    session.commit()
    s = summary(gym, cur.member, DEMO_LOCATION)
    return s
