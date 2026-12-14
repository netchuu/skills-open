---
name: cdreview
description: Reviews the current uncommitted changes for bugs, correctness and code quality with a fresh reviewer agent, then fixes and re-reviews until clean. Use when the user types /cdreview, or after a code change that should be checked.
argument-hint: "[optional: what was changed]"
---

# Review loop

1. **Diff.** Run `git diff HEAD --unified=5` and `git status --short` (new untracked files are not in the diff; read them too).
2. **Reviewer.** Call `deep-reviewer` when the change adds a feature or endpoint, touches auth, permissions, payments, sessions or secrets, changes a model, migration or schema, or is over 150 lines. Call `code-reviewer` for the rest. Both are agents that skills-open's `install.sh` puts in `~/.claude/agents/`. If they are missing, use a general-purpose agent and ask for bugs, security, data handling, leftovers and missing tests, each with the case where it fails.
3. **Send** a 1-2 sentence summary (use `$ARGUMENTS` if given), how to get the diff, and any context from this chat the reviewer needs to judge it. Don't send your own opinion of the code.
4. **Fix** every real issue, then send the new diff to the same reviewer. Repeat until it reports none.

Rules:
- Check each finding against the code before fixing it. If one is wrong, say why to the reviewer instead of changing the code.
- If the same finding comes back a third time, stop and show it to the user.
- Finish with one line per issue fixed, and any finding you rejected with the reason.
