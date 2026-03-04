from pydantic import BaseModel
from typing import Optional
from datetime import datetime

class StaffCreate(BaseModel):
    name: str
    email: str
    role: str
    password: str


class StaffOut(BaseModel):
    staff_id: int
    name: str
    email: str
    role: str
    active: bool
    created_at: datetime
