#!/usr/bin/env python3
"""Count which skills were used, from Claude Code's transcripts. Read-only."""
import argparse
import json
import os
import re
from collections import defaultdict
from datetime import datetime, timedelta, timezone
from pathlib import Path

TYPED = re.compile(r"<command-name>/?([\w:.-]+)</command-name>")
SKILL_FILE = re.compile(r"skills/([^/]+)/SKILL\.md$")


def texts(content):
    if isinstance(content, str):
        yield content
    elif isinstance(content, list):
        for block in content:
            if isinstance(block, dict) and block.get("type") == "text":
                yield block.get("text", "")


def uses_in(line):
    message = line.get("message")
    content = message.get("content") if isinstance(message, dict) else None
    if line.get("type") == "user":
        for text in texts(content):
            for name in TYPED.findall(text):
                yield name, "typed"
    elif line.get("type") == "assistant" and isinstance(content, list):
        for block in content:
            if not isinstance(block, dict) or block.get("type") != "tool_use":
                continue
            args = block.get("input") or {}
            if block.get("name") == "Skill" and isinstance(args.get("skill"), str):
                yield args["skill"].lstrip("/"), "invoked"
            elif block.get("name") == "Read":
                match = SKILL_FILE.search(str(args.get("file_path", "")))
                if match:
                    yield match.group(1), "read"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--days", type=int, default=0, help="only the last N days")
    parser.add_argument("--all", action="store_true", help="every project, not only this one")
    args = parser.parse_args()

    config = Path(os.environ.get("CLAUDE_CONFIG_DIR", Path.home() / ".claude"))
    installed = {}
    for place, folder in (("project", Path.cwd() / ".claude/skills"), ("user", config / "skills")):
        for skill in sorted(folder.glob("*/SKILL.md")):
            installed.setdefault(skill.parent.name, place)

    prefix = re.sub(r"[^A-Za-z0-9]", "-", str(Path.cwd()))
    root = config / "projects"
    projects = [p for p in root.glob("*") if p.is_dir() and (args.all or p.name.startswith(prefix))]
    since = datetime.now(timezone.utc) - timedelta(days=args.days) if args.days else None

    counts = defaultdict(lambda: defaultdict(int))
    last = {}
    for project in projects:
        for path in project.rglob("*.jsonl"):
            with path.open(encoding="utf-8", errors="replace") as file:
                for raw in file:
                    if "Skill" not in raw and "command-name" not in raw and "SKILL.md" not in raw:
                        continue
                    try:
                        line = json.loads(raw)
                    except ValueError:
                        continue
                    if not isinstance(line, dict):
                        continue
                    stamp = line.get("timestamp") or ""
                    if since:
                        try:
                            if datetime.fromisoformat(stamp.replace("Z", "+00:00")) < since:
                                continue
                        except ValueError:
                            continue
                    for name, how in uses_in(line):
                        # A typed built-in command such as /clear is not a skill.
                        if how == "typed" and name not in installed and ":" not in name:
                            continue
                        counts[name][how] += 1
                        last[name] = max(last.get(name, ""), stamp[:10])

    print(f"{len(projects)} project folders" + (f", last {args.days} days" if args.days else "") + "\n")
    print(f"{'skill':40} {'where':10} {'invoked':>7} {'typed':>6} {'read':>5}  last")
    names = sorted(set(installed) | set(counts), key=lambda n: (sum(counts[n].values()), n))
    for name in names:
        c = counts[name]
        print(f"{name:40} {installed.get(name, 'elsewhere'):10} {c['invoked']:7} {c['typed']:6} {c['read']:5}  {last.get(name, '')}")


if __name__ == "__main__":
    main()
