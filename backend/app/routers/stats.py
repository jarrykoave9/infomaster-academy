from fastapi import APIRouter, Depends
from sqlalchemy.ext.asyncio import AsyncSession

from ..db import fetch_all, fetch_one, get_session
from ..deps import current_user

router = APIRouter(prefix="/stats", tags=["Statistiques"])
# Toutes les valeurs sont calculées à partir des actions réelles de l'utilisateur.
# Un nouvel utilisateur obtient des zéros / listes vides, jamais des données d'exemple.


@router.get("/overview")
async def overview(session: AsyncSession = Depends(get_session), user: dict = Depends(current_user)):
    row = await fetch_one(
        session,
        """
        select
          (select count(*) from user_progress where user_id = :u and status = 'completed') as lessons_completed,
          (select count(*) from lessons where status = 'published') as lessons_total,
          (select count(*) from quiz_results where user_id = :u) as quizzes_taken,
          (select count(*) from quiz_results where user_id = :u and passed) as quizzes_passed,
          (select coalesce(round(avg(score * 100.0 / total), 1), 0) from quiz_results where user_id = :u) as average_percent,
          (select count(*) from certificates where user_id = :u) as certificates
        """,
        u=user["id"],
    )
    row["points"] = user["points"]
    row["level"] = user["level"]
    row["achievements"] = await fetch_all(
        session, "select code, title, awarded_at from achievements where user_id = :u order by awarded_at", u=user["id"]
    )
    return row


@router.get("/by-course")
async def by_course(session: AsyncSession = Depends(get_session), user: dict = Depends(current_user)):
    """Progression et moyenne de quiz par formation (graphiques circulaire et comparatif)."""
    return await fetch_all(
        session,
        """
        select c.id as course_id, c.title,
               count(distinct l.id) as lessons_total,
               count(distinct l.id) filter (where p.status = 'completed') as lessons_done,
               (select coalesce(round(avg(r.score * 100.0 / r.total), 1), 0)
                  from quiz_results r join quizzes q on q.id = r.quiz_id
                  join lessons l2 on l2.id = q.lesson_id join modules m2 on m2.id = l2.module_id
                 where r.user_id = :u and m2.course_id = c.id) as average_percent
          from courses c
          left join modules m on m.course_id = c.id
          left join lessons l on l.module_id = m.id and l.status = 'published'
          left join user_progress p on p.lesson_id = l.id and p.user_id = :u
         where c.status = 'published'
         group by c.id, c.title, c.position order by c.position
        """,
        u=user["id"],
    )


@router.get("/results-curve")
async def results_curve(session: AsyncSession = Depends(get_session), user: dict = Depends(current_user)):
    """Courbe chronologique des résultats aux quiz et examens."""
    return await fetch_all(
        session,
        """select created_at, round(score * 100.0 / total, 1) as percent
             from quiz_results where user_id = :u order by created_at limit 200""",
        u=user["id"],
    )
