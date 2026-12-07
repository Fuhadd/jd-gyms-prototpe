"""Streaks and stats, all from door-scan visits.

A week (Monday to Sunday) counts towards the streak when it meets the member's weekly goal.
Weeks overlapping a freeze are paused: they neither count nor break the streak.
"""

from __future__ import annotations

from dataclasses import dataclass
from datetime import date, timedelta

from sqlmodel import Session, select

from .. import clock
from ..dates import add_months, week_start
from ..models import Freeze, Member, Visit


@dataclass
class WeekStats:
    start: date
    visits: int
    paused: bool


def visits_for(session: Session, member_id: int) -> list[Visit]:
    return list(
        session.exec(
            select(Visit).where(Visit.member_id == member_id).order_by(Visit.checked_in_at)
        ).all()
    )


def local_day(v: Visit) -> date:
    return clock.to_local(v.checked_in_at).date()


def frozen_weeks(session: Session, member_id: int) -> list[tuple[date, date]]:
    rows = session.exec(
        select(Freeze).where(Freeze.member_id == member_id, Freeze.status == "booked")
    ).all()
    return [(f.starts_on, f.ends_on) for f in rows]


def _paused(ws: date, freezes: list[tuple[date, date]]) -> bool:
    we = ws + timedelta(days=7)
    return any(s < we and e > ws for s, e in freezes)


def weekly(session: Session, member: Member, weeks: int = 60) -> list[WeekStats]:
    today = clock.today()
    this_week = week_start(today)
    freezes = frozen_weeks(session, member.id or 0)
    counts: dict[date, set[date]] = {}
    for v in visits_for(session, member.id or 0):
        d = local_day(v)
        counts.setdefault(week_start(d), set()).add(d)
    out = []
    for i in range(weeks, -1, -1):
        ws = this_week - timedelta(weeks=i)
        out.append(WeekStats(ws, len(counts.get(ws, set())), _paused(ws, freezes)))
    return out


def streak(session: Session, member: Member) -> int:
    goal = member.weekly_goal
    weeks = weekly(session, member)
    current = weeks[-1]
    n = 1 if (current.visits >= goal and not current.paused) else 0
    for w in reversed(weeks[:-1]):
        if w.paused:
            continue
        if w.visits >= goal:
            n += 1
        else:
            break
    return n


def this_week_visits(session: Session, member: Member) -> int:
    return weekly(session, member, weeks=0)[-1].visits


def minutes(v: Visit) -> int | None:
    if v.checked_out_at is None:
        return None
    return int((v.checked_out_at - v.checked_in_at).total_seconds() // 60)


def duration_label(mins: int | None) -> str:
    if mins is None:
        return "In now"
    h, m = divmod(mins, 60)
    return f"{h}h {m:02d}" if h else f"{m} min"


def month_stats(session: Session, member: Member) -> dict:
    today = clock.today()
    this_month = date(today.year, today.month, 1)
    last = add_months(this_month, -1)
    before = add_months(this_month, -2)
    visits = visits_for(session, member.id or 0)

    def in_month(start: date) -> list[Visit]:
        end = add_months(start, 1)
        return [v for v in visits if start <= local_day(v) < end]

    last_v, before_v = in_month(last), in_month(before)
    durations = [m for m in (minutes(v) for v in last_v) if m is not None]
    avg = round(sum(durations) / len(durations)) if durations else None
    change = None
    if before_v:
        change = round((len(last_v) - len(before_v)) / len(before_v) * 100)
    return {
        "month": last,
        "visits": len(last_v),
        "average_minutes": avg,
        "change_pct": change,
        "previous_month": before,
    }


def heat_level(total_minutes: int) -> str:
    if total_minutes <= 0:
        return "none"
    if total_minutes < 60:
        return "light"
    if total_minutes < 80:
        return "medium"
    return "strong"


def heat_map(session: Session, member: Member, weeks: int = 5) -> list[list[str]]:
    today = clock.today()
    start = week_start(today) - timedelta(weeks=weeks - 1)
    totals: dict[date, int] = {}
    for v in visits_for(session, member.id or 0):
        d = local_day(v)
        if d >= start:
            totals[d] = totals.get(d, 0) + (minutes(v) or 45)
    grid = []
    for w in range(weeks):
        row = []
        for d in range(7):
            day = start + timedelta(weeks=w, days=d)
            row.append("future" if day > today else heat_level(totals.get(day, 0)))
        grid.append(row)
    return grid
