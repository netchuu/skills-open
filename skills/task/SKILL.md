---
name: task
description: Turns plain-text requests into GitHub issues that agents can build from. Splits a list into one issue per behaviour, writes What and Done when, and labels area, type and ready (or needs-decision). Use when the user types /task, or asks to add, queue or file tasks, features or bugs.
---

# /task: put work in the queue

The queue is the current repository's GitHub Issues (`gh repo view --json nameWithOwner`). `/dispatch` builds every issue labelled `ready`. This skill only files issues: it writes no code.

## 1. Split and shape

One issue is one behaviour the user can check, small enough for one pull request. A big feature becomes several issues chained with `After #N`. For each write:

- **Title**: `<Area>: <what changes>`, plain.
- **What**: what should change and why, in the user's terms. Keep their exact words, in quotes, for anything users see. Name the screen, file or command when you can find it.
- **Done when**: two to five checkable lines. The reviewer holds the pull request to these. Ask for a measurement only with a pass or fail threshold. For a timing bug, ask for a test that makes the delay happen (an injected clock, a slow fake), not one that passes under load.
- **Notes**: `After #N`, links, described screenshots, and the project skills that fit.

Also:
- A bug report is a symptom, not the scope. Ask for the fix in the design it came from, never a special case for the setup it was seen on.
- "Like app X" needs evidence: ask for a screen recording and write down what it shows.

Labels: one `area:*` per part of the codebase, one of `type:feature`, `type:bug`, `type:chore`, and `ready`. Use `needs-decision` instead of `ready` when the user still has to choose something that changes what people see, and put the question in the issue. If the labels don't exist, ask once before creating them.

## 2. File them

Show the list (title, one line, labels). If the user already said to just do it, file straight away.

```sh
gh issue create --title "<title>" --label ready --label area:<area> --label type:bug --body-file <file>
```

```markdown
### What
…

### Done when
- …

### Notes
…
```

## 3. Report

One line per issue: number, title, labels.
