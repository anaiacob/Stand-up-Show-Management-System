from pydantic import BaseModel

class VenueCreate(BaseModel):
    name: str
    address: str
    capacity: int


class VenueOut(BaseModel):
    venue_id: int
    name: str
    address: str
    capacity: int
