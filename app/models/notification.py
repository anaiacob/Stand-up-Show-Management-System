from dataclasses import dataclass
from datetime import datetime

@dataclass
class Notification:
    notification_id: int | None
    customer_id: int
    show_id: int | None
    channel: str
    subject: str
    message: str
    sent_at: datetime | None = None
    status: str
