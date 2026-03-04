from pydantic import BaseModel
from typing import Optional
from datetime import datetime

class TicketCreate(BaseModel):
    show_id: int
    order_id: int
    ticket_type: str
    price: float
    seat_id: Optional[int] = None


class TicketOut(BaseModel):
    ticket_id: int
    show_id: int
    order_id: int
    status: str
    price: float
    issued_at: datetime
