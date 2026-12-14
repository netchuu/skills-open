---
name: skill-usage
description: Reports which skills were actually used, from Claude Code's past transcripts, and which never were, then says why a skill goes unused and what to change. Use when the user types /skill-usage, or asks whether a skill is used, picked up by agents, or worth keeping.
argument-hint: "[--days N] [--all]"
---

# Skill usage

1. From the project root, run `python3 scripts/skill_usage.py` in this skill's folder by its full path (`--days N` for a recent window, `--all` for every project). It only reads `~/.claude/projects/` and counts three kinds of use:
   - **invoked**: Claude called the Skill tool;
   - **typed**: the user typed `/<name>`;
   - **read**: an agent opened the skill's `SKILL.md` with Read.

   Skills preloaded through an agent's `skills:` field don't show up.
2. Show the table. For each skill never used, say which of these it is:
   - **Nothing points at it**: its description doesn't match how people word the task. Suggest clearer trigger words, or a pointer in CLAUDE.md.
   - **For people only** (a release or cleanup skill): nobody needed it yet.
   - **Repeats another skill**: suggest removing it.
   - **Switched off** in settings.
3. Change nothing on your own. List the proposed changes and ask which to make.
