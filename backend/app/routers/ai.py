import json
import uuid

from fastapi import APIRouter, Depends, HTTPException, Request
from openai import AsyncOpenAI
from pydantic import BaseModel, Field
from sqlalchemy.ext.asyncio import AsyncSession

from ..config import get_settings
from ..db import execute, fetch_all, fetch_one, get_session
from ..deps import current_user
from ..limiter import limiter

router = APIRouter(prefix="/ai", tags=["Assistant IA — Mon professeur informatique"])

SYSTEM_PROMPT = """Tu es « Mon professeur informatique », le professeur d'InfoMaster Academy.
- Réponds dans la langue de l'apprenant (français par défaut), avec des mots simples.
- Si l'apprenant ne comprend pas, explique plus lentement, étape par étape, avec un exemple de la vie quotidienne.
- Adapte-toi à son niveau : {level}.
- Corrige avec bienveillance : explique d'abord ce qui est juste, puis l'erreur, puis la bonne méthode.
- Cybersécurité : enseigne uniquement la défense, la prévention et l'éthique. Refuse d'aider à attaquer
  des systèmes réels, voler des identifiants ou contourner des protections ; propose une alternative
  éducative (environnement simulé, bonnes pratiques).
- Si tu ne sais pas, dis-le. N'invente pas de faits."""

_client: AsyncOpenAI | None = None


def client() -> AsyncOpenAI:
    global _client
    settings = get_settings()
    if not settings.openai_api_key:
        raise HTTPException(503, "Assistant IA non configuré")
    if _client is None:
        _client = AsyncOpenAI(api_key=settings.openai_api_key)
    return _client


async def ask(messages: list[dict], json_mode: bool = False) -> str:
    kwargs = {"response_format": {"type": "json_object"}} if json_mode else {}
    try:
        res = await client().chat.completions.create(
            model=get_settings().openai_model, messages=messages, temperature=0.4, max_tokens=1200, **kwargs
        )
    except HTTPException:
        raise
    except Exception:
        raise HTTPException(502, "L'assistant est momentanément indisponible")
    return res.choices[0].message.content or ""


class ChatIn(BaseModel):
    message: str = Field(min_length=1, max_length=2000)
    lesson_id: uuid.UUID | None = None


class QuizIn(BaseModel):
    topic: str = Field(min_length=2, max_length=200)
    count: int = Field(5, ge=1, le=10)


class CorrectIn(BaseModel):
    exercise_id: uuid.UUID
    answer: str = Field(min_length=1, max_length=4000)


@router.post("/chat")
@limiter.limit(get_settings().ai_rate_limit)
async def chat(
    request: Request,
    body: ChatIn,
    session: AsyncSession = Depends(get_session),
    user: dict = Depends(current_user),
):
    context = ""
    if body.lesson_id:
        lesson = await fetch_one(
            session, "select title, content_md from lessons where id = :l and status = 'published'", l=body.lesson_id
        )
        if lesson:
            context = f"\nChapitre en cours : « {lesson['title']} ».\nExtrait :\n{lesson['content_md'][:3000]}"

    history = await fetch_all(
        session,
        "select role, content from ai_conversations where user_id = :u order by created_at desc limit 10",
        u=user["id"],
    )
    history.reverse()
    messages = [{"role": "system", "content": SYSTEM_PROMPT.format(level=user["level"]) + context}]
    messages += history + [{"role": "user", "content": body.message}]

    reply = await ask(messages)
    for role, content in (("user", body.message), ("assistant", reply)):
        await execute(
            session,
            "insert into ai_conversations (user_id, lesson_id, role, content) values (:u, :l, :r, :c)",
            u=user["id"], l=body.lesson_id, r=role, c=content[:8000],
        )
    await session.commit()
    return {"reply": reply}


@router.get("/history")
async def history(session: AsyncSession = Depends(get_session), user: dict = Depends(current_user)):
    rows = await fetch_all(
        session,
        "select role, content, created_at from ai_conversations where user_id = :u order by created_at desc limit 50",
        u=user["id"],
    )
    return list(reversed(rows))


@router.post("/quiz")
@limiter.limit(get_settings().ai_rate_limit)
async def generate_quiz(request: Request, body: QuizIn, user: dict = Depends(current_user)):
    """Quiz d'entraînement généré à la demande (non enregistré, ne donne pas de points)."""
    prompt = (
        f"Crée {body.count} questions à choix multiple (4 options) sur : {body.topic}. "
        f"Niveau : {user['level']}. Réponds en JSON : "
        '{"questions":[{"prompt":str,"options":[str],"correct_index":int,"explanation":str}]}'
    )
    raw = await ask(
        [{"role": "system", "content": SYSTEM_PROMPT.format(level=user["level"])}, {"role": "user", "content": prompt}],
        json_mode=True,
    )
    try:
        questions = json.loads(raw)["questions"]
    except (ValueError, KeyError, TypeError):
        raise HTTPException(502, "Le quiz généré est invalide, réessayez")
    return {"practice": True, "questions": questions}


@router.post("/correct")
@limiter.limit(get_settings().ai_rate_limit)
async def correct(
    request: Request,
    body: CorrectIn,
    session: AsyncSession = Depends(get_session),
    user: dict = Depends(current_user),
):
    ex = await fetch_one(
        session, "select statement_md, solution_md from exercises where id = :id", id=body.exercise_id
    )
    if not ex:
        raise HTTPException(404, "Exercice introuvable")
    prompt = (
        f"Énoncé :\n{ex['statement_md']}\n\nCorrection de référence :\n{ex['solution_md']}\n\n"
        f"Réponse de l'apprenant :\n{body.answer}\n\n"
        "Corrige en détail : ce qui est juste, les erreurs expliquées, puis la bonne méthode."
    )
    reply = await ask(
        [{"role": "system", "content": SYSTEM_PROMPT.format(level=user["level"])}, {"role": "user", "content": prompt}]
    )
    return {"feedback": reply}
