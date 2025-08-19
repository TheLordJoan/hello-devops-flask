import pytest
from app import app

@pytest.fixture
def client():
    app.testing = True
    return app.test_client()

def test_root_returns_hola_mundo(client):
    resp = client.get("/")
    assert resp.status_code == 200
    assert b"Hola Mundo" in resp.data or b"Hola Mundo" in resp.data.decode("utf-8", errors="ignore").encode()
