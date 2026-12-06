import json
import uuid

from fastapi import APIRouter, Depends, HTTPException
from pydantic import BaseModel, Field
from sqlalchemy.ext.asyncio import AsyncSession

from ..db import execute, fetch_all, fetch_one, get_session
from ..deps import current_user
from ..services import POINTS_QUIZ_PASSED, add_points, grant

router = APIRouter(tags=["Quiz et examens"])


class Submission(BaseModel):
    # une réponse (index de l'option choisie) par question, dans l'ordre renvoyé par GET
    answers: list[int] = Field(max_length=200)


@router.get("/quizzes/{quiz_id}")
async def get_quiz(
    quiz_id: uuid.UUID,
    session: AsyncSession = Depends(get_session),
    _: dict = Depends(current_user),
):
    """Questions SANS les bonnes réponses (corrigées côté serveur uniquement)."""
    quiz = await fetch_one(
        session, "select id, title, pass_percent, is_final_exam from quizzes where id = :id", id=quiz_id
    )
    if not quiz:
        raise HTTPException(404, "Quiz introuvable")
    quiz["questions"] = await fetch_all(
        session,
        "select id, prompt, options from quiz_questions where quiz_id = :id order by position",
        id=quiz_id,
    )
    return quiz


@router.post("/quizzes/{quiz_id}/submit")
async def submit_quiz(
    quiz_id: uuid.UUID,
    body: Submission,
    session: AsyncSession = Depends(get_session),
    user: dict = Depends(current_user),
):
    quiz = await fetch_one(session, "select id, pass_percent from quizzes where id = :id", id=quiz_id)
    if not quiz:
        raise HTTPException(404, "Quiz introuvable")
    questions = await fetch_all(
        session,
        """select id, prompt, options, correct_index, explanation
             from quiz_questions where quiz_id = :id order by position""",
        id=quiz_id,
    )
    if len(body.answers) != len(questions):
        raise HTTPException(422, "Nombre de réponses incorrect")

    corrections, score = [], 0
    for q, answer in zip(questions, body.answers):
        ok = answer == q["correct_index"]
        score += ok
        corrections.append(
            {
                "question_id": q["id"],
                "prompt": q["prompt"],
                "your_answer": answer,
                "correct_index": q["correct_index"],
                "is_correct": ok,
                "explanation": q["explanation"],
            }
        )

    total = len(questions)
    passed = total > 0 and score * 100 >= quiz["pass_percent"] * total

    already_passed = await fetch_one(
        session,
        "select 1 as x from quiz_results where user_id = :u and quiz_id = :q and passed limit 1",
        u=user["id"], q=quiz_id,
    )
    await execute(
        session,
        """insert into quiz_results (user_id, quiz_id, score, total, passed, answers)
           values (:u, :q, :s, :t, :p, cast(:a as jsonb))""",
        u=user["id"], q=quiz_id, s=score, t=total, p=passed, a=json.dumps(body.answers),
    )
    if passed and not already_passed:
        await add_points(session, user["id"], POINTS_QUIZ_PASSED)
        await grant(session, user["id"], "first_quiz_passed", "Premier quiz réussi")
    await session.commit()

    return {"score": score, "total": total, "passed": passed, "pass_percent": quiz["pass_percent"],
            "corrections": corrections}


@router.get("/my-results")
async def my_results(session: AsyncSession = Depends(get_session), user: dict = Depends(current_user)):
    return await fetch_all(
        session,
        """select r.id, r.quiz_id, q.title, r.score, r.total, r.passed, r.created_at
             from quiz_results r join quizzes q on q.id = r.quiz_id
            where r.user_id = :u order by r.created_at desc limit 100""",
        u=user["id"],
    )
