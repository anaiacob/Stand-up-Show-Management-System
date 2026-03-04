def require_login(request):
    if not request.session.get("user"):
        raise Exception("Authentication required")


def require_admin(request):
    user = request.session.get("user")
    if not user or user["role"] != "ADMIN":
        raise Exception("Admin access required")


def require_staff(request):
    user = request.session.get("user")
    if not user or user["role"] not in ("ADMIN", "STAFF"):
        raise Exception("Staff access required")
