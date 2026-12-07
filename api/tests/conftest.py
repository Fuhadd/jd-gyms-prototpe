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
