"""Visits and progress. Screens: Progress, Home (This week tile)."""

from __future__ import annotations

from fastapi import APIRouter, Query
from pydantic import Field

from .. import clock
from ..models import Gym, Visit
from ..schemas_common import ApiModel, UtcDateTime
from ..security import CurrentDep, SessionDep
from ..services import progress as p
from ..services.access import active_freeze

router = APIRouter(tags=["Progress"])


class VisitOut(ApiModel):
    id: int = Field(examples=[412])
    gym_id: str = Field(examples=["wigan"])
    checked_in_at: UtcDateTime
    checked_out_at: UtcDateTime | None
    day_label: str = Field(examples=["Sun 6 Dec"])
    detail: str = Field(examples=["17:42 to 19:01 · Wigan"])
    duration_label: str = Field(examples=["1h 19"])


def visit_out(session, v: Visit) -> VisitOut:
    start = clock.to_local(v.checked_in_at)
    end = clock.to_local(v.checked_out_at) if v.checked_out_at else None
    gym = session.get(Gym, v.gym_id)
    where = v.label or (gym.town if gym else v.gym_id)
    detail = f"{start:%H:%M} to {end:%H:%M} · {where}" if end else f"{start:%H:%M} · {where}"
    return VisitOut(
        id=v.id or 0,
        gym_id=v.gym_id,
        checked_in_at=v.checked_in_at,
        checked_out_at=v.checked_out_at,
        day_label=f"{start:%a} {start.day} {start:%b}",
        detail=detail,
        duration_label=p.duration_label(p.minutes(v)),
    )


@router.get(
    "/visits",
    response_model=list[VisitOut],
    summary="Visit history",
    description="Door-scan visits, newest first. Screen: Progress (Recent visits).",
)
def visits(cur: CurrentDep, session: SessionDep, limit: int = Query(20, ge=1, le=200)):
    rows = list(reversed(p.visits_for(session, cur.member.id or 0)))[:limit]
    return [visit_out(session, v) for v in rows]


class MonthStats(ApiModel):
    month_label: str = Field(examples=["Nov"])
    visits: int = Field(examples=[14])
    average_label: str | None = Field(examples=["1h 14"])
    change_pct: int | None = Field(examples=[27])
    change_label: str | None = Field(examples=["+27%"])
    previous_month_label: str = Field(examples=["October"])


class ProgressSummary(ApiModel):
    streak_weeks: int = Field(examples=[6])
    streak_message: str = Field(examples=["One more visit by Sunday makes it 7."])
    streak_paused: bool = Field(examples=[False], description="True while frozen.")
    this_week: int = Field(examples=[3])
    weekly_goal: int = Field(examples=[4])
    month_name: str = Field(examples=["December"])
    month: MonthStats
    heat_map: list[list[str]] = Field(
        description="5 weeks (oldest first) x 7 days (Mon first): none | light | medium | "
        "strong | future."
    )
    recent: list[VisitOut]


@router.get(
    "/progress/summary",
    response_model=ProgressSummary,
    summary="Progress summary",
    description="Streak, this week against the weekly goal, last month's stats, a five-week "
    "heat map and recent visits. Everything comes from door scans. Screens: Progress, Home.",
)
def summary(cur: CurrentDep, session: SessionDep):
    m = cur.member
    streak = p.streak(session, m)
    week = p.this_week_visits(session, m)
    goal = m.weekly_goal
    paused = active_freeze(session, m.id or 0) is not None
    if paused:
        msg = "Paused while you're frozen. It picks up when you're back."
    elif week >= goal:
        msg = "This week counts. Keep it going."
    else:
        need = goal - week
        visits = "One more visit" if need == 1 else f"{need} more visits"
        msg = f"{visits} by Sunday makes it {streak + 1}."
    ms = p.month_stats(session, m)
    change = ms["change_pct"]
    recent = list(reversed(p.visits_for(session, m.id or 0)))[:5]
    return ProgressSummary(
        streak_weeks=streak,
        streak_message=msg,
        streak_paused=paused,
        this_week=week,
        weekly_goal=goal,
        month_name=clock.today().strftime("%B"),
        month=MonthStats(
            month_label=ms["month"].strftime("%b"),
            visits=ms["visits"],
            average_label=p.duration_label(ms["average_minutes"])
            if ms["average_minutes"]
            else None,
            change_pct=change,
            change_label=(f"+{change}%" if change >= 0 else f"{change}%")
            if change is not None
            else None,
            previous_month_label=ms["previous_month"].strftime("%B"),
        ),
        heat_map=p.heat_map(session, m),
        recent=[visit_out(session, v) for v in recent],
    )
