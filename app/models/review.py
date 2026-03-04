from dataclasses import dataclass
from datetime import datetime

@dataclass
class ReviewFeedback:
    review_id: int | None
    show_id: int
    customer_id: int
    rating: int
    comment: str | None
    submitted_at: datetime | None = None
    visible: bool = True
