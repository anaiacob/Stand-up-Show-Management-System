from dataclasses import dataclass
from datetime import datetime

@dataclass
class Artist:
    artist_id: int | None
    name: str
    stage_name: str | None
    bio: str | None
    photo_url: str | None
    email: str | None
    phone: str | None
    website: str | None
    social_links: str | None
    created_at: datetime | None = None
    updated_at: datetime | None = None
