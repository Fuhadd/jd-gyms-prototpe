"""Support chat, feedback, messages to the gym, fault reports and help articles.

Screens: Support, Feedback, ContactGym, Help.

The chat agent here is a small script so the demo works end to end. In production these
messages would go to the support desk's ticketing system.
"""

from __future__ import annotations

import base64
import binascii
import re
from datetime import timedelta
from typing import Any

from fastapi import APIRouter, Query, status
from pydantic import Field
from sqlmodel import select

from .. import clock
from ..errors import ApiError, not_found, responses
from ..models import FeedbackItem, Gym, HelpArticle, Member, Payment, SupportMessage
from ..schemas_common import ApiModel, UtcDateTime, money
from ..security import CurrentDep, SessionDep

router = APIRouter(tags=["Support"])

TOPICS = ["Gym access", "Payments", "Classes", "Feedback"]
MAX_PHOTO_BYTES = 5 * 1024 * 1024


class MessageOut(ApiModel):
    id: int = Field(examples=[31])
    sender: str = Field(examples=["agent"], description="member | agent")
    text: str = Field(examples=["Sorry about that, Alex. I've refunded it."])
    card: dict[str, Any] | None = Field(
        default=None,
        examples=[
            {
                "type": "refund",
                "title": "Refund sent",
                "amount": {"pence": 3499, "display": "£34.99"},
                "detail": "Back in your account in 3 to 5 days",
            }
        ],
        description="Rich card: `refund` or `link` (with `label` and `route`).",
    )
    created_at: UtcDateTime
    time_label: str = Field(examples=["Today 10:09"])


class ConversationOut(ApiModel):
    title: str = Field(examples=["Member support"])
    status: str = Field(examples=["Online · replies in about 3 min"])
    topics: list[str] = Field(examples=[TOPICS])
    messages: list[MessageOut]


def _label(dt) -> str:
    local = clock.to_local(dt)
    if local.date() == clock.today():
        return f"Today {local:%H:%M}"
    return f"{local.day} {local:%b} {local:%H:%M}"


def _out(m: SupportMessage) -> MessageOut:
    return MessageOut(
        id=m.id or 0,
        sender=m.sender,
        text=m.text,
        card=m.card,
        created_at=m.created_at,
        time_label=_label(m.created_at),
    )


@router.get(
    "/support/conversation",
    response_model=ConversationOut,
    summary="Support conversation",
    description="The member's chat with support, oldest first. Screen: Support.",
)
def conversation(cur: CurrentDep, session: SessionDep):
    rows = session.exec(
        select(SupportMessage)
        .where(SupportMessage.member_id == cur.member.id)
        .order_by(SupportMessage.created_at, SupportMessage.id)
    ).all()
    return ConversationOut(
        title="Member support",
        status="Online · replies in about 3 min",
        topics=TOPICS,
        messages=[_out(m) for m in rows],
    )


class SendMessage(ApiModel):
    text: str = Field(min_length=1, max_length=2000, examples=["I was charged twice this month"])
    topic: str | None = Field(default=None, examples=["Payments"])


class SendResult(ApiModel):
    messages: list[MessageOut] = Field(description="The member's message and any replies.")


def _link(label: str, route: str) -> dict:
    return {"type": "link", "label": label, "route": route}


