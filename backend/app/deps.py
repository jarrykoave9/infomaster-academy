import uuid

import jwt
from fastapi import Depends, HTTPException, status
from fastapi.security import HTTPAuthorizationCredentials, HTTPBearer
from sqlalchemy.ext.asyncio import AsyncSession

from .config import get_settings
from .db import fetch_one, get_session

bearer = HTTPBearer(auto_error=False)


def decode_token(token: str) -> dict:
    """Vérifie signature, expiration et audience du JWT émis par Supabase Auth."""
    try:
        return jwt.decode(
            token,
            get_settings().supabase_jwt_secret,
            algorithms=["HS256"],
            audience="authenticated",
            options={"require": ["exp", "sub"]},
        )
    except jwt.PyJWTError:
        raise HTTPException(status.HTTP_401_UNAUTHORIZED, "Jeton invalide ou expiré")


async def current_user(
    creds: HTTPAuthorizationCredentials | None = Depends(bearer),
    session: AsyncSession = Depends(get_session),
) -> dict:
    if creds is None:
        raise HTTPException(status.HTTP_401_UNAUTHORIZED, "Authentification requise")
    payload = decode_token(creds.credentials)
    user = await fetch_one(
        session,
        "select id, email, display_name, role, level, points from users where id = :id",
        id=uuid.UUID(payload["sub"]),
    )
    if user is None:
        raise HTTPException(status.HTTP_401_UNAUTHORIZED, "Profil introuvable")
    return user


def require_role(*roles: str):
    async def checker(user: dict = Depends(current_user)) -> dict:
        if user["role"] not in roles:
            raise HTTPException(status.HTTP_403_FORBIDDEN, "Accès refusé")
        return user

    return checker
