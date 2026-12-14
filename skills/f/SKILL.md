---
name: f
description: Implements a feature from a pasted task, ticket or feature request, then reviews and tests it. Use when the user types /f, or pastes a task description to implement.
argument-hint: "[paste the task description]"
---

Implement: $ARGUMENTS

## Before coding
1. Read the project's CLAUDE.md and the existing code the task touches. Check whether something similar already exists.
2. **Map the names.** Task text often uses other field names than the code (`organization_name` in the task, `name` in the model). Check the models and schemas first, map each task field to an existing one where the meaning is the same, and add only what is new. Never rename an existing field to match the task's wording. Ask when a mapping is ambiguous.
3. Look up any library API you are about to use with the `docs` skill.

## After coding
1. Run the `cdreview` skill until it is clean.
2. Test it: the `test-backend` skill for an API, `test-ios` for an iOS app, otherwise the project's own tests.
3. Report what was built, what was tested with the result, and any task field you mapped or left out.

Keep the change as small as the task allows and follow the patterns already in the codebase.
