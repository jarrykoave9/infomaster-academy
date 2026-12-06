"""Lecture et validation des chapitres (backend/content/<formation>/NN-nom.md).

Format d'un chapitre : voir backend/content/SPEC.md. Aucune dépendance externe.
"""
from __future__ import annotations

import re
from dataclasses import dataclass, field
from pathlib import Path

CONTENT_DIR = Path(__file__).resolve().parent.parent / "content"

STEP_TITLES = [
    "Présentation de la notion",
    "Définition simple",
    "Explication approfondie",
    "Pourquoi cette notion est-elle importante ?",
    "Exemple concret de la vie quotidienne",
    "Schéma",
    "Exemple pratique",
    "Exercice d'application",
    "Quiz de compréhension",
    "Correction expliquée",
    "Résumé",
    "Évaluation finale",
]
LEVELS = {"beginner", "intermediate", "advanced"}
MIN_WORDS = 750


@dataclass
class Exercise:
    title: str
    statement: str
    solution: str


@dataclass
class Question:
    prompt: str
    options: list[str]
    correct: int
    explanation: str


@dataclass
class Chapter:
    path: Path
    module: str
    title: str
    minutes: int
    body: str
    diagram: str | None
    exercises: list[Exercise] = field(default_factory=list)
    questions: list[Question] = field(default_factory=list)


def _split_header(text: str) -> tuple[dict, str]:
    m = re.match(r"\A---\n(.*?)\n---\n(.*)\Z", text, re.S)
    if not m:
        raise ValueError("en-tête '---' manquant au début du fichier")
    meta = {}
    for line in m.group(1).splitlines():
        if ":" in line:
            k, v = line.split(":", 1)
            meta[k.strip()] = v.strip()
    return meta, m.group(2)


def parse_chapter(path: Path) -> Chapter:
    text = path.read_text(encoding="utf-8").replace("\r\n", "\n")
    meta, rest = _split_header(text)
    for key in ("module", "title", "minutes"):
        if not meta.get(key):
            raise ValueError(f"champ '{key}' manquant dans l'en-tête")
    parts = re.split(r"^=====(DIAGRAM|EXERCISE|QUIZ)=====\s*$", rest, flags=re.M)
    body = parts[0].strip()
    diagram: str | None = None
    exercises: list[Exercise] = []
    questions: list[Question] = []
    for kind, block in zip(parts[1::2], parts[2::2]):
        block = block.strip("\n")
        if kind == "DIAGRAM":
            diagram = block.strip() or None
        elif kind == "EXERCISE":
            m = re.match(r"\s*title:\s*(.+?)\n-----STATEMENT-----\n(.*?)\n-----SOLUTION-----\n(.*)\Z", block, re.S)
            if not m:
                raise ValueError("bloc EXERCISE mal formé (title / -----STATEMENT----- / -----SOLUTION-----)")
            exercises.append(Exercise(m.group(1).strip(), m.group(2).strip(), m.group(3).strip()))
        else:
            for qb in re.split(r"\n\s*\n(?=Q:)", block.strip()):
                qb = qb.strip()
                if not qb:
                    continue
                lines = qb.splitlines()
                if not lines[0].startswith("Q:"):
                    raise ValueError(f"question mal formée : {lines[0][:50]}")
                prompt = lines[0][2:].strip()
                options, correct, expl = [], -1, ""
                for ln in lines[1:]:
                    if ln.startswith("* "):
                        correct = len(options)
                        options.append(ln[2:].strip())
                    elif ln.startswith("- "):
                        options.append(ln[2:].strip())
                    elif ln.startswith("E:"):
                        expl = ln[2:].strip()
                    elif expl:
                        expl += " " + ln.strip()
                    else:
                        raise ValueError(f"ligne inattendue dans le quiz : {ln[:50]}")
                questions.append(Question(prompt, options, correct, expl))
    return Chapter(path, meta["module"], meta["title"], int(meta["minutes"]), body, diagram, exercises, questions)


def check_chapter(ch: Chapter) -> list[str]:
    errs: list[str] = []
    heads = re.findall(r"^## (\d+)\. (.+)$", ch.body, flags=re.M)
    nums = [int(n) for n, _ in heads]
    if nums != list(range(1, 13)):
        errs.append(f"les 12 étapes '## N. Titre' doivent être présentes dans l'ordre (trouvé : {nums})")
    else:
        for (n, t), expected in zip(heads, STEP_TITLES):
            if t.strip() != expected:
                errs.append(f"étape {n} : titre attendu « {expected} », trouvé « {t} »")
    if not re.match(r"\A# .+", ch.body):
        errs.append("le corps doit commencer par un titre '# Titre du chapitre'")
    words = len(re.findall(r"\w+", ch.body))
    if words < MIN_WORDS:
        errs.append(f"trop court : {words} mots (minimum {MIN_WORDS})")
    if not 5 <= ch.minutes <= 60:
        errs.append("minutes doit être entre 5 et 60")
    if len(ch.exercises) < 1:
        errs.append("au moins 1 exercice (2 recommandés)")
    for ex in ch.exercises:
        if len(ex.statement) < 40 or len(ex.solution) < 40:
            errs.append(f"exercice « {ex.title} » : énoncé ou solution trop courts")
    if len(ch.questions) < 5:
        errs.append(f"quiz : {len(ch.questions)} questions (minimum 5)")
    for i, q in enumerate(ch.questions, 1):
        if not 3 <= len(q.options) <= 5:
            errs.append(f"quiz Q{i} : 3 à 5 options requises")
        if not 0 <= q.correct < len(q.options):
            errs.append(f"quiz Q{i} : exactement une bonne réponse marquée par '* ' requise")
        if len(q.explanation) < 20:
            errs.append(f"quiz Q{i} : explication ('E:') manquante ou trop courte")
        if len(set(o.lower() for o in q.options)) != len(q.options):
            errs.append(f"quiz Q{i} : options en double")
    if ch.diagram and not re.match(r"\s*(flowchart|graph|sequenceDiagram|classDiagram|stateDiagram|erDiagram|mindmap|timeline|journey|pie)", ch.diagram):
        errs.append("diagramme Mermaid : type non reconnu en première ligne")
    return errs


def load_course(folder: Path) -> dict:
    meta_file = folder / "_course.md"
    meta = {}
    for line in meta_file.read_text(encoding="utf-8").splitlines():
        if ":" in line:
            k, v = line.split(":", 1)
            meta[k.strip()] = v.strip()
    for key in ("title", "description", "level", "position"):
        if not meta.get(key):
            raise ValueError(f"{meta_file}: champ '{key}' manquant")
    if meta["level"] not in LEVELS:
        raise ValueError(f"{meta_file}: level doit être beginner, intermediate ou advanced")
    chapters = [parse_chapter(p) for p in sorted(folder.glob("[0-9][0-9]-*.md"))]
    modules: list[dict] = []
    for ch in chapters:
        if not modules or modules[-1]["title"] != ch.module:
            if any(m["title"] == ch.module for m in modules):
                raise ValueError(f"{ch.path.name}: les chapitres d'un même module doivent se suivre")
            modules.append({"title": ch.module, "lessons": []})
        modules[-1]["lessons"].append(ch)
    return {
        "slug": folder.name, "title": meta["title"], "description": meta["description"],
        "level": meta["level"], "position": int(meta["position"]), "modules": modules,
    }


def all_course_folders() -> list[Path]:
    return sorted(p for p in CONTENT_DIR.iterdir() if p.is_dir() and (p / "_course.md").exists())
