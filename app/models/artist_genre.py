from dataclasses import dataclass
from datetime import datetime

@dataclass
class ArtistGenre:
    artist_id: int
    genre_id: int
    added_at: datetime | None = None
