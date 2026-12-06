from typing import Any, AsyncIterator

from sqlalchemy import text
from sqlalchemy.ext.asyncio import AsyncSession, async_sessionmaker, create_async_engine

from .config import get_settings

engine = create_async_engine(
    get_settings().database_url,
    pool_pre_ping=True,
    # nécessaire derrière le pooler Supabase (pgbouncer)
    connect_args={"statement_cache_size": 0},
)
SessionLocal = async_sessionmaker(engine, expire_on_commit=False)


async def get_session() -> AsyncIterator[AsyncSession]:
    async with SessionLocal() as session:
        yield session


async def fetch_all(session: AsyncSession, sql: str, **params: Any) -> list[dict]:
    """Requête paramétrée (jamais de concaténation de texte utilisateur dans le SQL)."""
    result = await session.execute(text(sql), params)
    return [dict(r) for r in result.mappings().all()]


async def fetch_one(session: AsyncSession, sql: str, **params: Any) -> dict | None:
    rows = await fetch_all(session, sql, **params)
    return rows[0] if rows else None


async def execute(session: AsyncSession, sql: str, **params: Any) -> None:
    await session.execute(text(sql), params)
