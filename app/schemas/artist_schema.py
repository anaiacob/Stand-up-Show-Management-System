from pydantic import BaseModel
from typing import Optional
from datetime import datetime

class ArtistCreate(BaseModel):
    name: str
    stage_name: Optional[str] = None
    bio: Optional[str] = None
    email: Optional[str] = None


class ArtistOut(BaseModel):
    artist_id: int
    name: str
    stage_name: Optional[str]
    created_at: datetime
