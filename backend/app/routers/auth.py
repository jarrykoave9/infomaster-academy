import logging

import httpx
from fastapi import APIRouter, Body, Depends, HTTPException, Request, status
from pydantic import BaseModel, EmailStr, Field

from ..config import get_settings
from ..deps import current_user
from ..limiter import limiter

router = APIRouter(prefix="/auth", tags=["Authentification"])


class Credentials(BaseModel):
    email: EmailStr
    password: str = Field(min_length=8, max_length=128)


class Registration(Credentials):
    display_name: str = Field(min_length=2, max_length=60)


def _auth_url(path: str) -> str:
    return f"{get_settings().supabase_url}/auth/v1/{path}"


def _headers() -> dict:
    return {"apikey": get_settings().supabase_anon_key, "Content-Type": "application/json"}


@router.post("/register", status_code=status.HTTP_201_CREATED)
@limiter.limit("10/hour")
async def register(request: Request, body: Registration):
    """Inscription via Supabase Auth (le mot de passe n'est jamais stocké par notre code)."""
    async with httpx.AsyncClient(timeout=15) as client:
        r = await client.post(
            _auth_url("signup"),
            headers=_headers(),
            json={
                "email": body.email,
                "password": body.password,
                "data": {"display_name": body.display_name},
            },
        )
    if r.status_code >= 400:
        try:
            body_err = r.json()
            reason = body_err.get("msg") or body_err.get("error_description") or body_err.get("message") or ""
        except ValueError:
            reason = ""
        logging.getLogger("infomaster").warning("Supabase signup %s: %s", r.status_code, r.text[:300])
        detail = f"Inscription impossible ({r.status_code}) : {reason}".strip(" :")
        raise HTTPException(status.HTTP_400_BAD_REQUEST, detail)
    return {"message": "Compte créé. Vérifiez votre e-mail si la confirmation est activée."}


@router.post("/login")
@limiter.limit("20/hour")
async def login(request: Request, body: Credentials):
    async with httpx.AsyncClient(timeout=15) as client:
        r = await client.post(
            _auth_url("token?grant_type=password"),
            headers=_headers(),
            json={"email": body.email, "password": body.password},
        )
    if r.status_code != 200:
        raise HTTPException(status.HTTP_401_UNAUTHORIZED, "Identifiants incorrects")
    data = r.json()
    return {
        "access_token": data["access_token"],
        "refresh_token": data.get("refresh_token"),
        "expires_in": data.get("expires_in"),
        "token_type": "bearer",
    }


@router.post("/refresh")
@limiter.limit("60/hour")
async def refresh(request: Request, refresh_token: str = Body(..., embed=True, max_length=2048)):
    async with httpx.AsyncClient(timeout=15) as client:
        r = await client.post(
            _auth_url("token?grant_type=refresh_token"),
            headers=_headers(),
            json={"refresh_token": refresh_token},
        )
    if r.status_code != 200:
        raise HTTPException(status.HTTP_401_UNAUTHORIZED, "Session expirée")
    data = r.json()
    return {"access_token": data["access_token"], "refresh_token": data.get("refresh_token")}


@router.get("/me")
async def me(user: dict = Depends(current_user)):
    return user
