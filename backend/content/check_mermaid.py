#!/usr/bin/env python3
"""Vérifie que chaque diagramme Mermaid se rend. Usage : python3 backend/content/check_mermaid.py [slug ...]"""
import subprocess, sys, tempfile
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
from app.content_loader import all_course_folders, parse_chapter  # noqa: E402

here = Path(__file__).resolve().parent
wanted = set(sys.argv[1:])
bad = n = 0
for folder in all_course_folders():
    if wanted and folder.name not in wanted:
        continue
    for p in sorted(folder.glob("[0-9][0-9]-*.md")):
        ch = parse_chapter(p)
        if not ch.diagram:
            continue
        n += 1
        with tempfile.TemporaryDirectory() as d:
            src, out = Path(d, "d.mmd"), Path(d, "d.svg")
            src.write_text(ch.diagram, encoding="utf-8")
            r = subprocess.run(["mmdc", "-i", str(src), "-o", str(out), "-p", str(here / "_pp.json")],
                               capture_output=True, text=True, timeout=120)
            if r.returncode != 0 or not out.exists():
                bad += 1
                msg = (r.stderr or r.stdout).strip().splitlines()
                print(f"DIAGRAMME INVALIDE {folder.name}/{p.name}: {' | '.join(msg[:3])[:300]}")
print(f"{n} diagrammes testés, {bad} invalide(s)")
sys.exit(1 if bad else 0)
