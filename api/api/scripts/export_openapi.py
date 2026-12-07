"""Write docs/openapi.json and docs/API.md from the live app.

python -m api.scripts.export_openapi ../docs
"""

from __future__ import annotations

import json
import sys
from pathlib import Path

from api.config import Settings
from api.main import TAGS, create_app

INTRO = """# JD Gyms Concept API

The endpoints the member app needs, grouped by feature, with the screens that use them. It is
written for a vendor replacing this prototype backend: match these shapes and the app works
unchanged. The full machine-readable spec is [openapi.json](openapi.json); run the API and
open `/docs` to try any call.

Unofficial concept, not affiliated with JD Gyms. All data is placeholder data.

## Conventions

- Base path `/v1`. JSON in and out. Times are UTC ISO 8601 (`2026-12-07T19:15:00Z`); dates are
  the gym's local date (`2026-12-07`).
- Money is `{"pence": 3499, "display": "£34.99"}`. `pence` is `null` when the price is set by
  the gym, and `display` then reads "Price set by your gym".
- Auth: `Authorization: Bearer <access token>`. Access tokens last 15 minutes. Swap the refresh
  token at `POST /v1/auth/refresh`; refresh tokens rotate on every use. A `401` with code
  `token_expired` means refresh and retry.
- Errors always have this shape, with a stable `code` and a message the app can show as is:

  ```json
  {"error": {"code": "class_full", "message": "This class is full. Join the waitlist instead."}}
  ```

  Validation errors use `422` with `details.fields` naming each bad field.
- Labels such as `time_label`, `spaces_text` or `next_payment_label` are ready to display, so
  wording and date formats live on the server.

## Business rules the server enforces

| Rule | Where | Error code |
|---|---|---|
| A class takes at most `capacity` bookings; an open waitlist offer holds a space | Classes | `class_full` |
| Waitlist is first come, first served | Classes | |
| A freed space is offered to the next person for 15 minutes, then moves on | Classes | `offer_expired` |
| Free cancellation until 2 hours before the start; later cancellations are allowed and recorded as late | Classes | |
| Ratings only after the class ends, once, by people who were booked | Classes | `class_not_ended`, `already_rated` |
| Freeze is 1 to 3 months and starts on the next billing date | Membership | `invalid_freeze_length` |
| Nothing is charged while frozen; the pass and the streak pause | Membership, Pass, Progress | `membership_frozen` |
| Cancelling ends at the end of the paid period with nothing more to pay | Membership | `already_cancelled` |
| Account deletion is blocked while the membership is active and needs `confirm: "DELETE"` | Member | `membership_active`, `confirmation_required` |
| Entry tokens expire after 30 seconds and can be used once | Pass | `code_expired`, `code_used` |
| A failed payment keeps the pass working for 7 days | Pass, Payments | `membership_payment_failed` |
| Magic links work once, for 15 minutes; resend at most every 30 seconds | Auth | `link_used`, `link_expired`, `too_soon` |

## Offline entry codes

The pass works without signal. At sign-in the device receives a `pass_secret`. Each 30-second
step (`unix_seconds // 30`) the app makes:

- QR: `o1.<device_id>.<step>.<mac>`, where `mac` is the first 20 hex characters of
  HMAC-SHA256(key = bytes of the hex `pass_secret`, message = `"<device_id>.<step>"`).
- PIN: six digits, TOTP dynamic truncation of HMAC-SHA256(secret, `"pin.<step>"`).

`POST /v1/pass/validate` accepts these within one step of now, once each. Test vector: secret
`"11" * 32`, device 7, step 59889031 gives `o1.7.59889031.ca86269372d5ac7a40e3` and PIN `585305`.

## Endpoints
"""


