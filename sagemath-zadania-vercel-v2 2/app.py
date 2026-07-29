from __future__ import annotations

import asyncio
import json
import secrets
import shutil
import tempfile
import time
from collections import defaultdict, deque
from pathlib import Path
from threading import Lock

from fastapi import FastAPI, HTTPException, Request
from fastapi.responses import FileResponse
from fastapi.staticfiles import StaticFiles
from pydantic import BaseModel, Field, field_validator
from starlette.background import BackgroundTask

BASE_DIR = Path(__file__).resolve().parent
STATIC_DIR = BASE_DIR / "static"
SAGE_DIR = BASE_DIR / "sage"
CATALOG = json.loads((SAGE_DIR / "catalog.json").read_text(encoding="utf-8"))
DOCUMENTS = {item["id"]: item for item in CATALOG["documents"]}

app = FastAPI(
    title="Generator zestawów z Matematyki",
    version="1.0.0",
    docs_url=None,
    redoc_url=None,
)

_RATE_WINDOW_SECONDS = 10 * 60
_RATE_MAX_REQUESTS = 10
_rate_log: dict[str, deque[float]] = defaultdict(deque)
_rate_lock = Lock()


class GenerateRequest(BaseModel):
    document_id: str = Field(min_length=3, max_length=30)
    variants: int = Field(default=1, ge=1, le=20)
    include_answers: bool = True
    show_student_fields: bool = True
    course_name: str = Field(default="Matematyka 1", min_length=1, max_length=100)
    document_title: str | None = Field(default=None, max_length=120)
    teacher_name: str = Field(default="", max_length=100)
    group_name: str = Field(default="", max_length=80)
    seed: int | None = Field(default=None, ge=0, le=2**63 - 1)
    task_ids: list[str] | None = Field(default=None, max_length=20)
    tasks_per_variant: int | None = Field(default=None, ge=1, le=12)

    @field_validator("course_name", "document_title", "teacher_name", "group_name", mode="before")
    @classmethod
    def strip_text(cls, value):
        if value is None:
            return value
        return str(value).strip()


@app.middleware("http")
async def security_headers(request: Request, call_next):
    response = await call_next(request)
    response.headers["X-Content-Type-Options"] = "nosniff"
    response.headers["X-Frame-Options"] = "DENY"
    response.headers["Referrer-Policy"] = "same-origin"
    response.headers["Permissions-Policy"] = "camera=(), microphone=(), geolocation=()"
    response.headers["Content-Security-Policy"] = (
        "default-src 'self'; style-src 'self'; script-src 'self'; "
        "img-src 'self' data:; connect-src 'self'; object-src 'none'; base-uri 'self'; frame-ancestors 'none'"
    )
    return response


def _client_key(request: Request) -> str:
    forwarded = request.headers.get("x-forwarded-for", "")
    if forwarded:
        return forwarded.split(",", 1)[0].strip()
    return request.client.host if request.client else "unknown"


def _check_rate_limit(request: Request) -> None:
    now = time.monotonic()
    key = _client_key(request)
    with _rate_lock:
        q = _rate_log[key]
        while q and now - q[0] > _RATE_WINDOW_SECONDS:
            q.popleft()
        if len(q) >= _RATE_MAX_REQUESTS:
            raise HTTPException(status_code=429, detail="Zbyt wiele generowań. Spróbuj ponownie za kilka minut.")
        q.append(now)


def _safe_filename(text: str) -> str:
    normalized = "".join(ch if ch.isalnum() else "-" for ch in text.lower())
    normalized = "-".join(part for part in normalized.split("-") if part)
    return (normalized[:70] or "zestaw") + ".pdf"


def _remove_temp(path: str) -> None:
    shutil.rmtree(path, ignore_errors=True)


@app.get("/api/health")
async def health():
    return {"status": "ok", "engine": "SageMath + pdfLaTeX"}


@app.get("/api/catalog")
async def get_catalog():
    return CATALOG


@app.post("/api/generate")
async def generate_pdf(payload: GenerateRequest, request: Request):
    _check_rate_limit(request)
    document = DOCUMENTS.get(payload.document_id)
    if not document:
        raise HTTPException(status_code=400, detail="Nieznany zestaw zajęć lub kolokwium.")

    seed = payload.seed if payload.seed is not None else secrets.randbelow(2**63 - 1)
    title = payload.document_title or document["default_title"]

    config: dict = {
        "document": document,
        "variants": payload.variants,
        "include_answers": payload.include_answers,
        "show_student_fields": payload.show_student_fields,
        "course_name": payload.course_name,
        "document_title": title,
        "teacher_name": payload.teacher_name,
        "group_name": payload.group_name,
        "seed": seed,
    }

    if document["kind"] == "homework":
        allowed = [task["id"] for task in document["tasks"]]
        selected = payload.task_ids if payload.task_ids is not None else allowed
        if not selected:
            raise HTTPException(status_code=400, detail="Wybierz co najmniej jedno zadanie.")
        if any(task_id not in allowed for task_id in selected):
            raise HTTPException(status_code=400, detail="Wybrano zadanie spoza danego zestawu.")
        # Zachowujemy kolejność i dopuszczamy powtórzenia występujące w oryginalnym zestawie.
        config["task_ids"] = selected
    else:
        count = payload.tasks_per_variant or document["default_task_count"]
        unique_pool_size = len(set(document["pool"]))
        if count > unique_pool_size:
            raise HTTPException(status_code=400, detail="Liczba zadań przekracza rozmiar puli kolokwium.")
        config["tasks_per_variant"] = count

    temp_dir = Path(tempfile.mkdtemp(prefix="sage-pdf-"))
    config_path = temp_dir / "config.json"
    output_path = temp_dir / "zestaw.pdf"
    config_path.write_text(json.dumps(config, ensure_ascii=False), encoding="utf-8")

    process = await asyncio.create_subprocess_exec(
        "sage",
        str(SAGE_DIR / "generate.sage"),
        str(config_path),
        str(output_path),
        stdout=asyncio.subprocess.PIPE,
        stderr=asyncio.subprocess.PIPE,
        cwd=str(BASE_DIR),
    )
    try:
        stdout, stderr = await asyncio.wait_for(process.communicate(), timeout=240)
    except asyncio.TimeoutError:
        process.kill()
        await process.communicate()
        _remove_temp(str(temp_dir))
        raise HTTPException(status_code=504, detail="Generowanie PDF przekroczyło limit czasu.")

    if process.returncode != 0 or not output_path.exists():
        diagnostics = (stderr or stdout).decode("utf-8", errors="replace")[-4000:]
        _remove_temp(str(temp_dir))
        raise HTTPException(
            status_code=500,
            detail={
                "message": "Nie udało się złożyć PDF. Sprawdź log wdrożenia.",
                "diagnostics": diagnostics,
            },
        )

    return FileResponse(
        path=output_path,
        media_type="application/pdf",
        filename=_safe_filename(title),
        headers={
            "Cache-Control": "no-store",
            "X-Generator-Seed": str(seed),
        },
        background=BackgroundTask(_remove_temp, str(temp_dir)),
    )


app.mount("/", StaticFiles(directory=STATIC_DIR, html=True), name="static")
