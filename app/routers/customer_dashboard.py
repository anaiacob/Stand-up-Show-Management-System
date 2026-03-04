from fastapi import APIRouter
from app.services import customer_dashboard_service

router = APIRouter(tags=["Customer_Dashboard"])

@router.get("/")
def list_shows():
    return customer_dashboard_service.get_shows()

@router.get("/{show_id}")
def show_details(show_id: int):
    return customer_dashboard_service.get_show_details(show_id)

@router.get("/{show_id}/seats")
def show_seats(show_id: int):
    return customer_dashboard_service.get_available_seats(show_id)

@router.post("/order")
def place_order(payload: list):
    return customer_dashboard_service.create_order(payload)