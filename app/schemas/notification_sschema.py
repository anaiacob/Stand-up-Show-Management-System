from pydantic import BaseModel
from typing import Optional
from datetime import datetime

class NotificationCreate(BaseModel):
    customer_id: int
    show_id: Optional[int]
    channel: str
    subject: str
    message: str


class NotificationOut(BaseModel):
    notification_id: int
    customer_id: int
    channel: str
    subject: str
    status: str
    sent_at: Optional[datetime]
