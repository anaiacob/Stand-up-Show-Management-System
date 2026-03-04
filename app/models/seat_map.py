from dataclasses import dataclass

@dataclass
class SeatMap:
    seat_id: int | None
    venue_id: int
    section: str
    row: str
    number: int
    seat_label: str
    price_tier: str
    accessible: bool
