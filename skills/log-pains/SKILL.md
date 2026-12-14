---
name: log-pains
description: Finds real friction in the current session (rework, retries, manual workarounds) and adds the items the user confirms to their pain log. Use at the end of a session when the user says "log pains" or types /log-pains.
argument-hint: "[where the pain log is]"
---

# Log session pains

Capture friction as evidence of problems worth solving. Log pains, never solutions or product ideas.

**The log** is where the user says it is (a Markdown file, a spreadsheet or a Notion database), or where CLAUDE.md names it. If there is none, offer to start `pain-log.md`.

## 1. Find candidates

Count only events you can point to in this conversation, at most 5, the most costly first:
- the agent changed things outside the task, or misunderstood it and had to be corrected;
- wrong or broken code that needed rework, or 3 or more attempts at the same error;
- unclear or contradictory requirements;
- trouble with tools, environment, setup, dependencies or deployment;
- something the user did by hand as a workaround, or called slow or annoying.

Skip typos, fixes under about 5 minutes and normal back-and-forth.

For each: what happened (one sentence, no solution), type (time sink, paid for and disliked, built a workaround, wish, broken process), minutes lost (say it is an estimate), how often, the workaround, and the user's exact words if there are any.

## 2. Confirm

None found: say "No friction found this session" and stop. Otherwise show a short numbered list and ask which to log, and how often each happens if you can't tell. Log only what the user confirms, with their edits.

## 3. Write

Look for an existing row about the same problem. If there is one, add 1 to its times seen and mark it "Seen again". If not, add a row with the fields above, the date, status "New" and times seen 1. Leave the judgement fields (reach, already paid, can ship soon) for the user.

Never write secrets, client names or private code into the log.

## 4. Report

One line: how many were added and updated, with titles. `pain-weekly-review` and `pain-decision-review` read this log later.
