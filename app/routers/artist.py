from http.client import HTTPException
from fastapi import APIRouter
from app.services.artist_service import (
    get_all_artists,
    create_artist,
    update_artist,
    delete_artist_by_name
)
router = APIRouter(tags=["Artists"])

@router.get("/")
def list_artists():
    return get_all_artists()

@router.post("/")
def add_artist(payload: dict):
    return create_artist(payload)

@router.put("/{artist_id}")
def modify_artist(artist_id: int, payload: dict):
    return update_artist(artist_id, payload)

@router.delete("/by-name/{name}")
def remove_artist_by_name(name: str):
    ok = delete_artist_by_name(name)
    if not ok:
        raise HTTPException(status_code=404, detail="Artist not found")
    return {"message": "Artist șters cu succes"}