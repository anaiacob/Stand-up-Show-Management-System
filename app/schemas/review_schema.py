from pydantic import BaseModel
from typing import Optional
from datetime import datetime

class ReviewCreate(BaseModel):
    show_id: int
    customer_id: int
    rating: int
    comment: Optional[str] = None


class ReviewVisibilityUpdate(BaseModel):
    visible: bool


class ReviewOut(BaseModel):
    review_id: int
    show_id: int
    customer_id: int
    rating: int
    comment: Optional[str]
    submitted_at: datetime
    visible: bool
