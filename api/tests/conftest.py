from __future__ import annotations

from collections.abc import Iterator
from datetime import datetime

import pytest
from fastapi.testclient import TestClient
from sqlmodel import Session

from api import clock, db
from api.config import Settings
from api.main import create_app

# A fixed "now" for deterministic tests: Monday 7 December 2026, 17:00 London (UTC in winter).
FIXED_NOW = datetime(2026, 12, 7, 17, 0, 0)


def make_settings(**overrides) -> Settings:
    base = dict(
        env="dev",
        database_url="sqlite://",
        secret_key="test-secret",
        occupancy_drift=False,
        seed_if_empty=True,
    )
    base.update(overrides)
    return Settings(**base)


@pytest.fixture(autouse=True)
def frozen_clock() -> Iterator[None]:
    clock.freeze(FIXED_NOW)
    yield
    clock.reset()


@pytest.fixture
def app():
    return create_app(make_settings())


@pytest.fixture
def client(app) -> Iterator[TestClient]:
    with TestClient(app) as c:
        yield c


@pytest.fixture
def session(client) -> Iterator[Session]:
    with Session(db.get_engine()) as s:
        yield s


def sign_in(client, email: str = "alex@example.com", device: str = "iPhone") -> dict:
    """Run the magic-link flow and return the token response."""
    res = client.post("/v1/auth/magic-link", json={"email": email})
    assert res.status_code == 202, res.text
    code = res.json()["dev_code"]
    res = client.post(
        "/v1/auth/verify",
        json={"email": email, "code": code, "device": {"name": device, "platform": "ios"}},
    )
    assert res.status_code == 200, res.text
    return res.json()


def bearer(tokens: dict) -> dict:
    return {"Authorization": f"Bearer {tokens['access_token']}"}


@pytest.fixture
def alex(client) -> dict:
    return sign_in(client)


@pytest.fixture
def auth(alex) -> dict:
    return bearer(alex)
