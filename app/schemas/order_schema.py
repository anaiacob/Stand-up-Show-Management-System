from pydantic import BaseModel
from typing import Optional
from datetime import datetime

class OrderCreate(BaseModel):
    customer_id: int
    promo_id: Optional[int] = None
    total_amount: float
    currency: str = "RON"


class OrderUpdateStatus(BaseModel):
    status: str


class OrderOut(BaseModel):
    order_id: int
    customer_id: int
    total_amount: float
    currency: str
    status: str
    created_at: datetime
