from dataclasses import dataclass
from datetime import datetime

@dataclass
class Ticket:
    ticket_id: int | None
    show_id: int
    order_id: int
    ticket_type: str
    price: float
    seat_id: int | None
    seat_label: str | None
    status: str
    qr_code_url: str | None
    issued_at: datetime | None = None
    checked_in_at: datetime | None = None
