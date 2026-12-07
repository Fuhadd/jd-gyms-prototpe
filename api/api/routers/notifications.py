"""Notification centre and preferences. Screens: Notifications, Settings, Setup, Home (bell)."""

from __future__ import annotations

from datetime import timedelta

from fastapi import APIRouter
from pydantic import Field
from sqlmodel import select

from .. import clock
from ..models import Notification, NotificationPrefs
from ..schemas_common import ApiModel, OkResponse, UtcDateTime
from ..security import CurrentDep, SessionDep

router = APIRouter(tags=["Notifications"])


class NotificationOut(ApiModel):
    id: int = Field(examples=[17])
    kind: str = Field(
        examples=["quiet"],
        description="quiet | cover | waitlist | spot_offered | cash | payment | rate | general",
    )
    title: str = Field(examples=["Wigan is quiet now"])
    body: str = Field(examples=["38 people in. Good time to go."])
    created_at: UtcDateTime
    time_label: str = Field(examples=["17:58"], description="Time today, weekday this week.")
    read: bool = Field(examples=[False])
    route: str = Field(examples=["/gyms/wigan/live"], description="App route (deep link).")
    badge: str | None = Field(examples=["PR"])


class NotificationGroup(ApiModel):
    label: str = Field(examples=["Today"])
    items: list[NotificationOut]


class NotificationsOut(ApiModel):
    unread_count: int = Field(examples=[2])
    groups: list[NotificationGroup]


@router.get(
    "/notifications",
    summary="Notification centre",
    response_model=NotificationsOut,
    description="Notifications grouped into Today, This week and Earlier, newest first. Each "
    "has a `route` the app opens on tap. The app also polls this to raise local "
    "notifications for new items. Screens: Notifications, Home (bell dot).",
)
def list_notifications(cur: CurrentDep, session: SessionDep):
    rows = session.exec(
        select(Notification)
        .where(Notification.member_id == cur.member.id)
        .order_by(Notification.created_at.desc())  # type: ignore[attr-defined]
    ).all()
    today = clock.today()
    week_ago = today - timedelta(days=6)
    groups: dict[str, list[NotificationOut]] = {"Today": [], "This week": [], "Earlier": []}
    for n in rows:
        local = clock.to_local(n.created_at)
        d = local.date()
        if d == today:
            key, label = "Today", f"{local:%H:%M}"
        elif d >= week_ago:
            key, label = "This week", f"{local:%a}"
        else:
            key, label = "Earlier", f"{d.day} {local:%b}"
        groups[key].append(
            NotificationOut(
                id=n.id or 0,
                kind=n.kind,
                title=n.title,
                body=n.body,
                created_at=n.created_at,
                time_label=label,
                read=n.read,
                route=n.route,
                badge=n.badge,
            )
        )
    return NotificationsOut(
        unread_count=sum(1 for n in rows if not n.read),
        groups=[NotificationGroup(label=k, items=v) for k, v in groups.items() if v],
    )


class MarkRead(ApiModel):
    ids: list[int] | None = Field(default=None, examples=[[17, 18]], description="Omit for all.")


@router.post(
    "/notifications/read",
    response_model=OkResponse,
    summary="Mark as read",
    description="Marks the given notifications (or all) as read. Screen: Notifications.",
)
def mark_read(body: MarkRead, cur: CurrentDep, session: SessionDep):
    stmt = select(Notification).where(Notification.member_id == cur.member.id)
    if body.ids is not None:
        stmt = stmt.where(Notification.id.in_(body.ids))  # type: ignore[union-attr]
    n = 0
    for row in session.exec(stmt).all():
        if not row.read:
            row.read = True
            session.add(row)
            n += 1
    session.commit()
    return OkResponse(message=f"{n} marked as read.")


class NotificationPrefsOut(ApiModel):
    class_reminders: bool = Field(examples=[True])
    quiet_alerts: bool = Field(examples=[True])
    waitlist_updates: bool = Field(examples=[True])
    offers: bool = Field(examples=[False])


def _prefs(session, member_id: int) -> NotificationPrefs:
    p = session.get(NotificationPrefs, member_id)
    if p is None:
        p = NotificationPrefs(member_id=member_id)
        session.add(p)
        session.commit()
    return p


@router.get(
    "/notification-preferences",
    response_model=NotificationPrefsOut,
    summary="Notification preferences",
    description="Which notifications the member wants. Screen: Settings.",
)
def get_prefs(cur: CurrentDep, session: SessionDep):
    return NotificationPrefsOut.model_validate(
        _prefs(session, cur.member.id or 0), from_attributes=True
    )


@router.put(
    "/notification-preferences",
    response_model=NotificationPrefsOut,
    summary="Save notification preferences",
    description="Replaces the preferences. The app also cancels or schedules local reminders "
    "to match. Screen: Settings.",
)
def put_prefs(body: NotificationPrefsOut, cur: CurrentDep, session: SessionDep):
    p = _prefs(session, cur.member.id or 0)
    for k, v in body.model_dump().items():
        setattr(p, k, v)
    session.add(p)
    session.commit()
    return NotificationPrefsOut.model_validate(p, from_attributes=True)
