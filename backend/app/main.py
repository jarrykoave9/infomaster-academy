import logging

from fastapi import FastAPI, Request
from fastapi.middleware.cors import CORSMiddleware
from fastapi.responses import JSONResponse
from slowapi import _rate_limit_exceeded_handler
from slowapi.errors import RateLimitExceeded
from slowapi.middleware import SlowAPIMiddleware

from .config import get_settings
from .limiter import limiter
from .routers import ai, auth, courses, favorites, progress, quizzes, stats

settings = get_settings()
logging.basicConfig(level=settings.log_level, format="%(asctime)s %(levelname)s %(name)s %(message)s")
log = logging.getLogger("infomaster")

app = FastAPI(
    title="InfoMaster Academy API",
    version="1.0.0",
    description="API REST de la plateforme d'apprentissage de l'informatique.",
)
app.state.limiter = limiter
app.add_exception_handler(RateLimitExceeded, _rate_limit_exceeded_handler)
app.add_middleware(SlowAPIMiddleware)
app.add_middleware(
    CORSMiddleware,
    allow_origins=settings.cors_list,
    allow_methods=["GET", "POST", "PUT", "DELETE"],
    allow_headers=["Authorization", "Content-Type"],
)


@app.exception_handler(Exception)
async def unhandled(request: Request, exc: Exception):
    # Journalise le détail côté serveur, ne renvoie jamais la trace au client
    log.exception("Erreur non gérée sur %s %s", request.method, request.url.path)
    # Type + début du message seulement (jamais la trace complète) pour aider au diagnostic
    hint = f"{type(exc).__name__}: {str(exc)[:160]}".replace("\n", " ")
    return JSONResponse(status_code=500, content={"detail": f"Erreur interne du serveur ({hint})"})


API = "/api/v1"
for module in (auth, courses, progress, quizzes, favorites, stats, ai):
    app.include_router(module.router, prefix=API)


@app.on_event("startup")
async def load_content() -> None:
    """Charge/met à jour le contenu pédagogique en arrière-plan (désactivable : AUTO_SEED=false)."""
    import asyncio
    import os

    if os.getenv("AUTO_SEED", "true").lower() not in ("1", "true", "yes"):
        return

    async def job() -> None:
        from .db import engine
        from .seed import run_seed

        try:
            await run_seed(engine)
        except Exception:  # noqa: BLE001
            log.exception("Chargement du contenu échoué")

    asyncio.create_task(job())


@app.get("/health", tags=["Santé"])
async def health():
    return {"status": "ok"}

