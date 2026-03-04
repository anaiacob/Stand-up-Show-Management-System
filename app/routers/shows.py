from http.client import HTTPException
from fastapi import APIRouter
from app.services.shows_service import (
    get_all_shows,
    create_show,
    update_show,
    delete_show_by_title
)

router = APIRouter(tags=["Shows"])


@router.get("/")
def list_shows():
    return get_all_shows()


@router.post("/")
def add_show(payload: dict):
    return create_show(payload)


@router.put("/{show_id}")
def modify_show(show_id: int, payload: dict):
    return update_show(show_id, payload)


@router.delete("/by-title/{title}")
def remove_show(title: str):
    ok = delete_show_by_title(title)
    if not ok:
        raise HTTPException(status_code=404, detail="Show not found")
    return {"message": "Show sters cu succes"}
