from dataclasses import dataclass
from datetime import datetime

@dataclass
class Order:
    order_id: int | None
    customer_id: int
    promo_id: int | None
    total_amount: float
    currency: str
    status: str
    created_at: datetime | None = None
    updated_at: datetime | None = None
