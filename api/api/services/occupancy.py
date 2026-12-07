"""Live occupancy simulation.

A real system would count door scans in and out. Here a background task nudges each gym's
count towards its typical curve every few seconds, so the number visibly moves in the app.
After each tick, quiet-gym alerts below their threshold fire as notifications.
"""

from __future__ import annotations

import asyncio
import logging
import random
from datetime import timedelta

from sqlmodel import Session, select

from .. import clock, db
from ..models import Gym, Notification, NotificationPrefs, QuietAlert
from ..typical import fraction_at

log = logging.getLogger("jdgyms.occupancy")
_rng = random.Random()

ZONE_SHARES = {"Free weights": 0.42, "Cardio": 0.35, "Hybrid Training Zone": 0.23}


def spread_zones(gym: Gym, rng: random.Random | None = None) -> None:
    rng = rng or _rng
    zones = []
    left = gym.current_count
    items = list(gym.zones or [])
    for i, z in enumerate(items):
        share = ZONE_SHARES.get(z["name"], 1 / max(1, len(items)))
        if i == len(items) - 1:
            n = left
        else:
            n = max(0, round(gym.current_count * share * rng.uniform(0.85, 1.15)))
            n = min(n, left)
        left -= n
        zones.append({**z, "count": n})
    gym.zones = zones
    hybrid = next((z for z in zones if z["name"] == "Hybrid Training Zone"), None)
    if hybrid:
        used = round(gym.hybrid_rigs_total * hybrid["count"] / max(1, hybrid["capacity"]) * 1.4)
        gym.hybrid_rigs_free = max(0, min(gym.hybrid_rigs_total, gym.hybrid_rigs_total - used))


def tick(session: Session, rng: random.Random | None = None) -> None:
    rng = rng or _rng
    now = clock.now()
    local = clock.to_local(now)
    for gym in session.exec(select(Gym)).all():
        if gym.target_until and gym.target_until <= now:
            gym.target_count = gym.target_until = None
        target = (
            gym.target_count
            if gym.target_count is not None
            else round(gym.capacity * fraction_at(local, gym.id))
        )
        step = round((target - gym.current_count) * 0.15 + rng.gauss(0, 2.5))
        if gym.target_count is not None and abs(target - gym.current_count) <= 3:
            step = rng.choice([-1, 0, 1])
        gym.current_count = max(0, min(gym.capacity, gym.current_count + step))
        spread_zones(gym, rng)
        gym.occupancy_updated_at = now
        session.add(gym)
    session.commit()
    fire_quiet_alerts(session)


def fire_quiet_alerts(session: Session) -> int:
    now = clock.now()
    fired = 0
    alerts = session.exec(select(QuietAlert).where(QuietAlert.active == True)).all()  # noqa: E712
    for alert in alerts:
        gym = session.get(Gym, alert.gym_id)
        if gym is None or gym.current_count >= alert.threshold:
            continue
        alert.active = False
        alert.fired_at = now
        session.add(alert)
        prefs = session.get(NotificationPrefs, alert.member_id)
        if prefs is None or prefs.quiet_alerts:
            session.add(
                Notification(
                    member_id=alert.member_id,
                    kind="quiet",
                    title=f"{gym.town} is quiet now",
                    body=f"{gym.current_count} people in. Good time to go.",
                    created_at=now,
                    route=f"/gyms/{gym.id}/live",
                )
            )
        fired += 1
    session.commit()
    return fired


def make_quiet(session: Session, gym: Gym, minutes: int = 10) -> None:
    """Dev trigger: drop the gym to a quiet level and hold it there for a while."""
    quiet = max(12, round(gym.capacity * 0.13))
    gym.current_count = quiet
    gym.target_count = quiet
    gym.target_until = clock.now() + timedelta(minutes=minutes)
    spread_zones(gym)
    gym.occupancy_updated_at = clock.now()
    session.add(gym)
    session.commit()
    fire_quiet_alerts(session)


async def drift_forever(interval_s: float) -> None:
    def _run() -> None:
        with Session(db.get_engine()) as session:
            tick(session)

    while True:
        try:
            await asyncio.to_thread(_run)
        except Exception:  # pragma: no cover - keep the demo alive
            log.exception("occupancy tick failed")
        await asyncio.sleep(interval_s)
