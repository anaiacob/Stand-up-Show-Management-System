from dataclasses import dataclass

@dataclass
class Venue:
    venue_id: int | None
    name: str
    address: str
    capacity: int
