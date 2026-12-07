"""Runtime settings, read from environment variables with safe development defaults."""

from __future__ import annotations

import os
from dataclasses import dataclass, field
from functools import lru_cache
from pathlib import Path

DATA_DIR = Path(__file__).resolve().parent.parent / "data"


def _env_bool(name: str, default: bool) -> bool:
    value = os.getenv(name)
    if value is None:
        return default
    return value.strip().lower() in {"1", "true", "yes", "on"}


@dataclass(frozen=True)
class Settings:
    """All tunables in one place. Production values come from the environment."""

    env: str = field(default_factory=lambda: os.getenv("APP_ENV", "dev"))
    database_url: str = field(
        default_factory=lambda: os.getenv("DATABASE_URL", f"sqlite:///{DATA_DIR / 'jdgyms.db'}")
    )
    secret_key: str = field(
        default_factory=lambda: os.getenv("SECRET_KEY", "dev-only-secret-change-me")
    )
    access_token_ttl_s: int = 15 * 60
    refresh_token_ttl_s: int = 30 * 24 * 3600
    magic_link_ttl_s: int = 15 * 60
    pass_token_ttl_s: int = 30
    waitlist_offer_ttl_s: int = 15 * 60
    free_cancel_cutoff_s: int = 2 * 3600
    payment_grace_days: int = 7
    occupancy_drift: bool = field(default_factory=lambda: _env_bool("OCCUPANCY_DRIFT", True))
    occupancy_drift_interval_s: float = 4.0
    seed_if_empty: bool = field(default_factory=lambda: _env_bool("SEED_IF_EMPTY", True))
    public_app_scheme: str = "jdgymsconcept"

    @property
    def dev_mode(self) -> bool:
        return self.env == "dev"


@lru_cache
def get_settings() -> Settings:
    return Settings()
