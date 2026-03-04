from pydantic import BaseModel
from typing import Optional
from datetime import datetime

class ShowCreate(BaseModel):
    venue_id: int
    title: str
    subtitle: Optional[str] = None
    date_time: datetime
    duration_minutes: int
    status: str
    staff_id: int
    capacity_override: Optional[int] = None


class ShowUpdateStatus(BaseModel):
    status: str


class ShowOut(BaseModel):
    show_id: int
    title: str
    date_time: datetime
    status: str
    venue_id: int
