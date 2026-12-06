import uuid

from fastapi import APIRouter, Depends, HTTPException
from pydantic import BaseModel, Field
from sqlalchemy.ext.asyncio import AsyncSession

from ..db import execute, fetch_all, fetch_one, get_session
from ..deps import current_user
from ..services import POINTS_LESSON, add_points, check_course_completion, grant

router = APIRouter(prefix="/progress", tags=["Progression"])


class ProgressUpdate(BaseModel):
    scroll_offset: int = Field(0, ge=0, le=10_000_000)
    completed: bool = False


@router.put("/lessons/{lesson_id}")
async def update_progress(
    lesson_id: uuid.UUID,
    body: ProgressUpdate,
    session: AsyncSession = Depends(get_session),
    user: dict = Depends(current_user),
):
    """Enregistre la position de lecture (reprise exacte) et, si demandé, la fin du chapitre."""
    if not await fetch_one(session, "select 1 as x from lessons where id = :l and status = 'published'", l=lesson_id):
        raise HTTPException(404, "Chapitre introuvable")

    before = await fetch_one(
        session, "select status from user_progress where user_id = :u and lesson_id = :l", u=user["id"], l=lesson_id
    )
    already_done = bool(before and before["status"] == "completed")

    await execute(
        session,
        """
        insert into user_progress (user_id, lesson_id, status, scroll_offset, completed_at, updated_at)
        values (:u, :l, case when :c then 'completed'::progress_status else 'in_progress'::progress_status end,
                :o, case when :c then now() end, now())
        on conflict (user_id, lesson_id) do update set
            scroll_offset = excluded.scroll_offset,
            status = case when user_progress.status = 'completed' or :c
                          then 'completed'::progress_status else 'in_progress'::progress_status end,
            completed_at = coalesce(user_progress.completed_at, excluded.completed_at),
            updated_at = now()
        """,
        u=user["id"], l=lesson_id, c=body.completed, o=body.scroll_offset,
    )

    if body.completed and not already_done:
        await add_points(session, user["id"], POINTS_LESSON)
        await grant(session, user["id"], "first_lesson", "Premier chapitre terminé")
        await check_course_completion(session, user["id"], lesson_id)

    await session.commit()
    return {"status": "completed" if (body.completed or already_done) else "in_progress"}


@router.get("/resume")
async def resume(session: AsyncSession = Depends(get_session), user: dict = Depends(current_user)):
    """Derniers chapitres consultés (écran d'accueil) — vide si l'utilisateur n'a rien commencé."""
    return await fetch_all(
        session,
        """
        select l.id as lesson_id, l.title, c.id as course_id, c.title as course_title,
               p.status, p.scroll_offset, p.updated_at
          from user_progress p
          join lessons l on l.id = p.lesson_id
          join modules m on m.id = l.module_id
          join courses c on c.id = m.course_id
         where p.user_id = :u
         order by p.updated_at desc limit 5
        """,
        u=user["id"],
    )


@router.get("")
async def my_progress(session: AsyncSession = Depends(get_session), user: dict = Depends(current_user)):
    return await fetch_all(
        session,
        "select lesson_id, status, scroll_offset, completed_at from user_progress where user_id = :u",
        u=user["id"],
    )
