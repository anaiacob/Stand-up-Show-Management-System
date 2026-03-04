from dataclasses import dataclass
from datetime import datetime

@dataclass
class Staff:
    staff_id: int | None
    name: str
    email: str
    phone: str | None
    role: str
    password_hash: str
    permissions: str | None
    active: bool
    created_at: datetime | None = None
