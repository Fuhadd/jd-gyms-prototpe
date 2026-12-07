import random
from datetime import timedelta

from sqlmodel import select

from api import clock
from api.models import Gym, Notification, Visit
from api.services import occupancy, passcodes
from tests.conftest import bearer, sign_in


def test_gyms_nearest_first_with_busyness(client):
    gyms = client.get("/v1/gyms").json()
    assert [g["id"] for g in gyms][0] == "wigan"
    assert len(gyms) == 5
    assert gyms[0]["level"] in {"quiet", "busy", "very_busy"}
    assert gyms[0]["distance_label"].endswith(" mi")


def test_gyms_search_and_home_flag(client, auth):
    gyms = client.get("/v1/gyms", params={"q": "bol"}).json()
    assert [g["id"] for g in gyms] == ["bolton"]
    gyms = client.get("/v1/gyms", headers=auth).json()
    assert next(g for g in gyms if g["id"] == "wigan")["is_home"] is True


def test_gym_detail(client):
    g = client.get("/v1/gyms/wigan").json()
    assert g["name"] == "JD Gyms Wigan"
    assert "Hybrid Training Zone" in g["facilities"]
    assert client.get("/v1/gyms/nowhere").status_code == 404


def test_occupancy_shape(client, auth):
    o = client.get("/v1/gyms/wigan/occupancy", headers=auth).json()
    assert o["capacity"] == 260
    assert {z["name"] for z in o["zones"]} == {"Free weights", "Cardio", "Hybrid Training Zone"}
    assert sum(z["count"] for z in o["zones"]) == o["count"]
    assert len(o["typical"]["points"]) == 13
    assert o["typical"]["day_label"] == "Mondays"
    assert o["typical"]["now_index"] is not None


def test_drift_moves_count_within_capacity(client, session):
    gym = session.get(Gym, "wigan")
    before = gym.current_count
    rng = random.Random(1)
    seen = set()
    for _ in range(10):
        occupancy.tick(session, rng)
        session.refresh(gym)
        seen.add(gym.current_count)
        assert 0 <= gym.current_count <= gym.capacity
    assert len(seen | {before}) > 1


def test_quiet_alert_fires_once_below_threshold(client, auth, session):
    gym = session.get(Gym, "wigan")
    gym.current_count = 200
    session.add(gym)
    session.commit()
    res = client.post("/v1/gyms/wigan/quiet-alert", headers=auth, json={})
    assert res.status_code == 201
    assert res.json()["threshold"] == 91
    assert client.get("/v1/gyms/wigan/occupancy", headers=auth).json()["alert_active"] is True
    occupancy.make_quiet(session, gym)
    notes = session.exec(select(Notification).where(Notification.kind == "quiet")).all()
    fresh = [n for n in notes if n.created_at == clock.now()]
    assert len(fresh) == 1 and fresh[0].title == "Wigan is quiet now"
    occupancy.fire_quiet_alerts(session)  # does not fire twice
    notes2 = session.exec(select(Notification).where(Notification.kind == "quiet")).all()
    assert len(notes2) == len(notes)


def test_set_home_gym(client, auth):
    res = client.put("/v1/members/me/home-gym", headers=auth, json={"gym_id": "bolton"})
    assert res.json()["is_home"] is True
    assert client.get("/v1/members/me", headers=auth).json()["home_gym"]["name"] == "Bolton"


def test_pass_token_validates_once(client, auth, session):
    p = client.get("/v1/pass", headers=auth).json()
    assert p["valid_for_s"] == 30
    assert p["access_line"] == "PLUS+ · Wigan · any of 100+ gyms"
    visits_before = len(session.exec(select(Visit)).all())
    ok = client.post("/v1/pass/validate", json={"code": p["token"], "gym_id": "wigan"})
    assert ok.status_code == 200 and ok.json()["valid"] is True
    assert len(session.exec(select(Visit)).all()) == visits_before + 1
    replay = client.post("/v1/pass/validate", json={"code": p["token"], "gym_id": "wigan"})
    assert replay.status_code == 409
    assert replay.json()["error"]["code"] == "code_used"


def test_pass_token_expires_after_30_seconds(client, auth):
    p = client.get("/v1/pass", headers=auth).json()
    clock.advance(timedelta(seconds=31))
    res = client.post("/v1/pass/validate", json={"code": p["token"], "gym_id": "wigan"})
    assert res.status_code == 410
    assert res.json()["error"]["code"] == "code_expired"


def test_tampered_token_rejected(client, auth):
    token = client.get("/v1/pass", headers=auth).json()["token"]
    parts = token.split(".")
    parts[1] = "2"  # someone else's member id
    res = client.post("/v1/pass/validate", json={"code": ".".join(parts), "gym_id": "wigan"})
    assert res.status_code == 400


def test_offline_code_from_device_secret(client):
    tokens = sign_in(client)
    device_id, secret = tokens["device_id"], tokens["pass_secret"]
    step = passcodes.time_step()
    code = passcodes.offline_code(secret, device_id, step)
    assert (
        client.post("/v1/pass/validate", json={"code": code, "gym_id": "wigan"}).status_code == 200
    )
    assert (
        client.post("/v1/pass/validate", json={"code": code, "gym_id": "wigan"}).status_code == 409
    )
    old = passcodes.offline_code(secret, device_id, step - 3)
    assert (
        client.post("/v1/pass/validate", json={"code": old, "gym_id": "wigan"}).status_code == 410
    )
    forged = passcodes.offline_code("00" * 32, device_id, step)
    assert (
        client.post("/v1/pass/validate", json={"code": forged, "gym_id": "wigan"}).status_code
        == 400
    )


def test_offline_code_known_vector():
    # The Flutter OfflinePassGenerator test asserts the same values, so both sides agree.
    secret = "11" * 32
    assert passcodes.offline_code(secret, 7, 59889031) == "o1.7.59889031.ca86269372d5ac7a40e3"
    assert passcodes.pin(secret, 59889031) == "585305"


def test_pin_validates(client):
    tokens = sign_in(client)
    pin = client.get("/v1/pass/pin", headers=bearer(tokens)).json()
    assert len(pin["pin"]) == 6 and 0 < pin["valid_for_s"] <= 30
    body = {"pin": pin["pin"], "member_number": "JD 1048 2231", "gym_id": "wigan"}
    assert client.post("/v1/pass/validate", json=body).status_code == 200
    assert client.post("/v1/pass/validate", json=body).status_code == 409
    assert client.post("/v1/pass/validate", json={**body, "pin": "000000"}).status_code in (
        400,
        409,
    )
