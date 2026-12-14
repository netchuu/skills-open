---
name: test-feature
description: Independent edge-case tests for a feature, written by an agent that didn't build it, from the spec rather than the code. Use when the user types /test-feature <name>, after a feature lands, or when asked to test a feature "in all ways", find its edge cases, or check another session's work.
argument-hint: "<name> [area]"
---

# /test-feature <name> [area]: break it before users do

The session that built a feature tests what it thought of. This is the other half. Run it as a **fresh agent** in the background, so it doesn't share the builder's assumptions. When you are that agent, follow the steps below.

## Rules

- **Spec first, code second.** Read the spec and the public interfaces, and write the edge-case list *before* you read the implementation. Read that afterwards only to find how to reach a case.
- **Don't fix product code.** A failing test is a finding: report the input, what happened, and what the spec says should happen.
- Work in your own worktree and remove it when your tests are merged.

## 1. List the edge cases

Go through every group. Write "n/a" rather than skipping:

- **Inputs:** empty, whitespace only, at and one past every limit (emoji and combining marks included), line breaks, right-to-left text, null vs missing vs wrong type, unknown and deleted IDs.
- **State:** the action twice in a row, undo then redo, before and after a restart, offline then online, the thing changing underneath.
- **Concurrency:** two clients at once, an event before or after the reply it belongs to, events twice or out of order.
- **Compatibility:** an old client with the new server, a new client with the old server, old stored data.
- **Security and privacy:** no login, a revoked login, another user's data, text that looks like a command or markup, what reaches logs and notifications.
- **UI:** long text at the largest text size, every error message in the spec, screen reader labels, when the confirm button is enabled, dark mode, narrow and wide windows.

## 2. Write the tests

Put them where the project keeps its tests, named after the behaviour they cover. Prefer the fastest kind that can reach the case: unit first, one end-to-end flow only for what needs a real screen. Check that each test can fail: break the behaviour for a moment and see it go red, then restore it.

## 3. Land and report

- Passing tests: commit them, run the full checks, and land them the way the project does it.
- Tests that fail because of a real bug: don't push them red. Put each in the report with its code for the builder.
- Report the checklist with pass, bug found or n/a, and the commit.
