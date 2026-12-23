from uuid import UUID
from fastapi import FastAPI, HTTPException

app = FastAPI(title="SoundAtlas", version="0.1.0")

@app.get("/health")
def health():
    return {"status": "ok"}

@app.get("/v1/artists/{artist_id}")
def artist(artist_id: UUID):
    # Persistence is not connected yet.
    raise HTTPException(status_code=404, detail="Artist not found")
