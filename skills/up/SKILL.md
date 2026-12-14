---
name: up
description: Brings a project's Markdown docs up to date with what changed in the code, and commits them. Use when the user types /up, or asks to update or sync the docs.
---

# /up: update the docs

## 1. Find what changed

- Work in your own worktree or branch. Leave uncommitted changes you didn't make alone.
- `git log -1 --format=%H -- README.md docs/` gives the last docs commit. `git log --oneline <it>..HEAD -- . ':!*.md'` lists the code changes since. Read the commit bodies and, where they don't say enough, the diff.
- Read the feature specs the changes belong to.
- Check outside facts instead of trusting memory, for example what is published: `gh release list --limit 5`.

## 2. Update

Change only what the commits made wrong or incomplete.

- Plain sentences, no hype, no claim that isn't true yet. Say "on the main branch, not released yet" until a release exists, and "not tested on a real device" when it wasn't.
- The README and status docs hold the present. Replace a stale line, don't append a history; git keeps that.
- Known issues: delete an entry once its fix is released, and keep what is still open from it.
- Keep each file's structure.
- In a public repository: no private paths, names, internal links or keys.

## 3. Commit

Stage the doc files by name and commit with one short line that says what the docs now cover. Push only if the user asked or the project's rules say so, and never force-push. On a conflict, stop and report.

## 4. Report

Which files changed and why, the commit, anything left out on purpose, and code changes that shipped without tests.
