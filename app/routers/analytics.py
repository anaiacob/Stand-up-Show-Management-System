from fastapi import APIRouter, Query
from app.services.analytics_service import *

router = APIRouter(tags=["Analytics"]) 

@router.get("/orders-customers")
def a1(status: str | None = None):
    return orders_with_customers(status)

@router.get("/orders-promotions")
def a2():
    return orders_with_promotions()

@router.get("/tickets-shows")
def a3(show_id: int):
    return tickets_with_shows(show_id)

@router.get("/shows-venues")
def a4():
    return shows_with_venues()

@router.get("/reviews-customers")
def a5(show_id: int):
    return reviews_with_customers(show_id)

@router.get("/shows-staff")
def a6():
    return shows_with_staff()

@router.get("/staff-venues")
def a7():
    return staff_with_venues()

@router.get("/shows-artists")
def a8():
    return shows_with_artists()

@router.get("/artists-genres")
def a9():
    return artists_with_genres()

@router.get("/customers-orders")
def a10():
    return customers_with_orders()

@router.get("/shows-tickets")
def a11():
    return shows_with_ticket_count()

@router.get("/venues-seats")
def a12():
    return venues_with_seats()

@router.get("/above-avg-sales")
def c1():
    return shows_above_avg_sales()

@router.get("/top-customers")
def c2(year: int):
    return top_customers_by_year(year)

@router.get("/sold-out")
def c3():
    return sold_out_shows()

@router.get("/inactive-customers")
def c4(since_date: str):
    return inactive_customers(since_date)

@router.get("/artists-min-shows")
def c5(min_shows: int):
    return artists_with_min_shows(min_shows)

@router.get("/most-used-venues")
def c6():
    return most_used_venues()

@router.get("/avg-rating")
def c7():
    return average_rating_per_show()

@router.get("/revenue")
def c8():
    return revenue_per_show()

