from fastapi.testclient import TestClient
from soundatlas.main import app

client = TestClient(app)

def test_health():
    assert client.get("/health").json() == {"status": "ok"}

def test_unknown_artist():
    assert client.get("/v1/artists/00000000-0000-0000-0000-000000000001").status_code == 404
