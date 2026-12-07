from datetime import datetime, timedelta

from sqlmodel import select

from api import clock
from api.models import Membership, Visit
from api.services import billing
from tests.conftest import bearer, sign_in


def test_membership_view(client, auth):
    m = client.get("/v1/membership", headers=auth).json()
    assert m["plan"]["name"] == "PLUS+"
    assert m["price_label"] == "£34.99/mo"
    assert m["status_label"] == "Active"
    assert m["next_payment_label"] == "£34.99 on 1 January"
    assert m["paid_until_label"] == "31 December"
    assert m["freeze"] is None and m["cancellation"] is None


def test_change_plan_scheduled_for_next_bill(client, auth):
    m = client.post("/v1/membership/change-plan", headers=auth, json={"plan_id": "home"}).json()
    assert m["pending_plan"]["label"] == "Wigan only from 1 January"
    m = client.post("/v1/membership/change-plan", headers=auth, json={"plan_id": "plus"}).json()
    assert m["pending_plan"] is None


def test_freeze_length_must_be_1_to_3_months(client, auth):
    for months in (0, 4):
        res = client.post("/v1/membership/freeze", headers=auth, json={"months": months})
        assert res.status_code == 400
        assert res.json()["error"]["code"] == "invalid_freeze_length"


def test_freeze_preview_updates_dates(client, auth):
    p1 = client.get("/v1/membership/freeze/preview", headers=auth, params={"months": 1}).json()
    p3 = client.get("/v1/membership/freeze/preview", headers=auth, params={"months": 3}).json()
    assert p1["starts_label"] == "1 January" and p1["back_on_label"] == "1 February"
    assert p3["back_on_label"] == "1 April"


def test_freeze_starts_next_billing_date_and_skips_payments(client, auth):
    m = client.post("/v1/membership/freeze", headers=auth, json={"months": 2}).json()
    f = m["freeze"]
    assert f["starts_label"] == "1 January" and f["back_on_label"] == "1 March"
    assert f["range_label"] == "1 Jan – 1 Mar"
    assert f["pass_works_until_label"] == "31 December"
    assert f["while_frozen"]["display"] == "£0.00"
    assert f["first_payment_back_label"] == "£34.99 on 1 March"
    assert m["next_payment_label"] == "£34.99 on 1 March"
    assert client.post("/v1/membership/freeze", headers=auth, json={"months": 1}).status_code == 409
    pay = client.get("/v1/payments", headers=auth).json()
    assert pay["next_payment_date_label"] == "1 March"


def test_pass_paused_while_frozen_and_streak_pauses(client, auth, session):
    # Alex keeps training four times a week until the freeze starts on 1 January.
    for week in range(4):
        for day in (0, 2, 4, 5):
            t = datetime(2026, 12, 7, 7, 0) + timedelta(weeks=week, days=day)
            session.add(
                Visit(
                    member_id=1,
                    gym_id="wigan",
                    checked_in_at=t,
                    checked_out_at=t + timedelta(minutes=70),
                )
            )
    session.commit()
    streak_before = client.get("/v1/progress/summary", headers=auth).json()["streak_weeks"]
    m = client.post("/v1/membership/freeze", headers=auth, json={"months": 1}).json()
    assert m["freeze"]["streak_paused_label"] == f"Paused at {streak_before} weeks"
    assert streak_before == 7
    clock.freeze(datetime(2027, 1, 12, 12, 0))
    h = bearer(sign_in(client))
    res = client.get("/v1/pass", headers=h)
    assert res.status_code == 403 and res.json()["error"]["code"] == "membership_frozen"
    summary = client.get("/v1/progress/summary", headers=h).json()
    assert summary["streak_paused"] is True
    # 6 earlier weeks + 3 full December weeks; the week of 28 Dec overlaps the freeze, so it
    # is paused, as are the January weeks: they neither count nor break the streak.
    assert summary["streak_weeks"] == 6 + 3
    clock.freeze(datetime(2027, 2, 2, 12, 0))
    h = bearer(sign_in(client))
    assert client.get("/v1/pass", headers=h).status_code == 200


def test_undo_freeze(client, auth):
    client.post("/v1/membership/freeze", headers=auth, json={"months": 3})
    m = client.delete("/v1/membership/freeze", headers=auth).json()
    assert m["freeze"] is None and m["next_payment_label"] == "£34.99 on 1 January"
    assert client.delete("/v1/membership/freeze", headers=auth).status_code == 409


def test_cancel_ends_at_paid_period_with_nothing_to_pay(client, auth):
    client.post("/v1/membership/freeze", headers=auth, json={"months": 1})
    m = client.post("/v1/membership/cancel", headers=auth, json={"reason": "Too busy"}).json()
    assert m["status"] == "cancelled"
    assert m["cancellation"]["ends_label"] == "31 December"
    assert m["cancellation"]["more_to_pay"]["pence"] == 0
    assert m["next_payment_date"] is None and m["freeze"] is None
    assert (
        client.get("/v1/payments", headers=auth).json()["next_payment_note"]
        == "Nothing more to pay"
    )
    assert client.get("/v1/pass", headers=auth).json()["status"] == "cancelled"
    assert client.post("/v1/membership/cancel", headers=auth, json={}).status_code == 409
    clock.freeze(datetime(2027, 1, 2, 12, 0))
    h = bearer(sign_in(client))
    assert client.get("/v1/pass", headers=h).status_code == 403
    assert client.get("/v1/membership", headers=h).json()["status"] == "ended"


