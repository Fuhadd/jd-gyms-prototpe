"""Entry codes.

Three kinds of code can open a gate:

* Online token (from GET /pass): ``p1.<member>.<device>.<exp>.<nonce>.<sig>``, signed with the
  server key, valid for 30 seconds, accepted once.
* Offline code (made on the phone): ``o1.<device>.<step>.<mac>`` where ``step`` is the 30-second
  time step (unix seconds // 30) and ``mac`` is the first 20 hex chars of
  HMAC-SHA256(key = device pass secret, msg = "<device>.<step>"). Accepted within one step of
  now, once.
* PIN: six digits, TOTP-style dynamic truncation of HMAC-SHA256(secret, "pin.<step>").

The app implements the offline code and PIN with the same algorithm (see the Flutter
`OfflinePassGenerator`), so a phone with no signal still gets in.
"""

from __future__ import annotations

import base64
import hashlib
import hmac
import secrets
from dataclasses import dataclass
from datetime import UTC, datetime

from .. import clock

STEP_S = 30


def unix(dt: datetime) -> int:
    return int(dt.replace(tzinfo=UTC).timestamp())


def time_step(at: datetime | None = None) -> int:
    return unix(at or clock.now()) // STEP_S


def _mac(key: bytes, msg: str) -> bytes:
    return hmac.new(key, msg.encode(), hashlib.sha256).digest()


def offline_code(pass_secret: str, device_id: int, step: int) -> str:
    mac = _mac(bytes.fromhex(pass_secret), f"{device_id}.{step}").hex()[:20]
    return f"o1.{device_id}.{step}.{mac}"


def pin(pass_secret: str, step: int) -> str:
    mac = _mac(bytes.fromhex(pass_secret), f"pin.{step}")
    offset = mac[-1] & 0x0F
    value = int.from_bytes(mac[offset : offset + 4], "big") & 0x7FFFFFFF
    return f"{value % 1_000_000:06d}"


def online_token(server_key: str, member_id: int, device_id: int, exp: int) -> tuple[str, str]:
    nonce = secrets.token_urlsafe(9)
    body = f"p1.{member_id}.{device_id}.{exp}.{nonce}"
    sig = base64.urlsafe_b64encode(_mac(server_key.encode(), body)[:16]).decode().rstrip("=")
    return f"{body}.{sig}", nonce


@dataclass
class Parsed:
    kind: str  # online | offline
    member_id: int | None
    device_id: int
    exp: int | None = None
    step: int | None = None
    jti: str = ""


class CodeError(Exception):
    def __init__(self, code: str, message: str, status: int = 400):
        super().__init__(message)
        self.code = code
        self.message = message
        self.status = status


def parse_online(server_key: str, token: str) -> Parsed:
    parts = token.split(".")
    if len(parts) != 6 or parts[0] != "p1":
        raise CodeError("invalid_code", "This code isn't a JD Gyms pass.")
    body = ".".join(parts[:5])
    expected = base64.urlsafe_b64encode(_mac(server_key.encode(), body)[:16]).decode().rstrip("=")
    if not hmac.compare_digest(expected, parts[5]):
        raise CodeError("invalid_code", "This pass code isn't valid.")
    try:
        member_id, device_id, exp = int(parts[1]), int(parts[2]), int(parts[3])
    except ValueError as exc:
        raise CodeError("invalid_code", "This pass code isn't valid.") from exc
    return Parsed("online", member_id, device_id, exp=exp, jti=f"p:{parts[4]}")


def parse_offline(code: str) -> tuple[int, int, str]:
    parts = code.split(".")
    if len(parts) != 4 or parts[0] != "o1":
        raise CodeError("invalid_code", "This code isn't a JD Gyms pass.")
    try:
        return int(parts[1]), int(parts[2]), parts[3]
    except ValueError as exc:
        raise CodeError("invalid_code", "This pass code isn't valid.") from exc
