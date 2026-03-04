from dataclasses import dataclass
from datetime import datetime

@dataclass
class StaffVenue:
    staff_id: int
    venue_id: int
    role_at_venue: str
    assigned_from: datetime | None = None
    assigned_to: datetime | None = None
