"""Chargement idempotent du contenu pédagogique (backend/content) dans la base, au démarrage.

Les identifiants existants sont conservés (progression et résultats des apprenants intacts) :
formations repérées par `slug`, modules et chapitres par leur position.
"""
import json
import logging

from sqlalchemy import text
from sqlalchemy.ext.asyncio import AsyncEngine

from .content_loader import all_course_folders, load_course

log = logging.getLogger("infomaster.seed")


async def _seed_course(conn, course: dict, stats: dict) -> None:
    n_lessons = sum(len(m["lessons"]) for m in course["modules"])
    if n_lessons == 0:
        return  # formation pas encore rédigée : reste invisible
    if True:
        if True:
            row = await conn.execute(
                text(
                    """insert into courses (slug, title, description, level, position, status)
                       values (:slug, :title, :description, cast(:level as course_level), :position, 'published')
                       on conflict (slug) do update set title = excluded.title, description = excluded.description,
                         level = excluded.level, position = excluded.position, status = 'published'
                       returning id"""
                ),
                {k: course[k] for k in ("slug", "title", "description", "level", "position")},
            )
            course_id = row.scalar_one()
            stats["courses"] += 1
            for m_pos, module in enumerate(course["modules"], 1):
                mid = (
                    await conn.execute(
                        text(
                            """insert into modules (course_id, title, position) values (:c, :t, :p)
                               on conflict (course_id, position) do update set title = excluded.title returning id"""
                        ),
                        {"c": course_id, "t": module["title"], "p": m_pos},
                    )
                ).scalar_one()
                for l_pos, ch in enumerate(module["lessons"], 1):
                    lid = (
                        await conn.execute(
                            text(
                                """insert into lessons (module_id, title, content_md, diagram_mermaid, estimated_minutes, position, status)
                                   values (:m, :t, :md, :d, :min, :p, 'published')
                                   on conflict (module_id, position) do update set title = excluded.title,
                                     content_md = excluded.content_md, diagram_mermaid = excluded.diagram_mermaid,
                                     estimated_minutes = excluded.estimated_minutes, status = 'published'
                                   returning id"""
                            ),
                            {"m": mid, "t": ch.title, "md": ch.body, "d": ch.diagram, "min": ch.minutes, "p": l_pos},
                        )
                    ).scalar_one()
                    await conn.execute(text("delete from exercises where lesson_id = :l"), {"l": lid})
                    for e_pos, ex in enumerate(ch.exercises, 1):
                        await conn.execute(
                            text(
                                """insert into exercises (lesson_id, title, statement_md, solution_md, position)
                                   values (:l, :t, :s, :sol, :p)"""
                            ),
                            {"l": lid, "t": ex.title, "s": ex.statement, "sol": ex.solution, "p": e_pos},
                        )
                    qid = (
                        await conn.execute(
                            text("select id from quizzes where lesson_id = :l and not is_final_exam limit 1"), {"l": lid}
                        )
                    ).scalar()
                    title = f"Quiz — {ch.title}"
                    if qid is None:
                        qid = (
                            await conn.execute(
                                text("insert into quizzes (lesson_id, title, pass_percent) values (:l, :t, 60) returning id"),
                                {"l": lid, "t": title},
                            )
                        ).scalar_one()
                    else:
                        await conn.execute(text("update quizzes set title = :t where id = :q"), {"t": title, "q": qid})
                        await conn.execute(text("delete from quiz_questions where quiz_id = :q"), {"q": qid})
                    for q_pos, q in enumerate(ch.questions, 1):
                        await conn.execute(
                            text(
                                """insert into quiz_questions (quiz_id, prompt, options, correct_index, explanation, position)
                                   values (:q, :p, cast(:o as jsonb), :c, :e, :pos)"""
                            ),
                            {"q": qid, "p": q.prompt, "o": json.dumps(q.options, ensure_ascii=False),
                             "c": q.correct, "e": q.explanation, "pos": q_pos},
                        )
                    stats["lessons"] += 1


async def run_seed(engine: AsyncEngine) -> dict:
    """Une transaction par formation : une formation défectueuse n'empêche pas les autres."""
    stats = {"courses": 0, "lessons": 0}
    for folder in all_course_folders():
        try:
            course = load_course(folder)
            async with engine.begin() as conn:
                await _seed_course(conn, course, stats)
        except Exception:  # noqa: BLE001
            log.exception("Formation ignorée : %s", folder.name)
    log.info("Contenu chargé : %s", stats)
    return stats
