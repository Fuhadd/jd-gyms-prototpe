from sqlmodel import select

from api.models import Membership, Payment, PaymentMethod
from tests.conftest import bearer

JOIN = {
    "gym_id": "wigan",
    "plan_id": "plus",
    "full_name": "Jamie Example",
    "email": "jamie@example.com",
    "mobile": "07700 900000",
    "date_of_birth": "1998-05-01",
    "marketing_opt_in": True,
    "payment": {"method": "apple_pay"},
}


def test_plans_show_price_or_gym_set(client):
    plans = client.get("/v1/plans", params={"gym_id": "wigan"}).json()
    plus = next(p for p in plans if p["id"] == "plus")
    home = next(p for p in plans if p["id"] == "home")
    assert plus["price"]["display"] == "£34.99"
    assert plus["price_label"] == "£34.99 a month"
    assert home["name"] == "Wigan only"
    assert home["price"]["pence"] is None
    assert home["price_label"] == "Price set by your gym"
    assert home["joinable_in_app"] is False


def test_join_creates_member_and_signs_in(client, session):
    res = client.post("/v1/members", json=JOIN)
    assert res.status_code == 201, res.text
    body = res.json()
    assert body["paid_today"]["display"] == "£34.99"
    assert body["next_payment_label"] == "£34.99 on 7 January"
    me = client.get("/v1/members/me", headers=bearer(body["tokens"])).json()
    assert me["full_name"] == "Jamie Example"
    assert me["home_gym"]["name"] == "Wigan"
    ms = session.exec(select(Membership).where(Membership.member_id == me["id"])).one()
    assert ms.status == "active" and ms.price_pence == 3499
    assert (
        session.exec(select(Payment).where(Payment.member_id == me["id"])).one().amount_pence
        == 3499
    )


def test_join_validates_fields(client):
    bad = {**JOIN, "mobile": "12345"}
    res = client.post("/v1/members", json=bad)
    assert res.status_code == 422
    assert "mobile" in res.json()["error"]["details"]["fields"]
    young = {**JOIN, "date_of_birth": "2015-01-01"}
    assert client.post("/v1/members", json=young).status_code == 422


def test_join_rejects_existing_email_and_unjoinable_plan(client):
    assert client.post("/v1/members", json={**JOIN, "email": "alex@example.com"}).status_code == 409
    res = client.post("/v1/members", json={**JOIN, "plan_id": "home"})
    assert res.status_code == 400
    assert res.json()["error"]["code"] == "plan_not_joinable"


def test_join_card_keeps_only_last_four_and_declines(client, session):
    card = {"method": "card", "card_number": "4242 4242 4242 4242", "exp_month": 8,
            "exp_year": 30, "cvc": "123"}  # fmt: skip
    res = client.post("/v1/members", json={**JOIN, "payment": card})
    assert res.status_code == 201
    pm = session.exec(select(PaymentMethod).order_by(PaymentMethod.id.desc())).first()
    assert pm.last4 == "4242" and pm.brand == "Visa"
    declined = {**card, "card_number": "4000 0000 0000 0002"}
    res = client.post("/v1/members", json={**JOIN, "email": "x@example.com", "payment": declined})
    assert res.status_code == 402
    bad_luhn = {**card, "card_number": "4242 4242 4242 4241"}
    res = client.post("/v1/members", json={**JOIN, "email": "y@example.com", "payment": bad_luhn})
    assert res.status_code == 422


def test_setup_saves_preferences(client, auth):
    res = client.post("/v1/members/me/setup", headers=auth,
                      json={"face_id": True, "wallet": True, "notifications_enabled": True})  # fmt: skip
    assert res.status_code == 200
    me = client.get("/v1/members/me", headers=auth).json()
    assert me["face_id_enabled"] and me["wallet_enabled"] and me["setup_done"]


def test_get_and_patch_me(client, auth):
    me = client.get("/v1/members/me", headers=auth).json()
    assert me["member_number"] == "JD 1048 2231"
    assert me["initials"] == "AM"
    assert me["date_of_birth_label"] == "14 March 1994"
    res = client.patch("/v1/members/me", headers=auth, json={"mobile": "07700900999"})
    assert res.json()["mobile"] == "07700 900999"
    res = client.patch("/v1/members/me", headers=auth, json={"full_name": " "})
    assert res.status_code == 422
    res = client.patch("/v1/members/me", headers=auth, json={"email": "member1@example.com"})
    assert res.status_code == 409


def test_devices_list_and_sign_out(client, auth):
    devices = client.get("/v1/members/me/devices", headers=auth).json()
    assert devices[0]["current"] is True
    names = [d["name"] for d in devices]
    assert "Apple Watch" in names and "iPad" in names
    ipad = next(d for d in devices if d["name"] == "iPad")
    assert ipad["stale"] is True and ipad["detail"].startswith("Last active 3 months")
    assert client.delete(f"/v1/members/me/devices/{ipad['id']}", headers=auth).status_code == 200
    names = [d["name"] for d in client.get("/v1/members/me/devices", headers=auth).json()]
    assert "iPad" not in names


def test_export_contains_data_without_secrets(client, auth):
    res = client.post("/v1/members/me/export", headers=auth)
    data = res.json()["data"]
    assert data["profile"]["email"] == "alex@example.com"
    assert len(data["payments"]) >= 6
    assert all("pass_secret" not in d for d in data["devices"])


def test_delete_blocked_while_active_then_allowed(client, auth, session):
    res = client.request("DELETE", "/v1/members/me", headers=auth, json={"confirm": "DELETE"})
    assert res.status_code == 409
    assert res.json()["error"]["code"] == "membership_active"
    ms = session.exec(select(Membership)).first()
    ms.status = "cancelled"
    session.add(ms)
    session.commit()
    res = client.request("DELETE", "/v1/members/me", headers=auth, json={"confirm": "delete"})
    assert res.status_code == 400
    res = client.request("DELETE", "/v1/members/me", headers=auth, json={"confirm": "DELETE"})
    assert res.status_code == 200
    assert client.get("/v1/members/me", headers=auth).status_code == 401
