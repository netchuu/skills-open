---
name: xtasks
description: Completes several tasks one after another, each through plan, execute and review with separate subagents. Use when the user types /xtasks, or gives a list of tasks to work through.
argument-hint: "task1 | task2 | task3"
---

`$ARGUMENTS` holds tasks separated by `|`. Work through them in order.

For each task:

1. **Plan.** Start a Plan subagent with the task, the project root, and the instruction to read CLAUDE.md first. It returns numbered steps: exact files, what changes and why, order, edge cases, how to verify. It writes no code.
2. **Execute.** Start a general-purpose subagent with the task, the plan and the project root. It follows the plan, then checks its own `git diff HEAD --unified=5` against CLAUDE.md and runs the tests for what it changed.
3. **Review.** Start the `code-reviewer` agent on the task's changes. If it finds issues, send them to the executor to fix, at most two rounds.
4. Print `[N/TOTAL] DONE: <task>` or `[N/TOTAL] FAILED: <task>: <reason>`.

If a task fails, go on to the next one unless it depends on the failed one; then skip it and say so. Don't commit unless the user asked. End with a table of all tasks and their result.

Example: `/xtasks add avatar upload | fix the timezone bug in the scheduler | paginate the notes endpoint`
