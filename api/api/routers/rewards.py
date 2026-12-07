"""JD Cash, JD Status, offers and referrals. Screens: Rewards, LinkStatus, OfferDetail, Refer."""

from __future__ import annotations

from datetime import date
from typing import Literal

from fastapi import APIRouter
from pydantic import EmailStr, Field
from sqlmodel import func, select

from .. import clock
from ..dates import nice_date
from ..errors import conflict, not_found, responses
from ..models import CashTransaction, Offer, Referral, RewardsAccount
from ..schemas_common import ApiModel, Money, UtcDateTime, money
from ..security import CurrentDep, SessionDep
from ..services import progress as prog

router = APIRouter(tags=["Rewards"])

TIER_COLOURS = {"Gold": "#E3B23C", "Silver": "#A7ADB4", "Bronze": "#C07A3F", "Member": "#86DF86"}


class Tier(ApiModel):
    name: str = Field(examples=["Gold"])
    colour: str = Field(examples=["#E3B23C"], description="Tier accent colour.")
    year: int = Field(examples=[2026])
    progress: float = Field(examples=[0.72])
    progress_label: str = Field(examples=["Kept for 2026 · 72% of the way to keeping it for 2027"])


class LinkedAccount(ApiModel):
    linked: bool = Field(examples=[True])
    email: str | None = Field(examples=["alex@example.com"])
    detail: str | None = Field(examples=["Linked 3 March · syncs every visit"])


class EarnTask(ApiModel):
    id: str = Field(examples=["weekly-visits"])
    title: str = Field(examples=["4 visits this week"])
    progress: float | None = Field(examples=[0.75], description="0 to 1, or null for no bar.")
    subtitle: str | None = Field(default=None, examples=["They get a free day pass"])
    reward: Money
    route: str | None = Field(default=None, examples=["/rewards/refer"])


class RewardsOut(ApiModel):
    balance: Money
    blurb: str = Field(examples=["Spend at JD and 100+ brands · up to 10% back"])
    tier: Tier
    link: LinkedAccount
    earn_tasks: list[EarnTask]


def _account(session, member_id: int) -> RewardsAccount:
    acc = session.get(RewardsAccount, member_id)
    if acc is None:
        acc = RewardsAccount(member_id=member_id, linked=False, tier="Member", tier_progress=0)
        session.add(acc)
        session.commit()
    return acc


def _balance(session, member_id: int) -> int:
    return session.exec(
        select(func.coalesce(func.sum(CashTransaction.amount_pence), 0)).where(
            CashTransaction.member_id == member_id
        )
    ).one()


def _link(acc: RewardsAccount) -> LinkedAccount:
    if not acc.linked:
        return LinkedAccount(linked=False, email=None, detail=None)
    when = nice_date(acc.linked_on) if acc.linked_on else "recently"
    return LinkedAccount(
        linked=True, email=acc.linked_email, detail=f"Linked {when} · syncs every visit"
    )


def _tier(acc: RewardsAccount) -> Tier:
    pct = round(acc.tier_progress * 100)
    return Tier(
        name=acc.tier,
        colour=TIER_COLOURS.get(acc.tier, "#86DF86"),
        year=acc.tier_year,
        progress=acc.tier_progress,
        progress_label=(
            f"Kept for {acc.tier_year} · {pct}% of the way to keeping it for {acc.tier_year + 1}"
        ),
    )


