import uuid

from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.ext.asyncio import AsyncSession

from ..db import fetch_all, fetch_one, get_session
from ..deps import current_user

router = APIRouter(tags=["Cours"])


@router.get("/courses")
async def list_courses(
    q: str | None = None,
    level: str | None = None,
    session: AsyncSession = Depends(get_session),
    user: dict = Depends(current_user),
):
    """Formations publiées, avec progression de l'utilisateur. Recherche par titre (paramétrée)."""
    if level not in (None, "beginner", "intermediate", "advanced"):
        raise HTTPException(422, "Niveau invalide")
    return await fetch_all(
        session,
        """
        select c.id, c.slug, c.title, c.description, c.level, c.position,
               (select count(*) from lessons l join modules m on m.id = l.module_id
                 where m.course_id = c.id and l.status = 'published') as lessons_total,
               (select count(*) from user_progress p
                  join lessons l on l.id = p.lesson_id join modules m on m.id = l.module_id
                 where m.course_id = c.id and p.user_id = :uid and p.status = 'completed') as lessons_done,
               exists(select 1 from favorites f where f.course_id = c.id and f.user_id = :uid) as is_favorite
          from courses c
         where c.status = 'published'
           and (cast(:q as text) is null or c.title ilike '%' || cast(:q as text) || '%')
           and (cast(:level as text) is null or c.level::text = cast(:level as text))
         order by c.position
        """,
        uid=user["id"], q=q, level=level,
    )


@router.get("/courses/{course_id}")
async def get_course(
    course_id: uuid.UUID,
    session: AsyncSession = Depends(get_session),
    user: dict = Depends(current_user),
):
    course = await fetch_one(
        session,
        "select id, slug, title, description, level from courses where id = :id and status = 'published'",
        id=course_id,
    )
    if not course:
        raise HTTPException(404, "Formation introuvable")
    modules = await fetch_all(
        session, "select id, title, position from modules where course_id = :id order by position", id=course_id
    )
    lessons = await fetch_all(
        session,
        """
        select l.id, l.module_id, l.title, l.position, l.estimated_minutes,
               coalesce(p.status::text, 'not_started') as status
          from lessons l
          join modules m on m.id = l.module_id
          left join user_progress p on p.lesson_id = l.id and p.user_id = :uid
         where m.course_id = :id and l.status = 'published'
         order by m.position, l.position
        """,
        id=course_id, uid=user["id"],
    )
    for m in modules:
        m["lessons"] = [l for l in lessons if l["module_id"] == m["id"]]
    course["modules"] = modules
    return course


@router.get("/modules/{module_id}/lessons")
async def module_lessons(
    module_id: uuid.UUID,
    session: AsyncSession = Depends(get_session),
    _: dict = Depends(current_user),
):
    return await fetch_all(
        session,
        """select id, title, position, estimated_minutes from lessons
            where module_id = :id and status = 'published' order by position""",
        id=module_id,
    )


@router.get("/lessons/{lesson_id}")
async def get_lesson(
    lesson_id: uuid.UUID,
    session: AsyncSession = Depends(get_session),
    user: dict = Depends(current_user),
):
    lesson = await fetch_one(
        session,
        """select id, module_id, title, content_md, diagram_mermaid, estimated_minutes
             from lessons where id = :id and status = 'published'""",
        id=lesson_id,
    )
    if not lesson:
        raise HTTPException(404, "Chapitre introuvable")
    lesson["exercises"] = await fetch_all(
        session,
        "select id, title, statement_md, position from exercises where lesson_id = :id order by position",
        id=lesson_id,
    )
    lesson["quiz_id"] = (
        await fetch_one(session, "select id from quizzes where lesson_id = :id limit 1", id=lesson_id) or {}
    ).get("id")
    progress = await fetch_one(
        session,
        "select status, scroll_offset from user_progress where user_id = :u and lesson_id = :l",
        u=user["id"], l=lesson_id,
    )
    lesson["progress"] = progress or {"status": "not_started", "scroll_offset": 0}
    return lesson


@router.get("/exercises/{exercise_id}/solution")
async def exercise_solution(
    exercise_id: uuid.UUID,
    session: AsyncSession = Depends(get_session),
    _: dict = Depends(current_user),
):
    row = await fetch_one(
        session, "select solution_md from exercises where id = :id", id=exercise_id
    )
    if not row:
        raise HTTPException(404, "Exercice introuvable")
    return row
