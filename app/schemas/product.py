from pydantic import BaseModel

class ProductBase(BaseModel):
    name: str
    description: str | None = None
    price: float

class ProductCreate(ProductBase):
    pass

class ProductOut(ProductBase):
    id: str

    class Config:
        from_attributes = True  # پشتیبانی پایدانتیک 2
