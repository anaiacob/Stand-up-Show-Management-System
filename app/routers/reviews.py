from fastapi import APIRouter, Request
from app.services import reviews_service
from app.services.permissions import require_login, require_admin

router = APIRouter()

@router.post("/")
def add_review(
    request: Request,
    show_id: int,
    customer_id: int,
    rating: int,
    comment: str | None = None
):
    require_login(request)
    return reviews_service.insert_review(
        show_id, customer_id, rating, comment
    )


@router.put("/{review_id}")
def update_review_visibility(
    request: Request,
    review_id: int,
    visible: bool
):
    require_login(request)
    return reviews_service.update_review_visibility(review_id, visible)


@router.delete("/{review_id}")
def delete_review(request: Request, review_id: int):
    require_login(request)
    return reviews_service.delete_review(review_id)


@router.get("/reports/average-rating")
def average_rating(request: Request):
    require_admin(request)
    return reviews_service.average_rating_per_show()
