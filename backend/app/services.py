"""Points, niveaux, succès et certificats — logique métier partagée."""
from sqlalchemy.ext.asyncio import AsyncSession

from .db import execute, fetch_one

POINTS_LESSON = 10
POINTS_QUIZ_PASSED = 20

# Seuils de niveau (documentés dans le README)
LEVEL_THRESHOLDS = [(800, "advanced"), (200, "intermediate"), (0, "beginner")]


def level_for(points: int) -> str:
    for threshold, level in LEVEL_THRESHOLDS:
        if points >= threshold:
            return level
    return "beginner"


async def add_points(session: AsyncSession, user_id, amount: int) -> None:
    row = await fetch_one(
        session, "update users set points = points + :a where id = :u returning points", a=amount, u=user_id
    )
    if row:
        await execute(session, "update users set level = :lvl where id = :u", lvl=level_for(row["points"]), u=user_id)


async def grant(session: AsyncSession, user_id, code: str, title: str) -> None:
    await execute(
        session,
        "insert into achievements (user_id, code, title) values (:u, :c, :t) on conflict do nothing",
        u=user_id, c=code, t=title,
    )


async def check_course_completion(session: AsyncSession, user_id, lesson_id) -> None:
    """Délivre un certificat quand tous les chapitres publiés d'une formation sont terminés."""
    row = await fetch_one(
        session,
        """
        select m.course_id,
               count(*) filter (where l2.status = 'published') as total,
               count(*) filter (where l2.status = 'published' and p.status = 'completed') as done
          from lessons l
          join modules m on m.id = l.module_id
          join modules m2 on m2.course_id = m.course_id
          join lessons l2 on l2.module_id = m2.id
          left join user_progress p on p.lesson_id = l2.id and p.user_id = :u
         where l.id = :l
         group by m.course_id
        """,
        u=user_id, l=lesson_id,
    )
    if row and row["total"] > 0 and row["done"] == row["total"]:
        await execute(
            session,
            "insert into certificates (user_id, course_id) values (:u, :c) on conflict do nothing",
            u=user_id, c=row["course_id"],
        )
        await grant(session, user_id, f"course:{row['course_id']}", "Formation terminée")
