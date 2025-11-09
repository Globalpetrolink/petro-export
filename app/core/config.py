from pydantic_settings import BaseSettings
from pydantic import Field

class Settings(BaseSettings):
    APP_NAME: str = "Petro Export API"
    DEBUG: bool = True
    # DATABASE_URL باید در فایل .env قرار گیرد یا در محیط (env var) ست شود
    DATABASE_URL: str = Field("sqlite:///./test.db", env="DATABASE_URL")

    class Config:
        env_file = ".env"
        env_file_encoding = "utf-8"

settings = Settings()
