---
name: st
description: Stages only the files changed by the task worked on in this conversation, without committing. Use when the user types /st, or asks to stage this task's changes.
argument-hint: "[optional: explicit file list]"
---

Stage only the files changed by the task worked on in this conversation. Do not commit.

Rules:
- Run `git status --short` first. Stage only files that you yourself created or modified in this conversation as part of the current task.
- Never stage pre-existing modifications or untracked files that were already in the working tree before this conversation, even if they look related.
- If `$ARGUMENTS` is given, treat it as the explicit file list to stage instead of inferring.
- If you are unsure whether a file belongs to this task, do not stage it: list it and ask.
- Never run `git add -A`, `git add .`, or `git commit`.
- Confirm with `git diff --cached --stat` and report that plus the files left unstaged, in one short block.
