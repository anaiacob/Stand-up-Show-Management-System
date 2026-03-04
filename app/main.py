from fastapi import FastAPI, Request
from fastapi.responses import RedirectResponse
from fastapi.staticfiles import StaticFiles
from fastapi.templating import Jinja2Templates
from starlette.middleware.sessions import SessionMiddleware

from app.routers import (
    auth,
    customers,
    orders,
    shows,
    reviews,
    analytics,
    artist
)

app = FastAPI()

app.add_middleware(
    SessionMiddleware,
    secret_key="super-secret-key-change-this"
)

app.mount(
    "/static",
    StaticFiles(directory="static"),
    name="static"
)

templates = Jinja2Templates(directory="templates")

@app.get("/")
def root(request: Request):
    user = request.session.get("user")
    if user:
        return RedirectResponse("/dashboard", status_code=302)

    return templates.TemplateResponse(
        "login.html",
        {"request": request}
    )

@app.get("/dashboard")
def dashboard(request: Request):
    user = request.session.get("user")
    if not user:
        return RedirectResponse("/", status_code=302)

    return templates.TemplateResponse(
        "dashboard.html",
        {
            "request": request,
            "user": user
        }
    )


@app.get("/orders")
def orders_page(request: Request):
    user = request.session.get("user")
    if not user:
        return RedirectResponse("/", status_code=302)

    return templates.TemplateResponse(
        "orders.html",
        {"request": request, "user": user}
    )


@app.get("/shows")
def shows_page(request: Request):
    user = request.session.get("user")
    if not user:
        return RedirectResponse("/", status_code=302)

    return templates.TemplateResponse(
        "shows.html",
        {"request": request, "user": user}
    )

@app.get("/artist")
def artist_page(request: Request):
    user = request.session.get("user")
    if not user:
        return RedirectResponse("/", status_code=302)

    return templates.TemplateResponse(
        "artist.html",
        {"request": request, "user": user}
    )

@app.get("/reviews")
def reviews_page(request: Request):
    user = request.session.get("user")
    if not user:
        return RedirectResponse("/", status_code=302)

    return templates.TemplateResponse(
        "reviews.html",
        {"request": request, "user": user}
    )

@app.get("/customer_dashboard")
def customer_dashboard(request: Request):
    user = request.session.get("user")
    if not user:
        return RedirectResponse("/", status_code=302)

    return templates.TemplateResponse(
        "customer_dashboard.html",
        {"request": request, "user": user}
    )

@app.get("/cart")
def cart_page(request: Request):
    user = request.session.get("user")
    if not user:
        return RedirectResponse("/", status_code=302)

    return templates.TemplateResponse(
        "cart.html",
        {"request": request, "user": user}
    )

@app.get("/contact")
def contact_page(request: Request):
    user = request.session.get("user")
    if not user:
        return RedirectResponse("/", status_code=302)

    return templates.TemplateResponse(
        "contact.html",
        {"request": request, "user": user}
    )

@app.get("/show_details/{show_id}")
def show_details_page(request: Request):
    user = request.session.get("user")
    if not user:
        return RedirectResponse("/", status_code=302)

    return templates.TemplateResponse(
        "show_details.html",
        {"request": request, "user": user}
    )

@app.get("/analytics")
def analytics_page(request: Request):
    user = request.session.get("user")
    if not user or user["role"] != "ADMIN":
        return RedirectResponse("/", status_code=302)

    return templates.TemplateResponse(
        "analytics.html",
        {"request": request, "user": user}
    )

app.include_router(auth.router)
app.include_router(customers.router, prefix="/api/customers")
app.include_router(orders.router, prefix="/api/orders")
app.include_router(shows.router, prefix="/api/shows")
app.include_router(reviews.router, prefix="/api/reviews")
app.include_router(analytics.router, prefix="/api/analytics")
app.include_router(analytics.router, prefix="/api/cart")
app.include_router(customers.router, prefix="/api/customer_dashboard")
app.include_router(shows.router, prefix="/api/show_details")
app.include_router(orders.router, prefix="/api/contact")
app.include_router(artist.router, prefix="/api/artist")