@router.get(
    "/rewards",
    response_model=RewardsOut,
    summary="JD Cash and earn tasks",
    description="JD Cash balance, JD Status tier, linked account and ways to earn by "
    "training. Screens: Rewards, LinkStatus.",
    responses=responses(401),
)
def rewards(cur: CurrentDep, session: SessionDep):
    m = cur.member
    acc = _account(session, m.id or 0)
    week = prog.this_week_visits(session, m)
    streak = prog.streak(session, m)
    tasks = [
        EarnTask(
            id="weekly-visits",
            title=f"{m.weekly_goal} visits this week",
            progress=min(1.0, week / m.weekly_goal),
            reward=money(50, signed=True),
        ),
        EarnTask(
            id="streak-8",
            title="8-week streak",
            progress=min(1.0, streak / 8),
            reward=money(200, signed=True),
        ),
        EarnTask(
            id="refer",
            title="Bring a friend",
            progress=None,
            subtitle="They get a free day pass",
            reward=money(500, signed=True),
            route="/rewards/refer",
        ),
    ]
    return RewardsOut(
        balance=money(_balance(session, m.id or 0)),
        blurb="Spend at JD and 100+ brands · up to 10% back",
        tier=_tier(acc),
        link=_link(acc),
        earn_tasks=tasks,
    )


class CashTx(ApiModel):
    id: int = Field(examples=[5])
    created_at: UtcDateTime
    date_label: str = Field(examples=["6 December"])
    description: str = Field(examples=["Streak bonus"])
    amount: Money
    source: str = Field(examples=["training"], description="training | referral | spend")


@router.get(
    "/rewards/transactions",
    response_model=list[CashTx],
    summary="JD Cash history",
    description="JD Cash earned and spent, newest first.",
    responses=responses(401),
)
def transactions(cur: CurrentDep, session: SessionDep):
    rows = session.exec(
        select(CashTransaction)
        .where(CashTransaction.member_id == cur.member.id)
        .order_by(CashTransaction.created_at.desc())  # type: ignore[attr-defined]
    ).all()
    return [
        CashTx(
            id=t.id or 0,
            created_at=t.created_at,
            date_label=nice_date(clock.to_local(t.created_at).date()),
            description=t.description,
            amount=money(t.amount_pence, signed=True),
            source=t.source,
        )
        for t in rows
    ]


class LinkRequest(ApiModel):
    email: EmailStr = Field(examples=["alex@example.com"])


class LinkStatusOut(ApiModel):
    tier: Tier
    link: LinkedAccount


@router.post(
    "/rewards/link-status",
    response_model=LinkStatusOut,
    summary="Link JD Status",
    description="Links the member's JD Status account (simulated) so gym visits count "
    "towards their tier. Screen: LinkStatus.",
    responses=responses(401, 409, 422),
)
def link_status(body: LinkRequest, cur: CurrentDep, session: SessionDep):
    acc = _account(session, cur.member.id or 0)
    if acc.linked:
        raise conflict("already_linked", "Your JD Status account is already linked.")
    acc.linked = True
    acc.linked_email = str(body.email).lower()
    acc.linked_on = clock.today()
    session.add(acc)
    session.commit()
    return LinkStatusOut(tier=_tier(acc), link=_link(acc))


@router.delete(
    "/rewards/link-status",
    response_model=LinkStatusOut,
    summary="Unlink JD Status",
    description="Stops syncing gym visits to JD Status. Screen: LinkStatus.",
    responses=responses(401, 409),
)
def unlink_status(cur: CurrentDep, session: SessionDep):
    acc = _account(session, cur.member.id or 0)
    if not acc.linked:
        raise conflict("not_linked", "There's no linked account.")
    acc.linked = False
    acc.linked_email = None
    acc.linked_on = None
    session.add(acc)
    session.commit()
    return LinkStatusOut(tier=_tier(acc), link=_link(acc))


class OfferSummary(ApiModel):
    id: str = Field(examples=["kit-20"])
    headline: str = Field(examples=["20% off"])
    title: str = Field(examples=["Training kit at JD"])
    kind: str = Field(examples=["code"], description="code | draw")
    featured: bool = Field(examples=[True])


class OfferDetail(OfferSummary):
    subtitle: str = Field(examples=["Training kit for members"])
    source_line: str = Field(examples=["JD · in store and online"])
    code: str | None = Field(examples=["JDGYM-4X9P"])
    terms: list[str]
    ends_on: date | None
    ends_label: str | None = Field(examples=["31 December"])
    shop_url: str | None = Field(examples=["https://example.com/shop"])


