import base64

from sqlmodel import select

from api.models import FeedbackItem, Payment


def test_rewards_balance_tier_and_tasks(client, auth):
    r = client.get("/v1/rewards", headers=auth).json()
    assert r["balance"]["display"] == "£18.40"
    assert r["tier"]["name"] == "Gold"
    assert r["link"]["detail"].startswith("Linked 3 March")
    titles = [t["title"] for t in r["earn_tasks"]]
    assert titles == ["4 visits this week", "8-week streak", "Bring a friend"]
    assert r["earn_tasks"][1]["progress"] == 0.75
    assert r["earn_tasks"][2]["reward"]["display"] == "+£5.00"
    tx = client.get("/v1/rewards/transactions", headers=auth).json()
    assert sum(t["amount"]["pence"] for t in tx) == 1840


def test_link_and_unlink_status(client, auth):
    assert (
        client.post(
            "/v1/rewards/link-status", headers=auth, json={"email": "alex@example.com"}
        ).status_code
        == 409
    )
    r = client.delete("/v1/rewards/link-status", headers=auth).json()
    assert r["link"]["linked"] is False
    r = client.post(
        "/v1/rewards/link-status", headers=auth, json={"email": "alex@example.com"}
    ).json()
    assert r["link"]["linked"] is True


def test_offers(client, auth):
    offers = client.get("/v1/offers", headers=auth).json()
    assert offers[0]["id"] == "kit-20" and offers[0]["headline"] == "20% off"
    o = client.get("/v1/offers/kit-20", headers=auth).json()
    assert o["code"] == "JDGYM-4X9P" and o["ends_label"] == "31 December"
    assert len(o["terms"]) == 3
    assert client.get("/v1/offers/nope", headers=auth).status_code == 404


def test_referrals_and_share(client, auth):
    r = client.get("/v1/referrals", headers=auth).json()
    assert r["code"] == "ALEX-7Q2K" and r["earned"]["display"] == "£10.00"
    assert [f["initials"] for f in r["friends"]] == ["SK", "JL", "RP"]
    assert r["friends"][2]["status"] == "pending"
    s = client.post("/v1/referrals/share", headers=auth, json={"channel": "system"}).json()
    assert "ALEX-7Q2K" in s["share_text"]


def test_notifications_grouped_and_mark_read(client, auth):
    n = client.get("/v1/notifications", headers=auth).json()
    labels = [g["label"] for g in n["groups"]]
    assert labels[0] == "Today"
    assert n["unread_count"] == 3
    first = n["groups"][0]["items"][0]
    assert first["title"] == "Wigan is quiet now" and first["route"] == "/gyms/wigan/live"
    client.post("/v1/notifications/read", headers=auth, json={"ids": [first["id"]]})
    assert client.get("/v1/notifications", headers=auth).json()["unread_count"] == 2
    client.post("/v1/notifications/read", headers=auth, json={})
    assert client.get("/v1/notifications", headers=auth).json()["unread_count"] == 0


def test_notification_preferences(client, auth):
    p = client.get("/v1/notification-preferences", headers=auth).json()
    assert p == {
        "class_reminders": True,
        "quiet_alerts": True,
        "waitlist_updates": True,
        "offers": False,
    }
    p["offers"] = True
    assert client.put("/v1/notification-preferences", headers=auth, json=p).json()["offers"] is True


def test_privacy_preferences(client, auth):
    p = client.get("/v1/privacy-preferences", headers=auth).json()
    assert p["visit_history"] and not p["personalised_offers"] and p["location"]
    assert p["devices_label"].startswith("This iPhone and 1 Apple Watch")
    body = {"visit_history": False, "personalised_offers": True, "location": False}
    p = client.put("/v1/privacy-preferences", headers=auth, json=body).json()
    assert p["visit_history"] is False and p["personalised_offers"] is True


def test_support_duplicate_charge_refund_flow(client, auth, session):
    conv = client.get("/v1/support/conversation", headers=auth).json()
    assert conv["messages"][0]["sender"] == "agent"
    res = client.post(
        "/v1/support/messages", headers=auth, json={"text": "I was charged twice this month"}
    )
    assert res.status_code == 201
    msgs = res.json()["messages"]
    assert msgs[0]["sender"] == "member"
    assert "refunded" in msgs[1]["text"]
    assert msgs[2]["card"]["type"] == "refund" and msgs[2]["card"]["amount"]["display"] == "£34.99"
    assert msgs[3]["text"] == "All sorted. Anything else?"
    refunded = session.exec(
        select(Payment).where(Payment.note == "charged twice", Payment.status == "refunded")
    ).all()
    assert len(refunded) == 2  # the older one from the seed, plus this one
    history = client.get("/v1/payments", headers=auth).json()["history"]
    assert history[0]["status_label"] == "Refunded · charged twice"
    again = client.post(
        "/v1/support/messages", headers=auth, json={"text": "charged twice again?"}
    ).json()
    assert "can't see a duplicate" in again["messages"][1]["text"]


def test_support_routes_to_screens(client, auth):
    msgs = client.post(
        "/v1/support/messages", headers=auth, json={"text": "how do I freeze"}
    ).json()["messages"]
    assert msgs[-1]["card"] == {
        "type": "link",
        "label": "Freeze my membership",
        "route": "/membership/freeze",
    }
    msgs = client.post("/v1/support/messages", headers=auth, json={"text": "thanks!"}).json()[
        "messages"
    ]
    assert msgs[-1]["text"] == "Any time. Have a good session."


def test_feedback_gym_message_and_fault_report(client, auth, session):
    photo = base64.b64encode(b"\x89PNG fake").decode()
    r = client.post(
        "/v1/feedback",
        headers=auth,
        json={
            "score": 4,
            "topic": "Booking classes",
            "text": "Recurring bookings please",
            "screenshot_base64": photo,
            "app_version": "2.0",
        },
    )
    assert r.status_code == 201
    assert (
        client.post("/v1/feedback", headers=auth, json={"score": 6, "text": "x"}).status_code == 422
    )
    r = client.post(
        "/v1/gyms/wigan/messages",
        headers=auth,
        json={"topic": "Lost property", "text": "Water bottle"},
    )
    assert r.status_code == 201 and "Wigan team" in r.json()["message"]
    r = client.post(
        "/v1/gyms/wigan/fault-reports",
        headers=auth,
        json={"machine": "Treadmill 4", "photo_base64": photo},
    )
    assert r.status_code == 201
    kinds = {f.kind for f in session.exec(select(FeedbackItem)).all()}
    assert kinds == {"app", "gym_message", "fault"}
    bad = client.post(
        "/v1/gyms/wigan/fault-reports",
        headers=auth,
        json={"machine": "Rower", "photo_base64": "!!"},
    )
    assert bad.status_code == 422


def test_help_search(client):
    top = client.get("/v1/help/articles").json()
    assert [a["title"] for a in top[:3]] == [
        "The gate won't read my pass",
        "Can I use other JD Gyms?",
        "When will I be charged?",
    ]
    found = client.get("/v1/help/articles", params={"q": "freeze"}).json()
    assert any(a["id"] == "freeze" for a in found)
    assert (
        client.get("/v1/help/articles", params={"category": "Payments"}).json()[0]["category"]
        == "Payments"
    )
