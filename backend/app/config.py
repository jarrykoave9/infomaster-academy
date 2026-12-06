from functools import lru_cache

from pydantic_settings import BaseSettings, SettingsConfigDict


class Settings(BaseSettings):
    """Toute la configuration vient de l'environnement (.env). Aucun secret dans le code."""

    model_config = SettingsConfigDict(env_file=".env", extra="ignore")

    database_url: str                      # postgresql+asyncpg://user:pass@host:5432/db
    supabase_url: str                      # https://xxxx.supabase.co
    supabase_anon_key: str
    supabase_jwt_secret: str
    openai_api_key: str = ""
    openai_model: str = "gpt-4o-mini"
    cors_origins: str = "http://localhost:3000"   # liste séparée par des virgules
    ai_rate_limit: str = "20/hour"
    default_rate_limit: str = "120/minute"
    log_level: str = "INFO"

    @property
    def cors_list(self) -> list[str]:
        return [o.strip() for o in self.cors_origins.split(",") if o.strip()]


@lru_cache
def get_settings() -> Settings:
    return Settings()
