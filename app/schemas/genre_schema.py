from pydantic import BaseModel
from typing import Optional

class GenreCreate(BaseModel):
    name: str
    description: Optional[str] = None


class GenreOut(BaseModel):
    genre_id: int
    name: str
