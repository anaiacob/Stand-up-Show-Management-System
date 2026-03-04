from fastapi import APIRouter, Request, Form
from fastapi.responses import RedirectResponse
from app.services.auth_service import authenticate_user, register_user

router = APIRouter()

@router.post("/login")
def login(
    request: Request,
    email: str = Form(...),
    password: str = Form(...)
):
    user = authenticate_user(email, password)
    if not user:
        return RedirectResponse("/", status_code=302)

    request.session["user"] = {
        "user_id": user["user_id"],
        "customer_id": user["customer_id"],
        "email": user["email"],
        "role": user["role"]
    }

    if user["role"] == "ADMIN":
        return RedirectResponse("/analytics", status_code=302)
    if user["role"] == "STAFF":
        return RedirectResponse("/shows", status_code=302)
    return RedirectResponse("/dashboard", status_code=302)


@router.post("/register")
def register(
    request: Request,
    first_name: str = Form(...),
    last_name: str = Form(...),
    email: str = Form(...),
    phone: str | None = Form(None),
    password: str = Form(...)
):
    user = register_user(first_name, last_name, email, phone, password)
    if not user:
        return RedirectResponse("/", status_code=302)

    request.session["user"] = {
        "user_id": user["user_id"],
        "customer_id": user["customer_id"],
        "email": user["email"],
        "role": user["role"]
    }

    return RedirectResponse("/dashboard", status_code=302)


@router.get("/logout")
def logout(request: Request):
    request.session.clear()
    return RedirectResponse("/", status_code=302)
