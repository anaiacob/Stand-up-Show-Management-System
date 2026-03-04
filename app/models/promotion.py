from dataclasses import dataclass
from datetime import datetime

@dataclass
class Promotion:
    promo_id: int | None
    code: str
    description: str | None
    discount_type: str
    value: float
    min_order_value: float | None
    valid_from: datetime
    valid_until: datetime
    usage_limit: int | None
    created_at: datetime | None = None
