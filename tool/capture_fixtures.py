"""Save real responses from a running API as Flutter test fixtures.

Usage: start the API (make api), then run `python3 tool/capture_fixtures.py`.
Signs in as the demo member and writes app/test/fixtures/<name>.json.
"""

from __future__ import annotations

import json
import pathlib
import urllib.request

BASE = "http://localhost:8000/v1"
OUT = pathlib.Path(__file__).resolve().parent.parent / "app" / "test" / "fixtures"


def call(method: str, path: str, body: dict | None = None, token: str | None = None):
    data = json.dumps(body).encode() if body is not None else None
    req = urllib.request.Request(BASE + path, data=data, method=method)
    req.add_header("Content-Type", "application/json")
    if token:
        req.add_header("Authorization", f"Bearer {token}")
    with urllib.request.urlopen(req) as r:
        return json.loads(r.read() or b"null")


def main() -> None:
    OUT.mkdir(parents=True, exist_ok=True)
    call("POST", "/dev/reset")
    link = call("POST", "/auth/magic-link", {"email": "alex@example.com"})
    token = link["dev_link"].split("token=")[1]
    tokens = call("POST", "/auth/verify", {"token": token, "device": {"name": "Test"}})
    at = tokens["access_token"]
    classes = call("GET", "/classes", token=at)
    offers = call("GET", "/offers", token=at)
    paths = {
        "tokens": None,
        "member": "/members/me",
        "devices": "/members/me/devices",
        "pass": "/pass",
        "pin": "/pass/pin",
        "plans": "/plans",
        "gyms": "/gyms",
        "gym": "/gyms/wigan",
        "occupancy": "/gyms/wigan/occupancy",
        "classes": "/classes",
        "class": f"/classes/{classes['classes'][0]['id']}",
        "bookings": "/bookings",
        "pending_rating": "/ratings/pending",
        "visits": "/visits",
        "progress": "/progress/summary",
        "rewards": "/rewards",
        "transactions": "/rewards/transactions",
        "offers": "/offers",
        "offer": f"/offers/{offers[0]['id']}",
        "referrals": "/referrals",
        "membership": "/membership",
        "freeze_preview": "/membership/freeze/preview?months=1",
        "payments": "/payments",
        "payment_method": "/payment-method",
        "notifications": "/notifications",
        "notification_prefs": "/notification-preferences",
        "privacy_prefs": "/privacy-preferences",
        "conversation": "/support/conversation",
        "articles": "/help/articles",
    }
    for name, path in paths.items():
        data = tokens if path is None else call("GET", path, token=at)
        (OUT / f"{name}.json").write_text(json.dumps(data, indent=1, ensure_ascii=False) + "\n")
    print(f"Wrote {len(paths)} fixtures to {OUT}")
    call("POST", "/dev/reset")


if __name__ == "__main__":
    main()
