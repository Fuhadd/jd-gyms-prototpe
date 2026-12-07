from fastapi import APIRouter

from api.errors import ApiError


def test_health_ok(client):
    res = client.get("/v1/health")
    assert res.status_code == 200
    body = res.json()
    assert body["status"] == "ok"
    assert body["env"] == "dev"
    assert body["time"].endswith("Z")


def test_unknown_route_uses_error_shape(client):
    res = client.get("/v1/does-not-exist")
    assert res.status_code == 404
    assert res.json() == {"error": {"code": "not_found", "message": "Not Found"}}


def test_api_error_shape(app, client):
    router = APIRouter()

    @router.get("/v1/_boom")
    def boom():
        raise ApiError(409, "class_full", "This class is full.")

    app.include_router(router)
    res = client.get("/v1/_boom")
    assert res.status_code == 409
    assert res.json() == {"error": {"code": "class_full", "message": "This class is full."}}


def test_validation_error_shape(app, client):
    router = APIRouter()

    @router.get("/v1/_num")
    def num(n: int):
        return {"n": n}

    app.include_router(router)
    res = client.get("/v1/_num", params={"n": "abc"})
    assert res.status_code == 422
    err = res.json()["error"]
    assert err["code"] == "validation_error"
    assert "n" in err["details"]["fields"]


def test_openapi_lists_v1_routes(client):
    spec = client.get("/openapi.json").json()
    assert "/v1/health" in spec["paths"]
