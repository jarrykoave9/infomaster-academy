import uuid

import jwt
from fastapi import Depends, HTTPException, status
from fastapi.security import HTTPAuthorizationCredentials, HTTPBearer
from sqlalchemy.ext.asyncio import AsyncSession

from .config import get_settings
from .db import fetch_one, get_session

bearer = HTTPBearer(auto_error=False)


_jwks_client: jwt.PyJWKClient | None = None


def _signing_key(token: str) -> tuple[object, str]:
    """Clé de vérification : secret partagé (HS256, anciens projets Supabase)
    ou clé publique JWKS (ES256/RS256, nouveaux projets Supabase)."""
    global _jwks_client
    alg = jwt.get_unverified_header(token).get("alg")
    if alg == "HS256":
        secret = get_settings().supabase_jwt_secret
        if not secret:
            raise jwt.InvalidTokenError("SUPABASE_JWT_SECRET manquant")
        return secret, alg
    if alg in ("ES256", "RS256"):
        if _jwks_client is None:
            _jwks_client = jwt.PyJWKClient(
                f"{get_settings().supabase_url}/auth/v1/.well-known/jwks.json", cache_keys=True
            )
        return _jwks_client.get_signing_key_from_jwt(token).key, alg
    raise jwt.InvalidAlgorithmError("Algorithme non accepté")


def decode_token(token: str) -> dict:
    """Vérifie signature, expiration et audience du JWT émis par Supabase Auth."""
    try:
        key, alg = _signing_key(token)
        return jwt.decode(
            token,
            key,
            algorithms=[alg],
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