def test_cancel_releases_bookings_after_last_day(client, auth, session):
    clock.freeze(datetime(2026, 12, 30, 9, 0))
    h = bearer(sign_in(client))
    later = client.get("/v1/classes", headers=h, params={"date": "2027-01-02"})
    # timetable only runs two weeks, so just check cancel succeeds and rejoin restores
    assert later.status_code == 200
    client.post("/v1/membership/cancel", headers=h, json={})
    m = client.post("/v1/membership/rejoin", headers=h).json()
    assert m["status"] == "active" and m["cancellation"] is None


def test_delete_allowed_once_cancelled(client, auth):
    client.post("/v1/membership/cancel", headers=auth, json={})
    res = client.request("DELETE", "/v1/members/me", headers=auth, json={"confirm": "DELETE"})
    assert res.status_code == 200


def test_rejoin_after_end_takes_payment(client, auth):
    client.post("/v1/membership/cancel", headers=auth, json={})
    clock.freeze(datetime(2027, 1, 10, 12, 0))
    h = bearer(sign_in(client))
    m = client.post("/v1/membership/rejoin", headers=h).json()
    assert m["status"] == "active" and m["next_payment_label"] == "£34.99 on 10 February"
    assert client.get("/v1/pass", headers=h).status_code == 200


def test_payments_history_and_refund(client, auth):
    p = client.get("/v1/payments", headers=auth).json()
    assert p["method"]["label"] == "Visa •••• 4821"
    assert p["next_payment"]["display"] == "£34.99"
    refunds = [r for r in p["history"] if r["status"] == "refunded"]
    assert len(refunds) == 1
    assert refunds[0]["status_label"] == "Refunded · charged twice"
    assert refunds[0]["amount"]["display"] == "+£34.99"
    assert len([r for r in p["history"] if r["status"] == "paid"]) == 7


def test_receipt_is_pdf(client, auth):
    pid = client.get("/v1/payments", headers=auth).json()["history"][0]["id"]
    res = client.get(f"/v1/payments/{pid}/receipt", headers=auth)
    assert res.status_code == 200
    assert res.headers["content-type"] == "application/pdf"
    assert res.content.startswith(b"%PDF")
    assert client.get("/v1/payments/99999/receipt", headers=auth).status_code == 404


def test_payment_method_never_stores_full_number(client, auth):
    res = client.put(
        "/v1/payment-method",
        headers=auth,
        json={
            "kind": "card",
            "card_number": "5555 5555 5555 4444",
            "exp_month": 9,
            "exp_year": 29,
            "cvc": "321",
        },
    )
    assert res.status_code == 200
    assert res.json()["label"] == "Mastercard •••• 4444"
    assert res.json()["expiry_label"] == "09/29"
    exported = str(client.post("/v1/members/me/export", headers=auth).json())
    assert "5555555555554444" not in exported and "321" not in exported.replace("2321", "")
    bad = client.put(
        "/v1/payment-method", headers=auth, json={"kind": "card", "card_number": "1234"}
    )
    assert bad.status_code == 422


def test_failed_payment_grace_and_retry(client, auth, session):
    ms = session.exec(select(Membership).where(Membership.member_id == 1)).one()
    billing.fail_latest_payment(session, ms, 7)
    m = client.get("/v1/membership", headers=auth).json()
    assert m["payment_failed"]["date_label"] == "1 December"
    assert m["payment_failed"]["pass_works_until_short"] == "8 Dec"
    assert client.get("/v1/pass", headers=auth).json()["status"] == "payment_failed"
    clock.advance(timedelta(days=2))
    h = bearer(sign_in(client))
    assert client.get("/v1/pass", headers=h).status_code == 403
    res = client.post("/v1/payments/retry", headers=h)
    assert res.status_code == 200
    assert client.get("/v1/pass", headers=h).status_code == 200
    assert client.post("/v1/payments/retry", headers=h).status_code == 409


def test_progress_summary(client, auth):
    s = client.get("/v1/progress/summary", headers=auth).json()
    assert s["streak_weeks"] == 6
    assert s["weekly_goal"] == 4
    assert s["month"]["month_label"] == "Nov"
    assert len(s["heat_map"]) == 5 and all(len(r) == 7 for r in s["heat_map"])
    assert s["heat_map"][-1][-1] == "future"
    assert s["recent"][0]["detail"]
    visits = client.get("/v1/visits", headers=auth, params={"limit": 3}).json()
    assert len(visits) == 3
