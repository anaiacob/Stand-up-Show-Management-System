from pydantic import BaseModel, EmailStr
from datetime import datetime

class UserOut(BaseModel):
    user_id: int
    customer_id: int
    email: EmailStr
    role: str
    created_at: datetime
