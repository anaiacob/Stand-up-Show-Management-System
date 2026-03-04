from dataclasses import dataclass
from datetime import datetime

@dataclass
class User:
    user_id: int | None
    customer_id: int
    email: str
    password_hash: str
    role: str
    created_at: datetime | None = None
