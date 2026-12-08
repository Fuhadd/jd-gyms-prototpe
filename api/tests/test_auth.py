from datetime import timedelta

from api import clock
from tests.conftest import bearer, sign_in


def test_magic_link_returns_202_and_dev_code(client):
    res = client.post("/v1/auth/magic-link", json={"email": "alex@example.com"})
    assert res.status_code == 202
    body = res.json()
    assert body["sent"] is True
    assert len(body["dev_code"]) == 6
    assert body["dev_link"].startswith("jdgymsconcept://app/auth/verify?token=")


def test_magic_link_unknown_email_does_not_leak(client):
    res = client.post("/v1/auth/magic-link", json={"email": "nobody@example.com"})
    assert res.status_code == 202
    assert res.json()["dev_code"] is None


def test_magic_link_resend_cooldown(client):
    client.post("/v1/auth/magic-link", json={"email": "alex@example.com"})
    res = client.post("/v1/auth/magic-link", json={"email": "alex@example.com"})
    assert res.status_code == 429
    assert res.json()["error"]["code"] == "too_soon"
    clock.advance(timedelta(seconds=31))
    assert client.post("/v1/auth/magic-link", json={"email": "alex@example.com"}).status_code == 202


def test_verify_with_deep_link_token(client):
    link = client.post("/v1/auth/magic-link", json={"email": "alex@example.com"}).json()
    token = link["dev_link"].split("token=")[1]
    res = client.post("/v1/auth/verify", json={"token": token})
    assert res.status_code == 200
    assert res.json()["member"]["first_name"] == "Alex"
    # a link works once
    again = client.post("/v1/auth/verify", json={"token": token})
    assert again.status_code == 410
    assert again.json()["error"]["code"] == "link_used"


def test_verify_wrong_code(client):
    client.post("/v1/auth/magic-link", json={"email": "alex@example.com"})
    res = client.post("/v1/auth/verify", json={"email": "alex@example.com", "code": "000000x"})
    assert res.status_code == 400
    assert res.json()["error"]["code"] == "invalid_code"


def test_verify_expired_link(client):
    code = client.post("/v1/auth/magic-link", json={"email": "alex@example.com"}).json()["dev_code"]
    clock.advance(timedelta(minutes=16))
    res = client.post("/v1/auth/verify", json={"email": "alex@example.com", "code": code})
    assert res.status_code == 410
    assert res.json()["error"]["code"] == "link_expired"


def test_access_token_expires_and_refresh_rotates(client):
    tokens = sign_in(client)
    assert client.get("/v1/members/me", headers=bearer(tokens)).status_code == 200
    clock.advance(timedelta(minutes=16))
    res = client.get("/v1/members/me", headers=bearer(tokens))
    assert res.status_code == 401
    assert res.json()["error"]["code"] == "token_expired"
    new = client.post("/v1/auth/refresh", json={"refresh_token": tokens["refresh_token"]})
    assert new.status_code == 200
    assert client.get("/v1/members/me", headers=bearer(new.json())).status_code == 200
    # the old refresh token was rotated out
    old = client.post("/v1/auth/refresh", json={"refresh_token": tokens["refresh_token"]})
    assert old.status_code == 401


def test_missing_token(client):
    res = client.get("/v1/members/me")
    assert res.status_code == 401
    assert res.json()["error"]["code"] == "missing_token"


def test_logout_revokes_this_device_only(client):
    a = sign_in(client, device="iPhone")
    clock.advance(timedelta(seconds=31))
    b = sign_in(client, device="Pixel")
    assert client.post("/v1/auth/logout", headers=bearer(a)).status_code == 200
    assert client.get("/v1/members/me", headers=bearer(a)).status_code == 401
    assert client.get("/v1/members/me", headers=bearer(b)).status_code == 200


def test_logout_all_revokes_everything(client):
    a = sign_in(client, device="iPhone")
    clock.advance(timedelta(seconds=31))
    b = sign_in(client, device="Pixel")
    assert client.post("/v1/auth/logout-all", headers=bearer(a)).status_code == 200
    assert client.get("/v1/members/me", headers=bearer(b)).status_code == 401
    assert (
        client.post("/v1/auth/refresh", json={"refresh_token": b["refresh_token"]}).status_code
        == 401
    )
