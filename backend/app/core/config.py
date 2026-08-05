from functools import lru_cache
from pydantic_settings import BaseSettings

class Settings(BaseSettings):
    app_name: str = "FitDNA AI Coach"
    database_url: str = "postgresql+psycopg://fitdna:fitdna@localhost:5432/fitdna"
    openai_api_key: str | None = None
    default_language: str = "en"

@lru_cache
def get_settings() -> Settings:
    return Settings()
