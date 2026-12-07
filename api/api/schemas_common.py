"""Shared Pydantic types used by every feature's request and response models."""

from __future__ import annotations

from datetime import UTC, datetime
from typing import Annotated

from pydantic import BaseModel, ConfigDict, Field, PlainSerializer


def _to_iso_utc(value: datetime) -> str:
    if value.tzinfo is None:
        value = value.replace(tzinfo=UTC)
    return value.astimezone(UTC).isoformat().replace("+00:00", "Z")


UtcDateTime = Annotated[
    datetime,
    PlainSerializer(_to_iso_utc, return_type=str, when_used="json"),
    Field(description="ISO 8601 timestamp in UTC.", examples=["2026-12-07T19:15:00Z"]),
]


class ApiModel(BaseModel):
    model_config = ConfigDict(from_attributes=True)


class Money(ApiModel):
    """An amount of money. `pence` is null when the price is set by the gym."""

    pence: int | None = Field(examples=[3499])
    display: str = Field(examples=["£34.99"], description="Ready to show, e.g. '£34.99'.")


class OkResponse(ApiModel):
    ok: bool = Field(default=True, examples=[True])
    message: str | None = Field(default=None, examples=["Done."])


def format_pence(pence: int | None, *, signed: bool = False) -> str:
    if pence is None:
        return "Price set by your gym"
    sign = ""
    if signed and pence > 0:
        sign = "+"
    elif pence < 0:
        sign = "-"
    pounds, p = divmod(abs(pence), 100)
    return f"{sign}£{pounds:,}.{p:02d}"


def money(pence: int | None, *, signed: bool = False) -> Money:
    return Money(pence=pence, display=format_pence(pence, signed=signed))
