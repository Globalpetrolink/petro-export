from fastapi import FastAPI
from app.core.config import settings

from app.routers import users, products  # اضافه کردن Products
from app.routes import auth              # auth قبلاً ساختیم

app = FastAPI(title=settings.APP_NAME)

# ثبت روترها
app.include_router(users.router)
app.include_router(products.router)
app.include_router(auth.router)

@app.get("/")
def root():
    return {"message": f"{settings.APP_NAME} is running ✅"}