SCREENS = {
    "GET /v1/health": "App start (offline detection)",
    "POST /v1/auth/magic-link": "Welcome, CheckEmail (resend)",
    "POST /v1/auth/verify": "CheckEmail, deep link",
    "POST /v1/auth/refresh": "Every screen (HTTP client)",
    "POST /v1/auth/logout": "Profile (Log out)",
    "POST /v1/auth/logout-all": "Profile, Devices",
    "GET /v1/plans": "JoinPlan, ChangePlan",
    "POST /v1/members": "JoinPay, JoinDone",
    "POST /v1/members/me/setup": "Setup",
    "GET /v1/members/me": "Home, Profile, Details, Pass",
    "PATCH /v1/members/me": "Details",
    "GET /v1/members/me/devices": "Devices, Settings",
    "DELETE /v1/members/me/devices/{device_id}": "Devices",
    "POST /v1/members/me/export": "Privacy",
    "DELETE /v1/members/me": "DeleteAccount",
    "GET /v1/pass": "Pass, Home",
    "GET /v1/pass/pin": "PassPin",
    "POST /v1/pass/validate": "Gate hardware (not the app)",
    "GET /v1/gyms": "GymFinder, JoinGym",
    "GET /v1/gyms/{gym_id}": "GymInfo, ContactGym",
    "GET /v1/gyms/{gym_id}/occupancy": "Home, LiveGym",
    "POST /v1/gyms/{gym_id}/quiet-alert": "LiveGym",
    "DELETE /v1/gyms/{gym_id}/quiet-alert": "LiveGym",
    "PUT /v1/members/me/home-gym": "GymInfo",
    "GET /v1/classes": "Classes, ClassFilters",
    "GET /v1/classes/{class_id}": "ClassDetail, Booked, CancelBooking",
    "POST /v1/classes/{class_id}/book": "ClassDetail, Classes",
    "POST /v1/classes/{class_id}/waitlist": "Classes, ClassDetail",
    "GET /v1/waitlist/{entry_id}": "SpotOffered",
    "POST /v1/waitlist/{entry_id}/claim": "SpotOffered",
    "POST /v1/waitlist/{entry_id}/pass": "SpotOffered",
    "DELETE /v1/waitlist/{entry_id}": "MyBookings",
    "GET /v1/bookings": "MyBookings, Home (Up next), Booked",
    "DELETE /v1/bookings/{booking_id}": "CancelBooking",
    "POST /v1/classes/{class_id}/rating": "RateClass",
    "GET /v1/ratings/pending": "Home (rating prompt)",
    "GET /v1/visits": "Progress",
    "GET /v1/progress/summary": "Progress, Home (This week)",
    "GET /v1/rewards": "Rewards, LinkStatus",
    "GET /v1/rewards/transactions": "Rewards",
    "POST /v1/rewards/link-status": "LinkStatus",
    "DELETE /v1/rewards/link-status": "LinkStatus",
    "GET /v1/offers": "Rewards",
    "GET /v1/offers/{offer_id}": "OfferDetail",
    "GET /v1/referrals": "Refer, Profile",
    "POST /v1/referrals/share": "Refer",
    "GET /v1/membership": "Profile, Home, Freeze, Cancel, CancelDone",
    "POST /v1/membership/change-plan": "ChangePlan",
    "GET /v1/membership/freeze/preview": "Freeze",
    "POST /v1/membership/freeze": "Freeze, FreezeDone",
    "DELETE /v1/membership/freeze": "FreezeDone (Undo), Profile",
    "POST /v1/membership/cancel": "Cancel, CancelDone",
    "POST /v1/membership/rejoin": "CancelDone",
    "GET /v1/payments": "Payments, PaymentFailed",
    "GET /v1/payments/{payment_id}/receipt": "Payments",
    "GET /v1/payment-method": "PaymentMethod",
    "PUT /v1/payment-method": "PaymentMethod",
    "POST /v1/payments/retry": "PaymentFailed",
    "GET /v1/notifications": "Notifications, Home (bell)",
    "POST /v1/notifications/read": "Notifications",
    "GET /v1/notification-preferences": "Settings",
    "PUT /v1/notification-preferences": "Settings, Setup",
    "GET /v1/privacy-preferences": "Privacy",
    "PUT /v1/privacy-preferences": "Privacy",
    "GET /v1/support/conversation": "Support",
    "POST /v1/support/messages": "Support",
    "POST /v1/feedback": "Feedback",
    "POST /v1/gyms/{gym_id}/messages": "ContactGym",
    "POST /v1/gyms/{gym_id}/fault-reports": "ContactGym",
    "GET /v1/help/articles": "Help",
    "POST /v1/dev/reset": "Demo panel",
    "POST /v1/dev/waitlist-offer": "Demo panel",
    "POST /v1/dev/quiet": "Demo panel",
    "POST /v1/dev/fail-payment": "Demo panel",
    "POST /v1/dev/end-class": "Demo panel",
}


def errors_of(op: dict) -> str:
    codes = [c for c in op.get("responses", {}) if c.startswith(("4", "5"))]
    return ", ".join(codes)


def api_md(spec: dict) -> str:
    out = [INTRO]
    by_tag: dict[str, list[tuple[str, str, dict]]] = {}
    for path, ops in spec["paths"].items():
        for method, op in ops.items():
            tag = (op.get("tags") or ["Other"])[0]
            by_tag.setdefault(tag, []).append((method.upper(), path, op))
    for tag in TAGS:
        rows = by_tag.get(tag["name"])
        if not rows:
            continue
        out.append(f"\n### {tag['name']}\n\n{tag['description']}\n")
        out.append("| Method | Path | What it does | Used by | Errors |")
        out.append("|---|---|---|---|---|")
        for method, path, op in rows:
            out.append(
                f"| {method} | `{path}` | {op.get('summary', '')} | {SCREENS.get(f'{method} {path}', '')} | "
                f"{errors_of(op)} |"
            )
    out.append("")
    return "\n".join(out)


def main() -> None:
    target = Path(sys.argv[1] if len(sys.argv) > 1 else ".")
    target.mkdir(parents=True, exist_ok=True)
    app_ = create_app(
        Settings(database_url="sqlite://", occupancy_drift=False, seed_if_empty=False)
    )
    spec = app_.openapi()
    missing = [
        f"{m.upper()} {p}"
        for p, ops in spec["paths"].items()
        for m in ops
        if f"{m.upper()} {p}" not in SCREENS
    ]
    if missing:
        raise SystemExit(f"Add screens for: {missing}")
    (target / "openapi.json").write_text(json.dumps(spec, indent=2, ensure_ascii=False) + "\n")
    (target / "API.md").write_text(api_md(spec))
    print(f"Wrote {target}/openapi.json and {target}/API.md ({len(spec['paths'])} paths)")


if __name__ == "__main__":
    main()
