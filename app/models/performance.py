from dataclasses import dataclass
from datetime import datetime

@dataclass
class Performance:
    performance_id: int | None
    artist_id: int
    show_id: int
    slot_order: int
    fee: float | None
    start_time: datetime
    end_time: datetime
    notes: str | None
