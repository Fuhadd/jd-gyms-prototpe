from fastapi.testclient import TestClient

from api.config import Settings
from api.main import create_app


def test_dev_waitlist_offer(client, auth):
    r = client.post("/v1/dev/waitlist-offer", headers=auth).json()
    wid = int(r["route"].split("/")[2])
    offer = client.get(f"/v1/waitlist/{wid}", headers=auth).json()
    assert offer["status"] == "offered" and offer["class"]["name"] == "JD Engine"
    assert client.post(f"/v1/waitlist/{wid}/claim", headers=auth).status_code == 201


def test_dev_quiet_creates_notification(client, auth):
    r = client.post("/v1/dev/quiet", headers=auth).json()
    assert r["route"] == "/gyms/wigan/live"
    n = client.get("/v1/notifications", headers=auth).json()
    assert n["groups"][0]["items"][0]["title"] == "Wigan is quiet now"
    o = client.get("/v1/gyms/wigan/occupancy", headers=auth).json()
    assert o["level"] == "quiet"


def test_dev_fail_payment_and_end_class(client, auth):
    client.post("/v1/dev/fail-payment", headers=auth)
    assert client.get("/v1/membership", headers=auth).json()["payment_failed"] is not None
    r = client.post("/v1/dev/end-class", headers=auth).json()
    cid = int(r["route"].split("/")[2])
    assert client.get("/v1/ratings/pending", headers=auth).json()["class"]["id"] == cid


def test_dev_reset(client, auth):
    client.post("/v1/membership/cancel", headers=auth, json={})
    assert client.post("/v1/dev/reset").status_code == 200
    assert client.get("/v1/members/me", headers=auth).status_code == 401


def test_dev_routes_hidden_outside_dev_mode():
    app = create_app(Settings(env="production", database_url="sqlite://", occupancy_drift=False))
    with TestClient(app) as c:
        assert c.post("/v1/dev/reset").status_code == 404
        r = c.post("/v1/auth/magic-link", json={"email": "alex@example.com"})
        assert r.status_code == 202 and r.json()["dev_code"] is None


def test_every_route_documented(client):
    spec = client.get("/openapi.json").json()
    for path, ops in spec["paths"].items():
        assert path.startswith("/v1/"), path
        for method, op in ops.items():
            assert op.get("summary"), f"{method} {path} has no summary"
            assert op.get("description"), f"{method} {path} has no description"
