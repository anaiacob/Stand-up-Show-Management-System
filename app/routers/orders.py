from fastapi import APIRouter, Request
from app.services import orders_service
from app.services.permissions import require_login, require_admin

router = APIRouter()

@router.post("/")
def create_order(
    request: Request,
    customer_id: int,
    promo_id: int | None = None,
    total_amount: float = 0,
    currency: str = "RON"
):
    require_login(request)
    return orders_service.insert_order(
        customer_id, promo_id, total_amount, currency
    )


@router.put("/{order_id}")
def update_order_status(
    request: Request,
    order_id: int,
    status: str
):
    require_login(request)
    return orders_service.update_order_status(order_id, status)


@router.delete("/{order_id}")
def delete_order(request: Request, order_id: int):
    require_login(request)
    return orders_service.delete_order(order_id)


@router.get("/reports/by-status")
def orders_by_status(request: Request):
    require_admin(request)
    return orders_service.orders_by_status()
