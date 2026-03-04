from dataclasses import dataclass
from datetime import datetime

@dataclass
class Show:
    show_id: int | None
    venue_id: int
    title: str
    subtitle: str | None
    date_time: datetime
    duration_minutes: int
    capacity_override: int | None
    status: str
    ticket_policy: str | None
    staff_id: int
    created_at: datetime | None = None
    updated_at: datetime | None = None
