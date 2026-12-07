"""A single source of "now" so business rules can be tested at any moment in time.

All datetimes stored in the database are naive UTC. The gym's local zone is Europe/London.
"""

from __future__ import annotations

from datetime import UTC, date, datetime, timedelta
from zoneinfo import ZoneInfo

LONDON = ZoneInfo("Europe/London")

_frozen: datetime | None = None
_offset = timedelta(0)


def now() -> datetime:
    """Current time as naive UTC."""
    base = _frozen if _frozen is not None else datetime.now(UTC).replace(tzinfo=None)
    return base + _offset


def local_now() -> datetime:
    """Current time in the gym's zone (aware)."""
    return to_local(now())


def today() -> date:
    return local_now().date()


def to_local(naive_utc: datetime) -> datetime:
    return naive_utc.replace(tzinfo=UTC).astimezone(LONDON)


def from_local(local: datetime) -> datetime:
    """Convert a local (naive = London, or aware) datetime to naive UTC."""
    if local.tzinfo is None:
        local = local.replace(tzinfo=LONDON)
    return local.astimezone(UTC).replace(tzinfo=None)


def freeze(at: datetime) -> None:
    """Pin the clock (tests). Accepts naive UTC or aware datetimes."""
    global _frozen
    _frozen = at.astimezone(UTC).replace(tzinfo=None) if at.tzinfo else at


def advance(delta: timedelta) -> None:
    global _offset
    _offset += delta


def reset() -> None:
    global _frozen, _offset
    _frozen = None
    _offset = timedelta(0)