def _script(session, member: Member, text: str) -> list[tuple[str, dict | None]]:
    first = member.full_name.split()[0]
    t = text.lower()
    if re.search(r"charged twice|double|duplicate|twice|refund", t):
        dup = session.exec(
            select(Payment).where(
                Payment.member_id == member.id,
                Payment.note == "duplicate",
                Payment.status == "paid",
            )
        ).first()
        if dup is None:
            return [
                (
                    f"Thanks, {first}. I've checked your payments and can't see a duplicate this "
                    "month. If your bank shows two, send a screenshot and I'll look again.",
                    None,
                ),
            ]
        dup.status = "refunded"
        dup.note = "charged twice"
        session.add(dup)
        card = {
            "type": "refund",
            "title": "Refund sent",
            "amount": money(dup.amount_pence).model_dump(),
            "detail": "Back in your account in 3 to 5 days",
            "payment_id": dup.id,
        }
        return [
            (
                f"Sorry about that, {first}. I can see the duplicate payment, so I've refunded it.",
                None,
            ),
            ("", card),
            ("All sorted. Anything else?", None),
        ]
    if re.search(r"thank|cheers|ta\b|great", t):
        return [("Any time. Have a good session.", None)]
    if re.search(r"freeze|break|holiday|injur", t):
        return [
            (
                "You can freeze for 1 to 3 months and you won't pay anything while it's frozen.",
                None,
            ),
            ("", _link("Freeze my membership", "/membership/freeze")),
        ]
    if re.search(r"cancel|leave|quit", t):
        return [
            (
                "You can cancel in the app in one tap. It runs to the end of the month you've paid "
                "for, with nothing more to pay.",
                None,
            ),
            ("", _link("See what happens", "/membership/cancel")),
        ]
    if re.search(r"gate|scan|pass|get in|qr|pin", t):
        return [
            (
                "If the gate won't read your pass, turn the brightness up and hold it about 10 cm "
                "away. You can also type your PIN on the keypad.",
                None,
            ),
            ("", _link("Show my PIN", "/pass/pin")),
        ]
    if re.search(r"class|book|waitlist", t):
        return [
            (
                "You can book, cancel and join waitlists from Classes. Cancelling is free until "
                "2 hours before.",
                None,
            ),
            ("", _link("Open classes", "/classes")),
        ]
    if t.strip() in {topic.lower() for topic in TOPICS}:
        return [(f"Sure, what's up with {t.strip()}?", None)]
    return [
        (
            f"Thanks, {first}. Someone from the team will pick this up shortly. Help has quick "
            "answers in the meantime.",
            None,
        ),
        ("", _link("Open Help", "/help")),
    ]


@router.post(
    "/support/messages",
    status_code=status.HTTP_201_CREATED,
    response_model=SendResult,
    summary="Send a support message",
    description="Adds the member's message and returns the agent's replies. The scripted "
    "agent handles a duplicate charge by refunding it (the refund then shows in Payments) and "
    "points to the right screen for freezes, cancelling, getting in and classes. Screen: "
    "Support.",
    responses=responses(401, 422),
)
def send(body: SendMessage, cur: CurrentDep, session: SessionDep):
    now = clock.now()
    mine = SupportMessage(
        member_id=cur.member.id or 0,
        sender="member",
        text=body.text.strip(),
        topic=body.topic,
        created_at=now,
    )
    session.add(mine)
    replies = []
    for i, (text, card) in enumerate(_script(session, cur.member, body.text)):
        r = SupportMessage(
            member_id=cur.member.id or 0,
            sender="agent",
            text=text,
            card=card,
            created_at=now + timedelta(seconds=2 + i),
        )
        session.add(r)
        replies.append(r)
    session.commit()
    for r in [mine, *replies]:
        session.refresh(r)
    return SendResult(messages=[_out(mine), *(_out(r) for r in replies)])


class FeedbackRequest(ApiModel):
    score: int = Field(ge=1, le=5, examples=[4])
    topic: str | None = Field(default=None, examples=["Booking classes"])
    text: str = Field(
        min_length=1,
        max_length=4000,
        examples=["I'd love to book the same class every week in one go."],
    )
    screenshot_base64: str | None = Field(default=None, description="Optional JPEG/PNG.")
    app_version: str | None = Field(default=None, examples=["2.0.0 (concept)"])


class Received(ApiModel):
    id: int = Field(examples=[9])
    message: str = Field(examples=["Thanks. The app team reads every message."])


def _photo_ok(data: str | None) -> bool:
    if not data:
        return False
    try:
        raw = base64.b64decode(data, validate=True)
    except (binascii.Error, ValueError) as exc:
        raise ApiError(422, "validation_error", "The photo couldn't be read.") from exc
    if len(raw) > MAX_PHOTO_BYTES:
        raise ApiError(413, "photo_too_large", "That photo is too big. Try a smaller one.")
    return True


