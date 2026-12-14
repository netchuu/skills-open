---
name: v
description: Makes a general code change (fix, update, refactor), then reviews and tests it. Use when the user types /v, or asks to fix or change something in the codebase.
argument-hint: "[your request]"
---

Do: $ARGUMENTS

1. Read the project's CLAUDE.md and the code involved. For a bug, find the cause and reproduce it before changing anything.
2. Look up any library API you are unsure of with the `docs` skill.
3. Make the smallest change that fixes the cause, not only the example given.
4. Run the `cdreview` skill until it is clean.
5. Run the tests that cover the change (`test-backend`, `test-ios`, or the project's own) and report the result.
