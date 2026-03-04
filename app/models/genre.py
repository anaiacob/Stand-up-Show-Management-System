from dataclasses import dataclass

@dataclass
class Genre:
    genre_id: int | None
    name: str
    description: str | None