@router.get(
    "/offers",
    response_model=list[OfferSummary],
    summary="Member offers",
    description="Offers for members, featured first. Screen: Rewards.",
    responses=responses(401),
)
def offers(cur: CurrentDep, session: SessionDep):
    rows = session.exec(select(Offer)).all()
    rows = sorted(rows, key=lambda o: (not o.featured, o.id))
    return [OfferSummary.model_validate(o, from_attributes=True) for o in rows]


@router.get(
    "/offers/{offer_id}",
    response_model=OfferDetail,
    summary="Offer detail",
    description="Code, terms and end date. Screen: OfferDetail.",
    responses=responses(401, 404),
)
def offer(offer_id: str, cur: CurrentDep, session: SessionDep):
    o = session.get(Offer, offer_id)
    if o is None:
        raise not_found("Offer")
    return OfferDetail(
        id=o.id,
        headline=o.headline,
        title=o.title,
        kind=o.kind,
        featured=o.featured,
        subtitle=o.subtitle,
        source_line=o.source_line,
        code=o.code,
        terms=o.terms,
        ends_on=o.ends_on,
        ends_label=nice_date(o.ends_on) if o.ends_on else None,
        shop_url=o.shop_url,
    )


class Friend(ApiModel):
    name: str = Field(examples=["Sam K."])
    initials: str = Field(examples=["SK"])
    status: str = Field(examples=["joined"], description="joined | pending")
    detail: str = Field(examples=["Joined in October"])
    reward: Money


class ReferralsOut(ApiModel):
    code: str = Field(examples=["ALEX-7Q2K"])
    headline: str = Field(examples=["Give a free day, get £5."])
    blurb: str = Field(
        examples=["Your friend trains free for a day. When they join, you get £5 JD Cash."]
    )
    share_text: str
    share_url: str = Field(examples=["https://example.com/join?ref=ALEX-7Q2K"])
    earned: Money
    friends: list[Friend]


def _share(code: str) -> tuple[str, str]:
    url = f"https://example.com/join?ref={code}"
    text = f"Train free for a day at JD Gyms with my code {code}: {url}"
    return text, url


@router.get(
    "/referrals",
    response_model=ReferralsOut,
    summary="Refer a friend",
    description="The member's code, share text and friends who used it. Screen: Refer.",
    responses=responses(401),
)
def referrals(cur: CurrentDep, session: SessionDep):
    rows = session.exec(select(Referral).where(Referral.member_id == cur.member.id)).all()
    friends = []
    for r in rows:
        initials = "".join(p[0] for p in r.friend_name.replace(".", "").split()[:2]).upper()
        if r.status == "joined" and r.joined_on:
            detail = f"Joined in {r.joined_on:%B}"
        else:
            detail = "Used their free day · not joined yet"
        friends.append(
            Friend(
                name=r.friend_name,
                initials=initials,
                status=r.status,
                detail=detail,
                reward=money(r.reward_pence, signed=True),
            )
        )
    text, url = _share(cur.member.referral_code)
    return ReferralsOut(
        code=cur.member.referral_code,
        headline="Give a free day, get £5.",
        blurb="Your friend trains free for a day. When they join, you get £5 JD Cash.",
        share_text=text,
        share_url=url,
        earned=money(sum(r.reward_pence for r in rows)),
        friends=friends,
    )


class ShareRequest(ApiModel):
    channel: Literal["messages", "whatsapp", "copy", "system"] = Field(examples=["system"])


class ShareOut(ApiModel):
    share_text: str
    share_url: str


@router.post(
    "/referrals/share",
    response_model=ShareOut,
    summary="Share my code",
    description="Records a share (for the vendor's analytics, nothing is tracked here) and "
    "returns the text for the native share sheet. Screen: Refer.",
    responses=responses(401),
)
def share(body: ShareRequest, cur: CurrentDep):
    text, url = _share(cur.member.referral_code)
    return ShareOut(share_text=text, share_url=url)
