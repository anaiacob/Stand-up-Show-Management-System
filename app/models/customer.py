from dataclasses import dataclass
from datetime import datetime

@dataclass
class Customer:
    customer_id: int | None
    first_name: str
    last_name: str
    email: str
    phone: str | None
    password_hash: str
    created_at: datetime | None = None
    last_login: datetime | None = None
    preferences: str | None = None
