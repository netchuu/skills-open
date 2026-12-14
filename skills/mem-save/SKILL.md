---
name: mem-save
description: Saves one important decision, invariant, endpoint behaviour or gotcha to claude-mem's permanent cross-session memory. Use when the user says "remember this" or "save this", after a plan is accepted, or when a non-obvious trade-off or workaround is settled. Not for trivial edits or build output. Requires the claude-mem plugin.
---

# mem-save

Saves one note through the claude-mem worker's local HTTP API. Requires [claude-mem](https://github.com/thedotmack/claude-mem), running. This uses internal endpoints that can change between versions. If a call fails, say so and don't retry in a loop.

## Steps

1. **Port and project.** Read the worker port from `~/.claude-mem/settings.json` (`CLAUDE_MEM_WORKER_PORT`). `<PROJECT>` is the name of the repository or service the note is about, not a parent folder that holds several. When a note covers two services, save it once for each. If you can't tell, ask.
2. **Session.**
   ```bash
   PORT=<port>; DB=~/.claude-mem/claude-mem.db
   curl -s -X POST "http://127.0.0.1:$PORT/api/sessions/init" -H "Content-Type: application/json" \
     -d '{"project":"<PROJECT>","contentSessionId":"mem-save-<PROJECT>","userPrompt":"manual mem-save"}' > /dev/null
   sqlite3 "$DB" "UPDATE sdk_sessions SET memory_session_id='$(uuidgen)' WHERE content_session_id='mem-save-<PROJECT>' AND memory_session_id IS NULL;"
   sqlite3 "$DB" "SELECT memory_session_id FROM sdk_sessions WHERE content_session_id='mem-save-<PROJECT>';"
   ```
3. **Payload.** Write it to a temporary file with the Write tool:
   ```json
   {"observations": [{
     "project": "<PROJECT>", "memory_session_id": "<from step 2>", "type": "decision",
     "title": "", "subtitle": "", "narrative": "", "facts": [], "concepts": [],
     "files_read": [], "files_modified": [], "created_at": "<ISO time>", "created_at_epoch": 0
   }]}
   ```
   `created_at_epoch` is in milliseconds.
4. **Send** it with `curl -s -X POST "http://127.0.0.1:$PORT/api/import" -H "Content-Type: application/json" --data @<file>`, then delete the file.
5. Answer with one line: `Saved to <PROJECT> (<type>): <title>`.

## Fields

- **type**, one of: `bugfix`, `feature`, `refactor`, `change`, `discovery`, `decision`, `security_alert`, `security_note`. An accepted plan is a `decision`. When unsure, `discovery`.
- **title**: 3 to 8 words that state the fact, not the activity. `Orders endpoint enforces idempotency by header`, not `Investigated orders endpoint`.
- **subtitle**: where it applies, such as `api/orders/controllers.py`. May be empty.
- **narrative**: 3 to 8 lines. What was decided or learned, then why, with concrete names. It must make sense months later with no chat context.
- **facts**: 3 to 5 statements that each stand alone, with exact names and values and no pronouns.
- **concepts**: 2 or 3 of `how-it-works`, `why-it-exists`, `what-changed`, `problem-solution`, `gotcha`, `pattern`, `trade-off`.
- **files**: paths relative to the project root.

## Rules

- One note per use. Never save secrets, tokens or personal data.
- Don't save file contents, to-do lists, logs, or what one look at a file would tell.
- To correct an old note, save a new one with a matching title whose narrative starts with `Supersedes prior note:`.
