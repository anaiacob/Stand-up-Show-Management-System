from fastapi import APIRouter, Request
from app.services import customers_service
from app.services.permissions import require_login, require_admin


router = APIRouter(tags=["Customers"])

@router.post("/")
def create_customer(
    request: Request,
    first_name: str,
    last_name: str,
    email: str,
    phone: str | None = None
):
    require_admin(request)
    return customers_service.insert_customer(first_name, last_name, email, phone)


@router.put("/{customer_id}")
def update_customer(
    request: Request,
    customer_id: int,
    first_name: str,
    last_name: str,
    phone: str | None = None
):
    require_login(request)
    return customers_service.update_customer(
        customer_id, first_name, last_name, phone
    )


@router.delete("/{customer_id}")
def delete_customer(request: Request, customer_id: int):
    require_admin(request)
    return customers_service.delete_customer(customer_id)


@router.get("/reports/total-spent")
def customers_total_spent(request: Request):
    require_admin(request)
    return customers_service.customers_with_total_spent()
