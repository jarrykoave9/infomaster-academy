import uuid

from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.ext.asyncio import AsyncSession

from ..db import execute, fetch_all, fetch_one, get_session
from ..deps import current_user

router = APIRouter(prefix="/favorites", tags=["Favoris"])


@router.get("")
async def list_favorites(session: AsyncSession = Depends(get_session), user: dict = Depends(current_user)):
    return await fetch_all(
        session,
        """select c.id, c.slug, c.title, c.level from favorites f join courses c on c.id = f.course_id
            where f.user_id = :u and c.status = 'published' order by f.created_at desc""",
        u=user["id"],
    )


@router.put("/{course_id}", status_code=204)
async def add_favorite(
    course_id: uuid.UUID, session: AsyncSession = Depends(get_session), user: dict = Depends(current_user)
):
    if not await fetch_one(session, "select 1 as x from courses where id = :c and status = 'published'", c=course_id):
        raise HTTPException(404, "Formation introuvable")
    await execute(
        session,
        "insert into favorites (user_id, course_id) values (:u, :c) on conflict do nothing",
        u=user["id"], c=course_id,
    )
    await session.commit()


@router.delete("/{course_id}", status_code=204)
async def remove_favorite(
    course_id: uuid.UUID, session: AsyncSession = Depends(get_session), user: dict = Depends(current_user)
):
    await execute(session, "delete from favorites where user_id = :u and course_id = :c", u=user["id"], c=course_id)
    await session.commit()
