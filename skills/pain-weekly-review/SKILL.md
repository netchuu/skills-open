---
name: pain-weekly-review
description: Weekly summary of a pain log, a running list of problems someone notices while looking for one worth solving. Finds recurring and unlogged pains and the trend. Use when the user types /pain-weekly-review, or asks for a review of their pain log.
argument-hint: "[where the log is]"
---

# Weekly pain log review

Report facts and patterns only: no startup ideas and no product suggestions. Read the log, never change it.

**Inputs:** the pain log the user names (a Markdown file, spreadsheet or Notion database), plus any other record they point to, such as notes or last week's review. Use rows from the last 7 days and rows marked as seen before.

**Find**
- **Recurring:** a pain in two or more sources, or seen twice or more.
- **Unlogged:** a pattern in the notes with no row in the log. Often an invisible habit.
- **Trend:** this week against the last review, if there is one.

**Output**, plain text, at most 20 lines:
```
Weekly pain review: <date range>
Logged this week: N (top: <title>, <title>)
Recurring: <pain>: <evidence in 12 words or fewer>
Unlogged: <pattern>: <numbers>
Trend: <up or down, with numbers>
One question for you: <about the strongest unlogged pattern>
```
Write "none" for an empty section. Never invent numbers, and never quote secrets or private messages of other people.
