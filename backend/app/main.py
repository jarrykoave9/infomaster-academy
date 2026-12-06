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


@app.get("/health", tags=["Santé"])
async def health():
    return {"status": "ok"}


@app.get("/diag-db", tags=["Santé"], include_in_schema=False)
async def diag_db():
    """TEMPORAIRE : teste la connexion à la base (ne révèle jamais le mot de passe)."""
    from urllib.parse import urlparse
    from sqlalchemy import text
    from .db import engine
    u = urlparse(settings.database_url.replace("+asyncpg", ""))
    pw = u.password or ""
    info = {
        "user": u.username, "host": u.hostname, "port": u.port, "db": u.path,
        "password_length": len(pw),
        "password_only_letters_digits": pw.isalnum(),
    }
    try:
        async with engine.connect() as c:
            n = (await c.execute(text("select count(*) from users"))).scalar()
        return {**info, "ok": True, "users": n}
    except Exception as e:  # noqa: BLE001
        return {**info, "ok": False, "error": f"{type(e).__name__}: {str(e)[:200]}"}
