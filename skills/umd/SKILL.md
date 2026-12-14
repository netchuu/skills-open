---
name: umd
description: Updates the project's project.md so it matches the code after the changes in this conversation. Use when the user types /umd, or asks to update the project description file.
argument-hint: "[optional: path to the file]"
---

Read the project's description file: `$ARGUMENTS` if given, else `project.md` at the repo root or `.claude/project.md`. If none exists, say so and stop. Then review recent changes in this conversation (new endpoints, models, services, views, state fields, service methods, or any architectural additions) and update the file to reflect the current state of the codebase.

Rules:
- Do not add sections that don't exist yet: only update what's already there.
- Keep the same structure and formatting style.
- Be precise: update endpoint tables, feature lists, service descriptions, and field lists to match what was actually built.
- Remove stale descriptions and replace them with accurate ones.
- Do not summarize the changes you made. Make them and confirm with one line.
