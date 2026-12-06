from functools import lru_cache

from pydantic import field_validator
from pydantic_settings import BaseSettings, SettingsConfigDict


class Settings(BaseSettings):
    """Toute la configuration vient de l'environnement (.env). Aucun secret dans le code."""

    model_config = SettingsConfigDict(env_file=".env", extra="ignore")

    database_url: str                      # postgresql+asyncpg://user:pass@host:5432/db
    supabase_url: str                      # https://xxxx.supabase.co
    supabase_anon_key: str
    supabase_jwt_secret: str = ""          # inutile si le projet utilise les clés JWKS
    openai_api_key: str = ""
    openai_model: str = "gpt-4o-mini"
    cors_origins: str = "http://localhost:3000"   # liste séparée par des virgules
    ai_rate_limit: str = "20/hour"
    default_rate_limit: str = "120/minute"
    log_level: str = "INFO"

    @field_validator("supabase_url")
    @classmethod
    def _clean_supabase_url(cls, v: str) -> str:
        # Garde seulement https://xxxx.supabase.co (retire espaces, "/" final, /rest/v1, /auth/v1...)
        v = v.strip().strip('"').strip("'")
        from urllib.parse import urlparse
        u = urlparse(v if "://" in v else "https://" + v)
        return f"{u.scheme}://{u.netloc}"

    @field_validator("database_url")
    @classmethod
    def _asyncpg_driver(cls, v: str) -> str:
        # Retire espaces, retours à la ligne et guillemets collés par erreur
        v = "".join(v.split()).strip('"').strip("'")
        # Accepte l'URL copiée telle quelle depuis Supabase (postgresql://...)
        for prefix in ("postgresql://", "postgres://"):
            if v.startswith(prefix):
                return "postgresql+asyncpg://" + v[len(prefix):]
        return v

    @property
    def cors_list(self) -> list[str]:
        return [o.strip() for o in self.cors_origins.split(",") if o.strip()]


@lru_cache
def get_settings() -> Settings:
    return Settings()
