from datetime import timedelta

from sqlmodel import select

from api import clock
from api.models import Booking, ClassSession, Member, Notification, WaitlistEntry
from tests.conftest import bearer, sign_in


def featured(session, name):
    return session.exec(
        select(ClassSession)
        .where(
            ClassSession.name == name,
            ClassSession.gym_id == "wigan",
            ClassSession.cover_instructor.is_not(None) if name == "Bodypump" else True,
        )
        .where(
            ClassSession.starts_at >= clock.now(),
            ClassSession.starts_at < clock.now() + timedelta(hours=4),
        )
    ).first()


def as_member(client, session, member_id):
    email = session.get(Member, member_id).email
    return bearer(sign_in(client, email=email))


def test_timetable_today_matches_design(client, auth):
    res = client.get("/v1/classes", headers=auth).json()
    evening = [c for c in res["classes"] if c["part_of_day"] == "evening"]
    by_time = {c["time_label"]: c for c in evening}
    assert by_time["18:00"]["spaces_text"] == "4 bikes left"
    assert by_time["18:30"]["spaces_text"] == "2 spaces left" and by_time["18:30"]["low_spaces"]
    assert by_time["19:15"]["state"] == "booked" and by_time["19:15"]["cover_instructor"] == "Priya"
    assert by_time["19:15"]["spaces_left"] == 14
    assert by_time["20:00"]["state"] == "waitlisted"
    assert by_time["20:00"]["waitlist_position"] == 2
    assert by_time["20:00"]["spaces_text"] == "Full · 2 on the waitlist"
    assert res["upcoming_bookings"] == 2


def test_timetable_filters(client, auth):
    res = client.get(
        "/v1/classes", headers=auth, params={"type": "Strength", "time_of_day": "evening"}
    ).json()
    assert {c["name"] for c in res["classes"]} == {"JD Burn: Strength", "Bodypump"}
    res = client.get(
        "/v1/classes", headers=auth, params={"has_space": True, "time_of_day": "evening"}
    ).json()
    assert "JD Engine" not in {c["name"] for c in res["classes"]}
    assert client.get("/v1/classes", headers=auth, params={"type": "Zumba"}).status_code == 422


def test_book_capacity_and_double_booking(client, auth, session):
    spin = featured(session, "Spin")
    res = client.post(f"/v1/classes/{spin.id}/book", headers=auth)
    assert res.status_code == 201, res.text
    assert res.json()["class"]["spaces_left"] == 3
    assert res.json()["spot_label"].startswith("bike ")
    again = client.post(f"/v1/classes/{spin.id}/book", headers=auth)
    assert again.status_code == 409 and again.json()["error"]["code"] == "already_booked"


def test_full_class_rejects_booking(client, auth, session):
    engine = featured(session, "JD Engine")
    res = client.post(f"/v1/classes/{engine.id}/book", headers=auth)
    assert res.status_code == 409
    assert res.json()["error"]["code"] in {"class_full"}


def test_fill_class_then_waitlist(client, session):
    burn = featured(session, "JD Burn: Strength")  # 2 spaces left
    bookers = [
        m
        for m in session.exec(select(Member).where(Member.email.like("member%"))).all()
        if not session.exec(
            select(Booking).where(Booking.class_id == burn.id, Booking.member_id == m.id)
        ).first()
    ]
    for m in bookers[:2]:
        assert (
            client.post(
                f"/v1/classes/{burn.id}/book", headers=as_member(client, session, m.id)
            ).status_code
            == 201
        )
    third = as_member(client, session, bookers[2].id)
    assert client.post(f"/v1/classes/{burn.id}/book", headers=third).status_code == 409
    res = client.post(f"/v1/classes/{burn.id}/waitlist", headers=third)
    assert res.status_code == 201 and res.json()["position"] == 1
    assert client.post(f"/v1/classes/{burn.id}/waitlist", headers=third).status_code == 409


def test_waitlist_order_and_offer_flow(client, auth, session):
    engine = featured(session, "JD Engine")
    queue = session.exec(
        select(WaitlistEntry)
        .where(WaitlistEntry.class_id == engine.id)
        .order_by(WaitlistEntry.created_at)
    ).all()
    first, alex_entry = queue[0], queue[1]
    booking = session.exec(
        select(Booking).where(Booking.class_id == engine.id, Booking.placeholder.is_(True))
    ).first()
    # someone cancels: the space goes to the first person waiting, not Alex
    leaver = as_member(client, session, booking.member_id)
    assert client.delete(f"/v1/bookings/{booking.id}", headers=leaver).status_code == 200
    session.refresh(first)
    session.refresh(alex_entry)
    assert first.status == "offered" and alex_entry.status == "waiting"
    assert client.get(f"/v1/waitlist/{alex_entry.id}", headers=auth).json()["position"] == 2
    assert client.post(f"/v1/waitlist/{alex_entry.id}/claim", headers=auth).status_code == 409
    # the space is held for them, so nobody else can book it
    assert client.post(f"/v1/classes/{engine.id}/book", headers=auth).status_code == 409
    # they pass: Alex gets the offer
    other = as_member(client, session, first.member_id)
    assert client.post(f"/v1/waitlist/{first.id}/pass", headers=other).status_code == 200
    offer = client.get(f"/v1/waitlist/{alex_entry.id}", headers=auth).json()
    assert offer["status"] == "offered" and 0 < offer["offer_seconds_left"] <= 900
    note = session.exec(
        select(Notification).where(
            Notification.kind == "spot_offered", Notification.member_id == alex_entry.member_id
        )
    ).first()
    assert note.route == f"/waitlist/{alex_entry.id}/offer"
    claimed = client.post(f"/v1/waitlist/{alex_entry.id}/claim", headers=auth)
    assert claimed.status_code == 201
    assert claimed.json()["class"]["state"] == "booked"


