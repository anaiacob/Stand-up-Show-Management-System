from pydantic import BaseModel, EmailStr
from typing import Optional
from datetime import datetime

class CustomerCreate(BaseModel):
    first_name: str
    last_name: str
    email: EmailStr
    phone: Optional[str] = None
    password: str


class CustomerUpdate(BaseModel):
    first_name: str
    last_name: str
    phone: Optional[str] = None


class CustomerOut(BaseModel):
    customer_id: int
    first_name: str
    last_name: str
    email: EmailStr
    phone: Optional[str]
    created_at: datetime

    class Config:
        orm_mode = True
