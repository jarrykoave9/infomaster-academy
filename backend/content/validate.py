#!/usr/bin/env python3
"""Usage : python3 backend/content/validate.py [slug ...]   (sans argument : toutes les formations)"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
from app.content_loader import CONTENT_DIR, all_course_folders, check_chapter, load_course, parse_chapter  # noqa: E402

wanted = set(sys.argv[1:])
total_ch = total_err = total_words = 0
for folder in all_course_folders():
    if wanted and folder.name not in wanted:
        continue
    for p in sorted(folder.glob("[0-9][0-9]-*.md")):
        total_ch += 1
        try:
            ch = parse_chapter(p)
        except Exception as e:  # noqa: BLE001
            print(f"ERREUR {folder.name}/{p.name}: {e}")
            total_err += 1
            continue
        for e in check_chapter(ch):
            print(f"ERREUR {folder.name}/{p.name}: {e}")
            total_err += 1
    try:
        c = load_course(folder)
        n = sum(len(m['lessons']) for m in c['modules'])
        print(f"- {folder.name}: {len(c['modules'])} modules, {n} chapitres")
    except Exception as e:  # noqa: BLE001
        print(f"ERREUR {folder.name}: {e}")
        total_err += 1
print(f"\n{total_ch} chapitres vérifiés, {total_err} erreur(s)")
sys.exit(1 if total_err else 0)