def test_offer_expires_after_15_minutes_and_moves_on(client, session):
    engine = featured(session, "JD Engine")
    queue = session.exec(
        select(WaitlistEntry)
        .where(WaitlistEntry.class_id == engine.id)
        .order_by(WaitlistEntry.created_at)
    ).all()
    first, second = queue
    booking = session.exec(
        select(Booking).where(Booking.class_id == engine.id, Booking.placeholder.is_(True))
    ).first()
    client.delete(
        f"/v1/bookings/{booking.id}", headers=as_member(client, session, booking.member_id)
    )
    clock.advance(timedelta(minutes=14, seconds=59))
    session.refresh(first)
    assert first.status == "offered"
    clock.advance(timedelta(seconds=2))
    second_auth = as_member(client, session, second.member_id)
    client.get(f"/v1/classes/{engine.id}", headers=second_auth)  # any read settles offers
    session.refresh(first)
    session.refresh(second)
    assert first.status == "expired"
    assert second.status == "offered"
    res = client.post(
        f"/v1/waitlist/{first.id}/claim", headers=as_member(client, session, first.member_id)
    )
    assert res.status_code == 410 and res.json()["error"]["code"] == "offer_expired"


def test_free_cancellation_cutoff(client, auth, session):
    bodypump = featured(session, "Bodypump")
    detail = client.get(f"/v1/classes/{bodypump.id}", headers=auth).json()
    assert detail["free_cancel_label"] == "17:15"
    assert detail["reminder_label"] == "18:15"
    res = client.delete(f"/v1/bookings/{detail['booking_id']}", headers=auth)
    assert res.json()["late"] is False
    # rebook and cancel after the cut-off: allowed, recorded late
    booked = client.post(f"/v1/classes/{bodypump.id}/book", headers=auth).json()
    clock.advance(timedelta(minutes=20))
    tokens = sign_in(client)
    res = client.delete(f"/v1/bookings/{booked['id']}", headers=bearer(tokens))
    assert res.status_code == 200 and res.json()["late"] is True
    assert session.get(Booking, booked["id"]).status == "late_cancelled"


def test_cannot_book_or_cancel_started_class(client, auth, session):
    bodypump = featured(session, "Bodypump")
    booking_id = client.get(f"/v1/classes/{bodypump.id}", headers=auth).json()["booking_id"]
    clock.advance(timedelta(hours=2, minutes=20))
    h = bearer(sign_in(client))
    assert (
        client.delete(f"/v1/bookings/{booking_id}", headers=h).json()["error"]["code"]
        == "class_started"
    )
    spin = (
        featured(session, "Spin")
        or session.exec(select(ClassSession).where(ClassSession.name == "Spin")).first()
    )
    assert client.post(f"/v1/classes/{spin.id}/book", headers=h).status_code == 409


def test_my_bookings_upcoming_and_past(client, auth):
    up = client.get("/v1/bookings", headers=auth).json()
    assert [b["class"]["name"] for b in up["bookings"]][:2] == ["Bodypump", "Spin"]
    assert up["waitlist"][0]["class"]["name"] == "JD Engine" and up["waitlist"][0]["position"] == 2
    past = client.get("/v1/bookings", headers=auth, params={"when": "past"}).json()
    assert len(past["bookings"]) >= 3 and all(b["rated"] for b in past["bookings"])


def test_rating_rules(client, auth, session):
    bodypump = featured(session, "Bodypump")
    early = client.post(f"/v1/classes/{bodypump.id}/rating", headers=auth, json={"score": 5})
    assert early.status_code == 409 and early.json()["error"]["code"] == "class_not_ended"
    clock.advance(timedelta(hours=3, minutes=15))
    h = bearer(sign_in(client))
    pending = client.get("/v1/ratings/pending", headers=h).json()
    assert pending["class"]["id"] == bodypump.id
    res = client.post(
        f"/v1/classes/{bodypump.id}/rating",
        headers=h,
        json={"score": 5, "tags": ["Great music"], "comment": "Loved it"},
    )
    assert res.status_code == 201
    assert (
        client.post(f"/v1/classes/{bodypump.id}/rating", headers=h, json={"score": 4}).status_code
        == 409
    )
    assert client.get("/v1/ratings/pending", headers=h).json()["class"] is None
    assert (
        client.post(f"/v1/classes/{bodypump.id}/rating", headers=h, json={"score": 9}).status_code
        == 422
    )
