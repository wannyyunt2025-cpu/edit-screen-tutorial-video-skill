#!/usr/bin/env python3
from __future__ import annotations

import re
import sys
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
SKILL = ROOT / "skill" / "edit-screen-tutorial-video"

REQUIRED_FILES = [
    "SKILL.md",
    "agents/openai.yaml",
    "scripts/inspect-media.sh",
    "scripts/make-proxy.sh",
    "scripts/normalize-narration.sh",
    "scripts/transcribe-narration.sh",
    "scripts/extract-review-frames.sh",
    "scripts/verify-render.sh",
    "references/timeline-sync.md",
    "references/privacy-masking.md",
    "references/visual-style.md",
    "references/qa-checklist.md",
    "assets/remotion-template/package.json",
    "assets/remotion-template/src/index.ts",
    "assets/remotion-template/src/Root.tsx",
    "assets/remotion-template/src/TutorialVideo.tsx",
    "assets/remotion-template/src/components.tsx",
]

FORBIDDEN_NAMES = {".DS_Store", "node_modules", ".venv"}
FORBIDDEN_SUFFIXES = {
    ".mp4",
    ".mov",
    ".mkv",
    ".mp3",
    ".wav",
    ".m4a",
    ".srt",
    ".vtt",
    ".log",
}


def fail(message: str) -> None:
    print(f"ERROR: {message}", file=sys.stderr)
    raise SystemExit(1)


if not SKILL.is_dir():
    fail(f"missing skill directory: {SKILL}")

for relative in REQUIRED_FILES:
    if not (SKILL / relative).is_file():
        fail(f"missing required file: {relative}")

skill_md = (SKILL / "SKILL.md").read_text(encoding="utf-8")
match = re.match(r"^---\n(.*?)\n---\n", skill_md, flags=re.DOTALL)
if not match:
    fail("SKILL.md must begin with YAML frontmatter")

frontmatter = match.group(1)
if not re.search(r"^name:\s*edit-screen-tutorial-video\s*$", frontmatter, re.MULTILINE):
    fail("frontmatter name must be edit-screen-tutorial-video")
if not re.search(r"^description:\s*\S.+$", frontmatter, re.MULTILINE):
    fail("frontmatter description is missing")

for path in SKILL.rglob("*"):
    if path.name in FORBIDDEN_NAMES:
        fail(f"forbidden artifact found: {path.relative_to(ROOT)}")
    if path.is_file() and path.suffix.lower() in FORBIDDEN_SUFFIXES:
        fail(f"media or generated artifact found: {path.relative_to(ROOT)}")

for script in (SKILL / "scripts").glob("*.sh"):
    if not script.read_text(encoding="utf-8").startswith("#!/usr/bin/env bash"):
        fail(f"script has no portable bash shebang: {script.name}")

print("Skill package validation passed.")