@router.post(
    "/feedback",
    status_code=status.HTTP_201_CREATED,
    response_model=Received,
    summary="Send app feedback",
    description="A 1 to 5 score, a topic and a message, with an optional screenshot. The app "
    "adds its version. Screen: Feedback.",
    responses=responses(401, 413, 422),
)
def feedback(body: FeedbackRequest, cur: CurrentDep, session: SessionDep):
    item = FeedbackItem(
        member_id=cur.member.id or 0,
        kind="app",
        score=body.score,
        topic=body.topic,
        text=body.text.strip(),
        has_photo=_photo_ok(body.screenshot_base64),
        app_version=body.app_version,
        created_at=clock.now(),
    )
    session.add(item)
    session.commit()
    session.refresh(item)
    return Received(id=item.id or 0, message="Thanks. The app team reads every message.")


class GymMessageRequest(ApiModel):
    topic: str = Field(examples=["Lost property"], description="Lost property | Induction | Other")
    text: str = Field(
        min_length=1,
        max_length=2000,
        examples=["Left a black water bottle by the squat racks on Sunday."],
    )


def _gym(session, gym_id: str) -> Gym:
    gym = session.get(Gym, gym_id)
    if gym is None:
        raise not_found("Gym")
    return gym


@router.post(
    "/gyms/{gym_id}/messages",
    status_code=status.HTTP_201_CREATED,
    response_model=Received,
    summary="Message the gym team",
    description="Sends a message to the team at a gym. Screen: ContactGym.",
    responses=responses(401, 404, 422),
)
def gym_message(gym_id: str, body: GymMessageRequest, cur: CurrentDep, session: SessionDep):
    gym = _gym(session, gym_id)
    item = FeedbackItem(
        member_id=cur.member.id or 0,
        kind="gym_message",
        gym_id=gym.id,
        topic=body.topic,
        text=body.text.strip(),
        created_at=clock.now(),
    )
    session.add(item)
    session.commit()
    session.refresh(item)
    return Received(
        id=item.id or 0, message=f"Sent to the {gym.town} team. They'll reply by email."
    )


class FaultReportRequest(ApiModel):
    machine: str = Field(min_length=2, max_length=120, examples=["Treadmill 4, cardio area"])
    text: str | None = Field(default=None, max_length=2000, examples=["Belt slips at speed 10."])
    photo_base64: str | None = Field(default=None, description="Optional JPEG/PNG, up to 5 MB.")


@router.post(
    "/gyms/{gym_id}/fault-reports",
    status_code=status.HTTP_201_CREATED,
    response_model=Received,
    summary="Report a broken machine",
    description="Reports broken kit with an optional photo so staff can tag it out of order. "
    "Screen: ContactGym.",
    responses=responses(401, 404, 413, 422),
)
def fault_report(gym_id: str, body: FaultReportRequest, cur: CurrentDep, session: SessionDep):
    gym = _gym(session, gym_id)
    item = FeedbackItem(
        member_id=cur.member.id or 0,
        kind="fault",
        gym_id=gym.id,
        topic=body.machine.strip(),
        text=(body.text or "").strip(),
        has_photo=_photo_ok(body.photo_base64),
        created_at=clock.now(),
    )
    session.add(item)
    session.commit()
    session.refresh(item)
    return Received(id=item.id or 0, message="Thanks. We'll tag it out of order.")


class Article(ApiModel):
    id: str = Field(examples=["gate-wont-read"])
    category: str = Field(examples=["Getting in"])
    title: str = Field(examples=["The gate won't read my pass"])
    body: str
    top: bool = Field(examples=[True], description="Shown under Top questions.")


@router.get(
    "/help/articles",
    response_model=list[Article],
    summary="Help articles",
    description="Searchable help. `q` matches title and body; `category` filters. Top "
    "questions first. Screen: Help.",
)
def articles(
    session: SessionDep,
    q: str | None = Query(None, examples=["gate"]),
    category: str | None = Query(None, examples=["Payments"]),
):
    rows = list(session.exec(select(HelpArticle)).all())
    if category:
        rows = [a for a in rows if a.category.lower() == category.lower()]
    if q:
        words = [w for w in q.lower().split() if w]
        rows = [a for a in rows if all(w in f"{a.title} {a.body}".lower() for w in words)]
    rows.sort(key=lambda a: (not a.top, a.sort))
    return [Article.model_validate(a, from_attributes=True) for a in rows]
