---
name: pipeline-retro
description: Checks how agent-built work went over a day or a week (review findings, send-backs, failed checks, tests that prove nothing, unused skills) and proposes a few small changes to rules and prompts. Use when the user types /pipeline-retro, or asks how the agent workflow is doing, what it costs or what keeps failing.
argument-hint: "[day | week]"
---

# /pipeline-retro: is the agent workflow working?

Reads and proposes. It changes nothing until the user picks. "Nothing to change" is a fine answer.

## 1. Gather

```sh
gh pr list --state all --limit 60 --search "updated:>=<date>" --json number,title,state,comments,reviews,additions,mergedAt
gh run list --limit 50 --json conclusion,name,headBranch,createdAt
```

Count pull requests merged, sent back and abandoned, fix rounds, and failed checks by step. Use the `skill-usage` skill for which skills were used. A rate on fewer than 3 cases is a count, not a verdict.

## 2. Group the findings

Group review comments and failures by kind, not by pull request. The same finding on three pull requests is a missing rule. The same step failing on three is a missing check.

## 3. Check a sample by hand

Two cases for a day, five for a week:
- **A review that sent findings back.** Were they real? Fixed with a test that fails without the fix is real. A style nit is noise.
- **An approved change that failed later.** Did the review instructions already ask for what was missed?
- **A test.** In a scratch worktree at the merge commit, put back the old version of the non-test files and run only the new tests. They must fail.

## 4. Propose

One line first: "It's fine" or "N things to look at". Then at most three proposals for a day, five for a week. Each has what kept happening (with numbers), what it cost, and the smallest change that stops it, in this order:
1. a check that runs by itself (hook, test, CI step);
2. a line in CLAUDE.md, a rule, a prompt or a skill;
3. a task (`/task`) when the cause is in the code.

Also say what to remove: rules nobody needed, checks that never fail, repeated text. Don't propose more agents for what a check can catch.

## 5. Apply what the user picks

Make the change with its test, the way the project lands changes.
