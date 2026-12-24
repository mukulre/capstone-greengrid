from app.app import create_app

def client(fail=False):
    return create_app(fail_mode=fail).test_client()

def test_health():
    assert client().get("/health").status_code == 200

def test_data():
    names = [f["name"] for f in client().get("/api/facilities").json["facilities"]]
    assert names == ["Coimbatore Solar Park", "Madurai Solar Park", "Tirunelveli Solar Park"]

def test_total_generation():
    s = client().get("/api/facilities").json["summary"]
    assert s == {"total_facilities": 3, "total_generation_kw": 690, "offline": 1}

def test_unhealthy_release_detected():
    assert client(fail=True).get("/health").status_code == 503
