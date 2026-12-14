---
name: plant
description: Writes an implementation plan detailed enough for another agent to execute with no other context, and changes no code. Use when the user types /plant, or asks for a plan to hand off.
argument-hint: "[task description]"
---

Plan this task: $ARGUMENTS

Write the plan to the path the user or your instructions give, else to `plans/<short-name>.md`. Then say "Plan saved." with the path and stop.

- Do not modify source files and do not implement anything.
- Read the code first. Name exact file paths, function signatures and variable names.
- Each step stands alone: the agent that runs it has no context from this conversation. Put the relevant code snippets in the step.
- For each step give what changes, why, and how to check it.
- List the edge cases, the order of dependencies, and the decisions still open for the user.
