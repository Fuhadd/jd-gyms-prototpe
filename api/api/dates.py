from __future__ import annotations

import calendar
from datetime import date, datetime, time

from . import clock


def add_months(d: date, months: int) -> date:
    month_index = d.month - 1 + months
    year = d.year + month_index // 12
    month = month_index % 12 + 1
    day = min(d.day, calendar.monthrange(year, month)[1])
    return date(year, month, day)


def local_dt(d: date, hhmm: str) -> datetime:
    """Gym-local date + 'HH:MM' -> naive UTC."""
    hour, minute = (int(x) for x in hhmm.split(":"))
    return clock.from_local(datetime.combine(d, time(hour, minute)))


def week_start(d: date) -> date:
    return date.fromordinal(d.toordinal() - d.weekday())


def nice_date(d: date, *, weekday: bool = False, year: bool = False) -> str:
    """'1 January', 'Wednesday 9 December', '14 March 1994'."""
    out = f"{d.day} {d.strftime('%B')}"
    if weekday:
        out = f"{d.strftime('%A')} {out}"
    if year:
        out = f"{out} {d.year}"
    return out


def billing_date_on_or_after(d: date, billing_day: int) -> date:
    candidate = date(d.year, d.month, min(billing_day, calendar.monthrange(d.year, d.month)[1]))
    if candidate < d:
        candidate = add_months(date(d.year, d.month, 1), 1)
        candidate = candidate.replace(
            day=min(billing_day, calendar.monthrange(candidate.year, candidate.month)[1])
        )
    return candidate
