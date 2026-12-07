"""Typical-day occupancy curves and busyness wording shared by seed, drift and the API."""

from __future__ import annotations

from datetime import datetime

# 13 points from 06:00 to 22:00, every 80 minutes, as a fraction of capacity.
CURVE_START_MIN = 6 * 60
CURVE_STEP_MIN = 80
WEEKDAY = [0.14, 0.30, 0.44, 0.34, 0.28, 0.36, 0.52, 0.78, 0.92, 0.72, 0.50, 0.30, 0.16]
WEEKEND = [0.10, 0.25, 0.50, 0.70, 0.75, 0.65, 0.55, 0.45, 0.40, 0.35, 0.28, 0.18, 0.10]

GYM_FACTOR = {"wigan": 1.0, "leigh": 1.1, "bolton": 0.8, "st-helens": 1.05, "warrington": 1.25}

QUIET_BELOW = 0.35
BUSY_BELOW = 0.70


def curve_for(weekday: int, gym_id: str = "wigan") -> list[float]:
    base = WEEKEND if weekday >= 5 else WEEKDAY
    f = GYM_FACTOR.get(gym_id, 1.0)
    return [min(1.0, round(v * f, 3)) for v in base]


def point_times() -> list[str]:
    out = []
    for i in range(len(WEEKDAY)):
        m = CURVE_START_MIN + i * CURVE_STEP_MIN
        out.append(f"{m // 60:02d}:{m % 60:02d}")
    return out


def fraction_at(local: datetime, gym_id: str = "wigan") -> float:
    curve = curve_for(local.weekday(), gym_id)
    minutes = local.hour * 60 + local.minute
    pos = (minutes - CURVE_START_MIN) / CURVE_STEP_MIN
    if pos <= 0:
        return max(0.03, curve[0] * (1 + pos / 4)) if pos > -4 else 0.03
    if pos >= len(curve) - 1:
        return max(0.03, curve[-1] * 0.6)
    i = int(pos)
    t = pos - i
    return curve[i] * (1 - t) + curve[i + 1] * t


def now_index(local: datetime) -> int | None:
    minutes = local.hour * 60 + local.minute
    pos = round((minutes - CURVE_START_MIN) / CURVE_STEP_MIN)
    return pos if 0 <= pos < len(WEEKDAY) else None


def level(count: int, capacity: int) -> str:
    """quiet | busy | very_busy"""
    frac = count / capacity if capacity else 0
    if frac < QUIET_BELOW:
        return "quiet"
    if frac < BUSY_BELOW:
        return "busy"
    return "very_busy"


LEVEL_LABEL = {"quiet": "Quiet", "busy": "Busy", "very_busy": "Very busy"}


def quiet_after(local: datetime, gym_id: str = "wigan") -> str | None:
    """First curve time after now when it is usually quiet, e.g. '20:30'."""
    curve = curve_for(local.weekday(), gym_id)
    minutes = local.hour * 60 + local.minute
    for i, v in enumerate(curve):
        m = CURVE_START_MIN + i * CURVE_STEP_MIN
        if m > minutes and v < QUIET_BELOW:
            # round down to the half hour for friendlier copy
            m = m - (m % 30)
            return f"{m // 60:02d}:{m % 60:02d}"
    return None


def busy_from(local: datetime, gym_id: str = "wigan") -> str | None:
    curve = curve_for(local.weekday(), gym_id)
    for i, v in enumerate(curve):
        if v >= BUSY_BELOW - 0.1:
            m = CURVE_START_MIN + i * CURVE_STEP_MIN
            m = m - (m % 60)
            return f"{m // 60:02d}:00"
    return None
